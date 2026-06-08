#!/usr/bin/env python3
"""
積立投資シミュレーター (Tsumitate Simulator)

毎月いくらを、年利何%で、何年積み立てたら将来いくらになるか？
複利計算で「元本」と「運用益」を分けて表示します。

依存ライブラリなし（標準ライブラリだけで動きます）。

使い方の例:
    python3 tools/tsumitate_simulator.py
    python3 tools/tsumitate_simulator.py --monthly 10000 --years 20 --rate 5
    python3 tools/tsumitate_simulator.py --monthly 30000 --years 30 --rate 3,5,7

注意:
    これは「もし毎年一定の利回りが続いたら」という前提の試算です。
    実際の相場は上下し、利回りは保証されません。投資判断はご自身で。
"""

import argparse


def simulate(monthly: float, years: int, annual_rate_pct: float):
    """毎月積立の複利シミュレーション。

    月初に積み立てて、その月から運用される前提（月複利）。
    戻り値: (最終資産, 元本合計, 運用益)
    """
    monthly_rate = (annual_rate_pct / 100) / 12
    months = years * 12
    balance = 0.0
    for _ in range(months):
        balance += monthly          # その月の積立
        balance *= (1 + monthly_rate)  # 1か月分の運用
    principal = monthly * months
    profit = balance - principal
    return balance, principal, profit


def yen(amount: float) -> str:
    """円を読みやすく整形（例: 1234567 -> '1,234,567円'）。"""
    return f"{round(amount):,}円"


def print_scenario(monthly: float, years: int, rate: float):
    final, principal, profit = simulate(monthly, years, rate)
    tax_free_gain = profit  # NISAなら運用益に税金がかからない
    taxed_gain = profit * (1 - 0.20315)  # 通常口座は約20.315%課税
    tax_diff = tax_free_gain - taxed_gain

    print(f"  年利 {rate:>4.1f}% の場合")
    print(f"    最終資産        : {yen(final)}")
    print(f"    うち元本(自分のお金): {yen(principal)}")
    print(f"    うち運用益       : {yen(profit)}")
    print(f"    NISAで節税できる額  : 約 {yen(tax_diff)} "
          f"(通常口座だと運用益に約20%課税されるため)")
    print()


def parse_rates(rate_arg: str):
    return [float(r) for r in rate_arg.split(",")]


def main():
    parser = argparse.ArgumentParser(
        description="積立投資シミュレーター（複利・NISA節税額つき）")
    parser.add_argument("--monthly", type=float, default=10000,
                        help="毎月の積立額(円)。デフォルト10000")
    parser.add_argument("--years", type=int, default=20,
                        help="積立年数。デフォルト20")
    parser.add_argument("--rate", type=str, default="3,5,7",
                        help="想定年利(%%)。カンマ区切りで複数可。デフォルト '3,5,7'")
    args = parser.parse_args()

    print("=" * 56)
    print("  積立投資シミュレーション")
    print("=" * 56)
    print(f"  毎月の積立額 : {yen(args.monthly)}")
    print(f"  積立年数     : {args.years}年 "
          f"({args.years * 12}回)")
    print(f"  積立元本合計 : {yen(args.monthly * args.years * 12)}")
    print("-" * 56)

    for rate in parse_rates(args.rate):
        print_scenario(args.monthly, args.years, rate)

    print("-" * 56)
    print("  ※ 利回りは保証されません。相場は上下します。")
    print("  ※ 年利の目安: 全世界株/S&P500の長期平均はおおむね年5〜7%程度")
    print("     （ただし過去の実績であり、将来を約束するものではありません）")
    print("=" * 56)


if __name__ == "__main__":
    main()
