---
id: contract-caceafff-7702-own-key-only
format: 2
title: PayMaster account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xcaceafffeeb1da7d3e60c5d236ab0f35e4079554"
  name: PayMaster
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78f5eacad9bbece1d479d406720be97b9916915e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 87
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xcaceafffeeb1da7d3e60c5d236ab0f35e4079554'
  is: delegation
  target: '0x78f5eacad9bbece1d479d406720be97b9916915e'
  says: the account's code is an EIP-7702 delegation to PayMaster
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xcaceafffeeb1da7d3e60c5d236ab0f35e4079554'
  is: 572
  says: 'the account''s transaction nonce is 572: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcaceafffeeb1da7d3e60c5d236ab0f35e4079554'
  is: '16492063192755841'
  says: the account holds 0.0165 ETH
  for:
  - evidence-3
- id: name
  source: '0x78f5eacad9bbece1d479d406720be97b9916915e'
  file: contracts/paymaster.sol
  line: 2791
  has: 'contract PayMaster {'
  says: 'the verified logic is PayMaster'
  for:
  - name
  - what
- id: own
  source: '0x78f5eacad9bbece1d479d406720be97b9916915e'
  file: contracts/paymaster.sol
  lines:
  - 2820
  - 2821
  has: 'require(recovered == address(this), "Invalid signature");'
  says: 'a signed batch runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x78f5eacad9bbece1d479d406720be97b9916915e'
  file: contracts/paymaster.sol
  line: 2808
  has: 'require(msg.sender == address(this), "Invalid authority");'
  says: 'an unsigned batch runs only when the account calls itself'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and self checks hold: paymaster.sol 2807-2823 runs batches only for msg.sender == address(this) or ECDSA.recover == address(this); no other function, owner or ERC-1271"
  claims: "f884fd04601fb01cfd665e7d2ae7c514b95a4fc3e47a1a41b560c3f9c2107eb1"
related: []
---

## What happens

This account runs PayMaster through an EIP-7702 delegation, which keeps working. A batch runs only on a signature recovering the account itself, or when the account calls itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x78f5eacad9bbece1d479d406720be97b9916915e#code) runs a signed batch only when the signature recovers the account itself.
- Its [unsigned execute](https://etherscan.io/address/0x78f5eacad9bbece1d479d406720be97b9916915e#code) runs a batch only when the account calls itself.
- The [account](https://etherscan.io/address/0xcaceafffeeb1da7d3e60c5d236ab0f35e4079554) delegates to this logic, has nonce 572 and holds 0.0165 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to PayMaster 0x78f5eacad9bbece1d479d406720be97b9916915e (verified). executeWithSignature(calls, signature) (lines 2813-2823) hashes the batch with the stored nonce, recovers the signer with ECDSA over the EIP-191 message and requires it to equal address(this) (lines 2820-2821). execute(calls) (lines 2807-2810) runs only when msg.sender is the account itself. The only state is the nonce slot; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x78f5eacad9bbece1d479d406720be97b9916915e)
- the delegate 0x78f5eacad9bbece1d479d406720be97b9916915e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xcaceafffeeb1da7d3e60c5d236ab0f35e4079554: not verified
- Sourcify/Blockscout/Routescan for 0x78f5eacad9bbece1d479d406720be97b9916915e: verified, name PayMaster
- value at block 26,650,000: 0.02 ETH + 9 priced tokens = $87
- Source read on Etherscan: the contract has no other function that authorises a call.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) (lines 2820-2821).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it.
