---
id: calibur-0c3c77e7-7702-own-key-only
format: 2
title: Calibur account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  name: Calibur
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x612373d7003d694220f7800eeaf8e3924c0951d3#code
  proxy_of: null
  copies: 14660
  family: '0xb12aa4bc4e1b15c9f45948affce3805fa4cb9d06f3847f942a96b2d20f1f9473'
  upgradeable: null
  admin: null
value:
  usd: 201345
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the account's code is an EIP-7702 delegation to 0x612373d7
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  is: 28
  says: the account's nonce is 28
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  is: '2203670599668724507'
  says: the account holds 2.2 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  is: '140026274888'
  says: the account holds 140,026 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  is: '58297598537'
  says: the account holds 58,298 USDC
  for:
  - evidence-3
- id: name
  source: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  file: pkgs/calibur/src/Calibur.sol
  has: contract Calibur is
  says: the verified logic is Calibur
  for:
  - name
  - what
  line: 39
- id: root
  source: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  file: pkgs/calibur/src/libraries/KeyLib.sol
  has: 'return Key({keyType: KeyType.Secp256k1, publicKey: abi.encode(address(this))});'
  says: the root key is the account's own address
  for:
  - evidence-1
  - what
  line: 46
- id: own
  source: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  file: pkgs/calibur/src/libraries/KeyLib.sol
  has: address result = ECDSA.tryRecoverCalldata(_hash, signature);
  says: a secp256k1 key is checked with ECDSA recovery
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 60
- id: uop
  source: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  file: pkgs/calibur/src/Calibur.sol
  has: bool isValid = key.verify(userOpHash, signature);
  says: user operations are verified against the chosen key
  for:
  - evidence-1
  - what
  line: 119
- id: erc1271
  source: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  file: pkgs/calibur/src/Calibur.sol
  has: if (KeyLib.toRootKey().verify(digest, wrappedSignature)) {
  says: a raw ERC-1271 signature is checked against the root key
  for:
  - evidence-2
  - what
  line: 147
- id: keys
  call: '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has registered no key beside its root key
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: ep
  call: '0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392'
  fn: ENTRY_POINT()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: user operations come only from the standard EntryPoint v0.8, which asks the account to validate them
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keyCount 0, so only the root key address(this) (KeyLib.sol:46) verifies; register/update/revoke and approveNative are onlyThis; uops via EntryPoint v0.8 checked against it"
  claims: "8952a0db08f64cb16a7e8e1ced90ba0efdd813e4970500780151c0a52ae4f893"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (700 to 14,660) and family (now keyed by the delegate) changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "b5566c35d0e27172ec8a81a7405df6d6039aef094298ac4747d31f73f398166e"
related: []
---

## What happens

This account runs Calibur through an EIP-7702 delegation, which keeps working. It has registered no other key, so its signed calls and ERC-1271 answers count only for its own key. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x612373d7003d694220f7800eeaf8e3924c0951d3#code) treats the account's own address as its root key, checked by ECDSA.
- The account has [registered no other key](https://etherscan.io/address/0x612373d7003d694220f7800eeaf8e3924c0951d3#code); only the account itself can register one.
- The [account](https://etherscan.io/address/0x0c3c77e7e5cd0475e82aa70e0cf4c1bcd09e5392) delegates to this logic, has nonce 28 and holds 2.2 ETH, 140,026 USDT and 58,298 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Calibur 0x612373d7003d694220f7800eeaf8e3924c0951d3 (verified). With no registered key (keyCount 0), the only key is the root key, the account's own address (KeyLib line 46), checked by ECDSA recovery (KeyLib line 60). User operations (line 119), signed batches and ERC-1271 answers (line 147) verify against it; register, update and revoke run only for the account itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 700 new accounts delegating to 0x612373d7003d694220f7800eeaf8e3924c0951d3; XATU's code changes show 14,660 accounts on it at the block.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: a registered key (P-256, WebAuthn or another secp256k1): keyCount() is 0 at the block.
- Ruled out (#722): another entry point or native spender: the entry point is EntryPoint v0.8 at the block, and updateEntryPoint, approveNative and register run only for the account itself.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 87 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): keyCount is 0 and the entry point is EntryPoint v0.8, so only the root key acts; the account holds ETH, USDT and USDC.
- 2026-12-24: copies 700 -> 14,660, every account on the delegate at block 26,590,000 (#3670).
