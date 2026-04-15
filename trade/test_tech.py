#!/usr/bin/env python3.11
"""直接测试 _get_futu_technical_data"""
import os, sys

env_file = os.path.expanduser('~/.openclaw/.env')
if os.path.exists(env_file):
    with open(env_file, 'r') as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith('#') and '=' in line:
                k, v = line.split('=', 1)
                os.environ[k.strip()] = v.strip()

sys.path.insert(0, '/home/admin/.openclaw/workspace/agents/debate')
from adapters.data_aggregator import DataAggregator

agg = DataAggregator()

for symbol in ['HK.00012', 'HK.00700']:
    print(f"\n=== {symbol} ===")
    result = agg._get_futu_technical_data(symbol)
    print(f"  data_source: {result.get('data_source')}")
    print(f"  data_quality: {result.get('data_quality')}")
    print(f"  signal: {result.get('signal')}")
    print(f"  rsi: {result.get('rsi')}")
    print(f"  trend: {result.get('trend')}")
    print(f"  price: {result.get('price')}")
    print(f"  change_pct: {result.get('change_pct')}")
    if result.get('data_quality') != 'real':
        print(f"  >>> PROBLEM: degraded data")
