---
id: kbtcv3-73e0c0d4-minter-key
format: 2
title: Kraken's KBTC mints from one EOA key a quantum attacker could forge
status: confirmed
severity: LOW
justification: One EOA mints without a cap; the owner, another EOA, can move the mint, the ownership and the ProxyAdmin.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  name: "KBTCV3"
  project: kraken
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98#code
  proxy_of: "0x35b436cea882b5a171a1d063f9f3e8b0a7499220"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x836263ae83750cd981aa9594002cd045bea08173"
value:
  usd: 381308418
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move MINTER_ROLE, the admin role, the ownership and the ProxyAdmin to accounts with post-quantum authorisation.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-role
  source: '0x35b436cea882b5a171a1d063f9f3e8b0a7499220'
  file: src/token/KBTCV3.sol
  lines: [108, 111]
  has: ') external onlyRole(MINTER_ROLE) {'
  says: mint is limited to MINTER_ROLE
  for: [what, justification, evidence-1]
- id: kraken
  source: '0x35b436cea882b5a171a1d063f9f3e8b0a7499220'
  file: src/token/KBTCV3.sol
  line: 21
  has: 'An upgradable ERC20 token contract for "Kraken Bitcoin" (KBTC).'
  says: the verified source names Kraken Bitcoin
  for: [project]
- id: impl
  storage: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000035b436cea882b5a171a1d063f9f3e8b0a7499220'
  says: the implementation slot holds KBTCV3
  for: [proxy_of, what]
- id: proxy-admin
  storage: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000836263ae83750cd981aa9594002cd045bea08173'
  says: the EIP-1967 admin slot holds the ProxyAdmin
  for: [admin, notes]
- id: upgrade
  source: '0x836263ae83750cd981aa9594002cd045bea08173'
  file: src/proxy/KBTCProxyAdmin.sol
  lines: [37, 42]
  has: ') external payable virtual onlyOwner {'
  says: the ProxyAdmin owner can upgrade the token
  for: [action, notes]
- id: supply
  call: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  fn: totalSupply()(uint256)
  is: '791134622010'
  says: 7,911.34622010 kBTC are outstanding
  for: [evidence-3, what]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006e5e00000000000000000000000000000000000000000000000000000462307923cf000000000000000000000000000000000000000000000000000000006b2d01af000000000000000000000000000000000000000000000000000000006b2d01bf0000000000000000000000000000000000000000000000070000000000006e5e'
  says: BTC/USD is $48,197.67 at the block
  for: [justification, notes]
- id: paused
  call: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  fn: paused()(bool)
  is: false
  says: the token was not paused at the block
  for: [notes]
- id: sweep
  source: '0x35b436cea882b5a171a1d063f9f3e8b0a7499220'
  file: src/token/KBTCV3.sol
  lines: [214, 222]
  has: ') external onlyOwner {'
  says: the owner's withdrawERC20 sweeps any ERC-20 balance the token holds to any address
  for: [notes]
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98']
  is: '0'
  says: the proxy holds no ETH
  for: [notes]
- id: self-balance
  call: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  fn: balanceOf(address)(uint256)
  args: ['0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98']
  is: '2238932'
  says: the proxy holds 0.02238932 of its own KBTC, sent to it
  for: [notes]
- id: r1-balance
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args: ['0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98']
  is: '100000000'
  says: the proxy holds 100,000,000 of an unpriced token sent to it
  for: [notes]
- id: r3-balance
  call: '0xa49dc04d118bdf4a3471f593c1bba0c99b2187ea'
  fn: balanceOf(address)(uint256)
  args: ['0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98']
  is: '1029590000000000000000'
  says: the proxy holds 1.02959e21 of an unpriced token airdropped to it
  for: [notes]
