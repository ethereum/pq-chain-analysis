---
id: kbtcv3-73e0c0d4-minter-key
format: 2
title: Kraken's KBTC mints from one EOA key a quantum attacker could forge
status: confirmed
severity: LOW
justification: One EOA owns KBTC, holds MINTER_ROLE and the ProxyAdmin, and minted in the window; one operator can move the mint.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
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
  usd: 334087018
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Grant MINTER_ROLE to a contract that verifies post-quantum signatures, revoke the EOA, and move ownership to a PQ account.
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
- id: v3-grant
  source: '0x35b436cea882b5a171a1d063f9f3e8b0a7499220'
  file: src/token/KBTCV3.sol
  lines: [398, 404]
  has: '_grantRole(MINTER_ROLE, _owner);'
  says: the V3 upgrade grants the owner the minter role
  for: [what, justification, notes]
- id: init-grant
  source: '0x35b436cea882b5a171a1d063f9f3e8b0a7499220'
  file: src/token/KBTCV3.sol
  lines: [87, 89]
  has: '_grantRole(DEFAULT_ADMIN_ROLE, account);'
  says: initialization gives the owner the default admin role
  for: [what, justification]
- id: kraken
  source: '0x35b436cea882b5a171a1d063f9f3e8b0a7499220'
  file: src/token/KBTCV3.sol
  line: 21
  has: 'An upgradable ERC20 token contract for "Kraken Bitcoin" (KBTC).'
  says: the verified source names Kraken Bitcoin
  for: [project]
- id: owner
  call: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  fn: owner()(address)
  is: '0x05846731c556d70cad998bcc86fc9a1ca354025a'
  says: the token owner is 0x05846731c556d70cad998bcc86fc9a1ca354025a
  for: [what, justification, action]
- id: owner-eoa
  code: '0x05846731c556d70cad998bcc86fc9a1ca354025a'
  is: empty
  says: the owner has no code
  for: [what, justification]
- id: minter-role-owner
  call: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x05846731c556d70cad998bcc86fc9a1ca354025a']
  is: true
  says: the owner holds MINTER_ROLE
  for: [what, justification]
- id: admin-role-owner
  call: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x05846731c556d70cad998bcc86fc9a1ca354025a']
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE and can grant or revoke roles
  for: [action, justification]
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
- id: proxyadmin-owner
  call: '0x836263ae83750cd981aa9594002cd045bea08173'
  fn: owner()(address)
  is: '0x05846731c556d70cad998bcc86fc9a1ca354025a'
  says: the ProxyAdmin's owner is the same EOA
  for: [what, justification, action]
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
  is: '712871821504'
  says: 7,128.71821504 kBTC are outstanding
  for: [evidence-3, what]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006bcf0000000000000000000000000000000000000000000000000000044328ddbcd9000000000000000000000000000000000000000000000000000000006b18ca6c000000000000000000000000000000000000000000000000000000006b18cab30000000000000000000000000000000000000000000000070000000000006bcf'
  says: BTC/USD is $46,864.95 at the block
  for: [justification, notes]
- id: mint-tx
  tx: '0x028be557839cbe3408fae21c916cbf1740ce13f3834668abd62f09777d1ed2b2'
  to: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  ok: true
  says: a mint transaction to KBTC succeeded at block 26,570,495
  for: [evidence-2, what]
- id: mint-log
  logs: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x00000000000000000000000055af1e49cc799491a3e16a4faddbe742b66fd562']
  from: 26570495
  to: 26570495
  min: 1
  says: KBTC minted to 0x55af1e49cc799491a3e16a4faddbe742b66fd562 in that block
  for: [evidence-2, what]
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
  is: '728655'
  says: the proxy holds 0.00728655 of its own KBTC, sent to it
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
related: []
---

## What happens

Kraken's KBTC is a wrapped BTC whose mint accepts calls only from MINTER_ROLE. The role, the token ownership and the ProxyAdmin all sit on one address with no code, which minted in the window. A quantum attacker who derives that key mints KBTC without limit and upgrades the token.

## Evidence

- [mint](https://etherscan.io/address/0x35b436cea882b5a171a1d063f9f3e8b0a7499220#code) is `external onlyRole(MINTER_ROLE)`, and the owner holds that role.
- [This transaction](https://etherscan.io/tx/0x028be557839cbe3408fae21c916cbf1740ce13f3834668abd62f09777d1ed2b2) called the token directly and minted 13.4574245 kBTC.
- [KBTC](https://etherscan.io/token/0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98) has 7,128.71821504 tokens outstanding, an upper bound of about $334M at the block's BTC price, not funds held.

## Reviewer notes

### Mechanism

KBTC is a TransparentUpgradeableProxy at 0x73e0c0d4 whose implementation slot holds KBTCV3 0x35b436ce. mint(account,value) (KBTCV3 line 108-113) requires MINTER_ROLE. The V3 reinitializer (lines 398-405) grants DEFAULT_ADMIN_ROLE, MINTER_ROLE and BURNER_ROLE to owner(); owner() at the block is 0x05846731c556d70cad998bcc86fc9a1ca354025a, an account with no code. The same address owns the ProxyAdmin 0x836263ae (its owner() answers 0x05846731), and KBTCProxyAdmin.upgradeAndCall (lines 37-43) is onlyOwner. So one secp256k1 key can mint, burn, grant roles and replace the implementation. The mint transaction 0x028be557 called the token directly (tx.to is the proxy) and emitted a Transfer from the zero address to 0x55af1e49; the mint guard means its caller was the role holder. A quantum attacker needs the owner's public key, which is known because the address has sent transactions.

### Checks

- Header facts read at block 26,590,000: proxy 0x73e0c0d4, implementation 0x35b436ce, EIP-1967 admin 0x836263ae, upgradeable yes, name KBTCV3.
- Ruled out: a contract owner or minter. owner() and the ProxyAdmin owner both answer 0x05846731, and eth_getCode there is empty at the block.
- Ruled out: a closed mint. mint's guards are MINTER_ROLE, whenNotPaused and notBlacklisted (KBTCV3 _update, lines 190-208), all of them controlled by the owner through the roles it holds; the token was not paused at the block, and the role holder minted in the window.
- The value is the token's whole supply at the block's BTC/USD price (7,128.71821504 kBTC, $46,864.95 per BTC), not funds held. The proxy holds 0 ETH and none of tools/tokens.json's priced tokens; of the four tokens it ever received (the ERC-20 transfer list with to_address = the proxy, checked 2026-12-11), it still holds 0.00728655 of its own KBTC and dust of three unpriced tokens, all of it sweepable by the owner's withdrawERC20.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the role and owner calls, and the mint transaction.
- 2026-12-11: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): corrected the mint-guard sentence (pause and blacklist exist and are owner-controlled), and backed the holdings claim with the received-token balances and the owner's withdrawERC20 sweep.
- 2026-12-11: MEDIUM, re-rated LOW by step 3 (#1838): one known operator can move the mint (precedent tectonicvalidator-78fdede8).
