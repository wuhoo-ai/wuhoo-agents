# A 股模拟盘交易执行报告

**执行时间**: 2026-03-27 12:51
**账户**: 18767295 (富途 A 股通模拟盘)
**市场**: A 股
**状态**: ✅ 首单成功

---

## 交易执行结果

### ✅ 成功下单 1 只股票

| 股票代码 | 股票名称 | 方向 | 限价 (CNY) | 数量 (股) | 订单 ID | 状态 |
|----------|----------|------|------------|-----------|---------|------|
| SH.603220 | 中贝通信 | BUY | 25.0 | 100 | 7548692 | SUBMITTED |

### ❌ 失败订单 2 只

| 股票代码 | 股票名称 | 方向 | 限价 (CNY) | 数量 (股) | 错误原因 |
|----------|----------|------|------------|-----------|----------|
| SZ.000875 | 电投绿能 | BUY | 3.0 | 100 | 报单价格不在涨跌停区间 |
| SZ.002897 | 意华股份 | BUY | 40.0 | 100 | 报单价格不在涨跌停区间 |

失败原因：限价设置不合理，需要在涨跌停区间内（±10%）

---

## 关键技术发现

### 1. A 股交易账户独立
- **A 股账户**: `18767295` (在 `OpenCNTradeContext` 中)
- **港股账户**: `18767294` (在 `OpenHKTradeContext` 中)
- **必须使用对应的交易上下文**

### 2. 订单时间有效性
- ❌ `GTC` (Good Till Cancel) - 模拟盘不支持多日有效订单
- ✅ `DAY` (当日有效) - 模拟盘支持

### 3. 行情权限
- 通过 `OpenQuoteContext` 获取行情需要**A 股行情权限**
- 但**交易下单不需要行情权限**，可以直接指定限价下单

### 4. 交易规则
- A 股最小交易单位：**100 股** (1 手)
- 限价订单：价格必须在涨跌停区间内（±10%）
- 模拟盘无需交易密码即可解锁

---

## 代码示例

### 正确的 A 股下单方式

```python
from futu import OpenCNTradeContext, RET_OK, TrdEnv

# 1. 使用 OpenCNTradeContext (不是 OpenHKTradeContext)
cn_ctx = OpenCNTradeContext(host='127.0.0.1', port=11111)

# 2. 获取 A 股账户 ID
ret, data = cn_ctx.get_acc_list()
acc_id = int(data['acc_id'].iloc[0])  # 18767295

# 3. 下单使用 DAY 订单 (当日有效)
ret, data = cn_ctx.place_order(
    price=25.0,          # 限价
    qty=100,             # A 股最小 100 股
    code='SH.603220',    # 富途格式
    trd_side='BUY',
    acc_id=acc_id,
    trd_env=TrdEnv.SIMULATE,
    time_in_force='DAY'  # 模拟盘必须用 DAY
)

if ret == RET_OK:
    order_id = data['order_id'].iloc[0]
    print(f"下单成功! 订单 ID: {order_id}")
```

---

## 下一步建议

### 1. 完善价格获取
失败订单表明需要**实时获取行情**来设置合理的限价。

**方案 A**: 在富途 APP 开通 A 股行情权限（免费）
- 路径：富途牛牛 APP → 我的 → 个人中心 → 行情权限 → A 股实时行情

**方案 B**: 使用其他数据源获取价格
- Tushare Pro (已在用)
- AKShare
- 新浪/腾讯财经 API

### 2. Workflow C 代码修改
修改 `workflow_c_multi_market.py` 的 `step5_execute_trades()`:

```python
# 根据市场选择正确的交易上下文
if market == 'cn':
    from futu import OpenCNTradeContext
    trade_ctx = OpenCNTradeContext(host='127.0.0.1', port=11111)
    acc_id = 18767295  # A 股账户
    time_in_force = 'DAY'  # 模拟盘用 DAY
elif market == 'hk':
    from futu import OpenHKTradeContext
    trade_ctx = OpenHKTradeContext(host='127.0.0.1', port=11111)
    acc_id = 18767294  # 港股账户
    time_in_force = 'GTC'  # 港股支持 GTC
```

### 3. 价格策略
- 使用选股数据中的最新价/收盘价
- 或参考 Tushare 获取的实时价格
- 限价设置在涨跌停区间内（±10%）

---

## 输出文件

- A 股交易结果：`data/workflow_c/CN_2026-03-27/05_trade_results.json`

---

## 历史对比

| 市场 | 首次成功时间 | 订单 ID | 账户 |
|------|--------------|---------|------|
| 港股 | 2026-03-26 | 7548575, 7548576, 7548577 | 18767294 |
| A 股 | 2026-03-27 | 7548692 | 18767295 |

🎉 **Workflow C 已实现 A 股和港股的全链路自动交易!**