- id: r4-balance
  call: '0xaea46a60368a7bd060eec7df8cba43b7ef41ad85'
  fn: balanceOf(address)(uint256)
  args: ['0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98']
  is: '1100100000000000'
  says: the proxy holds 1.1001e15 of a second unpriced token airdropped to it
  for: [notes]
- id: minter
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x35316e03b117cd25209cd43d4bb7982caaf46324"]
  is: true
  says: "this account holds the minter role"
  for: [what, justification, evidence-1]
- id: minter-eoa
  code: "0x35316e03b117cd25209cd43d4bb7982caaf46324"
  is: empty
  says: "it has no code, so its key is ECDSA"
  for: [what, justification, evidence-1]
- id: pool-minter
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x0a686ce11818808d332db8b9891fb13ebe640085"]
  is: true
  says: "Kraken's CCIP pool holds the minter role too"
  for: [notes]
- id: owner
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  fn: "owner()(address)"
  is: "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"
  says: "the token owner is 0xe8b1eb88"
  for: [what, justification, action]
- id: owner-eoa
  code: "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"
  is: empty
  says: "the owner has no code"
  for: [what, justification, action]
- id: admin-role
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"]
  is: true
  says: "the owner holds the admin role, which grants and revokes the minter role"
  for: [what, justification, action]
- id: old-minter
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x05846731c556d70cad998bcc86fc9a1ca354025a"]
  is: false
  says: "the key that minted before no longer has the minter role"
  for: [notes]
- id: old-admin
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x05846731c556d70cad998bcc86fc9a1ca354025a"]
  is: false
  says: "nor the admin role"
  for: [notes]
- id: proxyadmin-owner
  call: "0x836263ae83750cd981aa9594002cd045bea08173"
  fn: "owner()(address)"
  is: "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"
  says: "the ProxyAdmin's owner is the same account"
  for: [what, justification, action]
- id: grants-minter
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"
  is: "0x"
  says: "the owner can grant the minter role to another account"
  for: [justification, action]
- id: passes-admin
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  data: "0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"
  is: "0x"
  says: "and the admin role"
  for: [action, notes]
- id: hands-over
  call: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  data: "0xf2fde38b000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"
  is: "0x"
  says: "it can start handing the token over"
  for: [action, notes]
- id: proxy-hands-over
  call: "0x836263ae83750cd981aa9594002cd045bea08173"
  data: "0xf2fde38b000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0xe8b1eb881a75543fbe6b250804cdc72adbfaab4d"
  is: "0x"
  says: "and the ProxyAdmin"
  for: [action, notes]
- id: mint-tx
  tx: "0xa36b0a31e7d307c2a31136ef211e122cde381f1772bc62a930c355636ead4afc"
  to: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  ok: true
  says: "a mint transaction to KBTC succeeded at block 26,680,192"
  for: [evidence-2, what]
- id: mint-log
  logs: "0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00000000000000000000000055af1e49cc799491a3e16a4faddbe742b66fd562"]
  from: 26680192
  to: 26680192
  has: "46b8190b"
  says: "it minted 11.86470155 KBTC"
  for: [evidence-2, what]
