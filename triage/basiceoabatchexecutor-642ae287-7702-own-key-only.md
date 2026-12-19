---
id: basiceoabatchexecutor-642ae287-7702-own-key-only
format: 2
title: BasicEOABatchExecutor account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  name: BasicEOABatchExecutor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0#code
  proxy_of: null
  copies: 1
  family: '0x1cfd272b13479cbecb137b592a2c96906a53de3b057c7f1d4c08a8e3f19f7fbc'
  upgradeable: null
  admin: null
value:
  usd: 78
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- basiceoabatchexecutor-447a09bf-7702-own-key-only
checks:
- id: name
  source: '0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0'
  file: BasicEOABatchExecutor.sol
  has: contract BasicEOABatchExecutor is ERC7821 {
  says: the verified logic is BasicEOABatchExecutor
  for:
  - name
  - what
  line: 9
- id: self
  source: '0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0'
  file: lib/solady/src/accounts/ERC7821.sol
  has: require(msg.sender == address(this));
  says: a batch with no opData runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 127
- id: own
  source: '0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0'
  file: BasicEOABatchExecutor.sol
  has: bool success = ECDSA.recoverCalldata(hash, signature) == address(this);
  says: its ERC-1271 answer is yes only for a signature by the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 23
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
- id: deleg
  code: '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: delegation
  target: '0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0'
  says: the account's code is an EIP-7702 delegation to the verified BasicEOABatchExecutor logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: 6
  says: the account's transaction nonce is 6
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: 17785350082742547
  says: the account holds 0.0178 ETH
  for:
  - evidence-3
- id: tok-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: 50000000
  says: the account holds 50 USDT
  for:
  - evidence-3
  - notes
---

## What happens

This account runs BasicEOABatchExecutor through an EIP-7702 delegation, which keeps working. It answers ERC-1271 only for its own key, and runs a batch only when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0#code) answers ERC-1271 requests only for signatures that recover the account itself.
- Its [batch execute](https://etherscan.io/address/0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0#code) runs only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0x642ae2871cf7a9313aea3730ac08739d6cef4b5b) delegates to this logic, has nonce 6 and holds 0.0178 ETH and 50 USDT.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BasicEOABatchExecutor. isValidSignature recovers the signer with ECDSA and answers the ERC-1271 magic value only when it equals address(this); execute(calls) with no opData requires msg.sender == address(this). The logic keeps no stored key or owner. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0; the delegate's runtime code is 1,043 bytes and its hash equals the carded twin delegate 0x00000000bebedb7c30ee418158e26e31a5a8f3e2's code. The account holds 0.0178 ETH and 50 USDT and has nonce 6.
- Accounts on this delegate: 1. This is the only account on the delegate.
- The code reading is the carded twin's (basiceoabatchexecutor-447a09bf-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (basiceoabatchexecutor-447a09bf-7702-own-key-only).
