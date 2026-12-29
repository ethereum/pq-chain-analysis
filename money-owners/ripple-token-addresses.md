# Ripple's own page of RLUSD token addresses

Copied on 2026-12-29 from https://docs.ripple.com/products/stablecoin/overview/token-addresses. The Wayback Machine keeps
the same text as of 2026-09-29:
https://web.archive.org/web/20260929045305/https://docs.ripple.com/products/stablecoin/overview/token-addresses

> This page collects the token addresses for Ripple stablecoins.
>
> For **Ethereum**: Proxy address: `0x8292bb45bf1ee4d140127049757c2e0ff06317ed`

The code of the MultiSign wallets is in Ripple's repository `ripple/RLUSD-Implementation`. Its design document says that
"Ripple has chosen to use on-chain multi-signature safeguards for _all_ internal accounts", through a `MultiSign`
contract:
https://github.com/ripple/RLUSD-Implementation/blob/58bf362b8a7f5c85912ddaed2ba1202f9f26361f/doc/rlusd-evm-compatible-design.md