- id: sell-supply
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98", "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599", 100, "791134622010", 0]
  is: "10944808264"
  says: "Uniswap v3's pool 0x64869c8d4b7c5a6a2f102c9fceea7f7de846b672 would pay 109.45 WBTC for as many KBTC as exist"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran clean on the node at the block: one EOA holds the minter role, default admin and ProxyAdmin, minted in the window, token not paused"
  claims: "9dad3eb7de6fbbee01989502183240eedab9769aee72c9d1aeae26f8846de67e"
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26,590,000 and the LOW rating matches the rubric as re-rated: the owner EOA holds DEFAULT_ADMIN_ROLE and owns the ProxyAdmin, so one known operator can grant MINTER_ROLE to a PQ-controlled account or contract and revoke the EOA (step 3; the lead's ruling on #1838, precedent tectonicvalidator-78fdede8)."
  claims: "5312d578439e421ee1fcd005f08455b37f5d819919d74fb492b2a3ba7c172366"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. Minter 0x35316e03 and owner 0xe8b1eb88 are plain accounts, the old key holds no role, and supply times price gives the value. Every hand-over call passes. LOW stands (#1838)."
  claims: "a148a48f5f076240df85e529532c7084d5ae1ed04e69cc1a4ab973e212382929"
related: []
---

## What happens

Kraken's KBTC is a wrapped BTC whose mint accepts calls only from MINTER_ROLE. One account with no code holds it and mints; another owns the token and its ProxyAdmin. A quantum attacker who derives the first key mints KBTC without limit; the second key can also upgrade the token.

## Evidence

- [mint](https://etherscan.io/address/0x35b436cea882b5a171a1d063f9f3e8b0a7499220#code) is `external onlyRole(MINTER_ROLE)`, and [0x35316e03](https://etherscan.io/address/0x35316e03b117cd25209cd43d4bb7982caaf46324), an account with no code, holds that role.
- [This transaction](https://etherscan.io/tx/0xa36b0a31e7d307c2a31136ef211e122cde381f1772bc62a930c355636ead4afc) called the token directly and minted 11.86470155 KBTC.
- [KBTC](https://etherscan.io/token/0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98) has 7,911.35 tokens outstanding, about $381M at the block's BTC price. For that many forged ones, Uniswap's [WBTC pool](https://etherscan.io/address/0x64869c8d4b7c5a6a2f102c9fceea7f7de846b672) would pay 109.45 WBTC.

## Reviewer notes

### Mechanism

KBTC is a TransparentUpgradeableProxy at 0x73e0c0d4 whose implementation slot holds KBTCV3 0x35b436ce. mint(account,value) (KBTCV3 lines 108-113) requires MINTER_ROLE. At the block two accounts hold it: 0x35316e03, which has no code and minted at block 26,680,192, and Kraken's CCIP pool 0x0a686ce1, which has its own card (burnminttokenpool-0a686ce1). owner() is 0xe8b1eb88, an account with no code; it holds DEFAULT_ADMIN_ROLE and owns the ProxyAdmin 0x836263ae, whose upgradeAndCall (lines 37-43) is onlyOwner. So one key mints, and a second grants roles and replaces the implementation. Both have sent transactions, so their public keys are known. Kraken moved these roles from 0x05846731 between blocks 26,644,192 and 26,651,015.

### Checks

- Header facts at block 26,700,000: proxy 0x73e0c0d4, implementation 0x35b436ce, EIP-1967 admin 0x836263ae, upgradeable yes, name KBTCV3.
- Ruled out: a closed mint. mint's guards are MINTER_ROLE, whenNotPaused and notBlacklisted (KBTCV3 _update, lines 190-208), all controlled by the owner; the token was not paused at the block.
- The value is the token's whole supply at the block's BTC/USD price (7,911.34622010 KBTC, $48,197.67 per BTC), not funds held. The proxy holds no ETH, 0.02238932 KBTC and three unpriced tokens, which the owner's withdrawERC20 (lines 214-222) can sweep.
- What a forger can sell: Lending markets, Uniswap v4 and other venues aren't counted.
- LOW assumes that key moves to an account with post-quantum authorisation before an attack (the lead, #1838). A forger who already has it can undo a new minter.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the role and owner calls, and the mint transaction.
- 2026-12-11: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): corrected the mint-guard sentence (pause and blacklist exist and are owner-controlled), and backed the holdings claim with the received-token balances and the owner's withdrawERC20 sweep.
- 2026-12-11: MEDIUM, re-rated LOW by step 3 (#1838): one known operator can move the mint (precedent tectonicvalidator-78fdede8).
- 2026-12-26: moved to block 26,700,000 (#5330): Kraken changed the minter, the owner and the admin after the first reading; a pool quote added; rating unchanged.
