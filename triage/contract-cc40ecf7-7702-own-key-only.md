---
id: contract-cc40ecf7-7702-own-key-only
format: 2
title: EIP7702Batch account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4"
  name: EIP7702Batch
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14f223e84baa213f7c5aef47928cbd88ba5318b6#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  is: delegation
  target: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  says: 'the account''s code is an EIP-7702 delegation to EIP7702Batch'
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  is: 146
  says: 'the account''s transaction nonce is 146: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4'
  is: '30201128511252'
  says: 'the account holds 0.0000302 ETH'
  for:
  - evidence-3
- id: name
  source: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  file: contracts/DelegateContract.sol
  line: 7
  has: 'contract EIP7702Batch is EIP712 {'
  says: 'the verified logic is EIP7702Batch'
  for:
  - name
  - what
- id: own
  source: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  file: contracts/DelegateContract.sol
  lines:
  - 76
  - 77
  has: 'if (signer != address(this)) revert BadSignature();'
  says: 'a batch runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x14f223e84baa213f7c5aef47928cbd88ba5318b6'
  file: contracts/DelegateContract.sol
  line: 70
  has: 'if (msg.sender != address(this)) revert UnauthorizedCaller();'
  says: 'a batch runs only on the account''s own call'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs EIP7702Batch through an EIP-7702 delegation, which keeps working. Its only batch path needs the account's own call and a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x14f223e84baa213f7c5aef47928cbd88ba5318b6#code) runs a batch only when the signature recovers the account itself.
- The same [batch path](https://etherscan.io/address/0x14f223e84baa213f7c5aef47928cbd88ba5318b6#code) also requires the caller to be the account itself.
- The [account](https://etherscan.io/address/0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4) delegates to this logic, has nonce 146 and holds 0.0000302 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to EIP7702Batch 0x14f223e84baa213f7c5aef47928cbd88ba5318b6 (verified). execute(calls, nonce, deadline, signature) (line 70) requires msg.sender == address(this), checks the deadline and the stored nonce, recovers the EIP-712 batch digest with ECDSA and requires the signer to be address(this) (lines 76-77). There is no other execution path, owner, stored key or ERC-1271 function. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x14f223e84baa213f7c5aef47928cbd88ba5318b6)
- the delegate 0x14f223e84baa213f7c5aef47928cbd88ba5318b6 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xcc40ecf7eec22603ab0bdaf4ad09b4669fea6ba4: not verified
- Sourcify/Blockscout/Routescan for 0x14f223e84baa213f7c5aef47928cbd88ba5318b6: verified, name EIP7702Batch
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Source read (contracts/DelegateContract.sol): one external execute, gated by msg.sender == address(this) (line 70) and by the recovered signer == address(this) (lines 76-77); the only state is the nonce.
- Ruled out: another key, owner or module: none in the contract.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
