---
id: delegate-1baac98e-7702-own-key-only
format: 2
title: Delegate batch account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1baac98e17a2c156ff7aa61769557c6ea9d00d4b'
  name: Delegate
  code: verified
  code_url: https://etherscan.io/address/0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc#code
  copies: 185
  family: '0xa47d976c71f983eaaf26bbf15b68d09409fa72f167b4cd783b5a48ac959f5af3'
value:
  usd: 91
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x1baac98e17a2c156ff7aa61769557c6ea9d00d4b'
  is: delegation
  target: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  says: the account's code is an EIP-7702 delegation to 0x5884bff4
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x1baac98e17a2c156ff7aa61769557c6ea9d00d4b'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1baac98e17a2c156ff7aa61769557c6ea9d00d4b'
  is: '50000000000000000'
  says: the account holds 0.05 ETH
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1baac98e17a2c156ff7aa61769557c6ea9d00d4b'
  is: '674892'
  says: the account holds 0.674892 USDC
  for:
  - evidence-3
- id: name
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: src/Delegate.sol
  line: 24
  has: contract Delegate {
  says: the verified logic is Delegate
  for:
  - name
  - what
- id: ecdsaonly
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: src/Delegate.sol
  lines:
  - 111
  - 119
  has: revert InvalidSignatureType(signatureType);
  says: only the "ecdsa" signature type is accepted; any other reverts
  for:
  - evidence-1
  - what
- id: rec
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: src/Delegate.sol
  line: 114
  has: address recovered = ECDSA.recover(ethSignedMessageHash, intent.signature);
  says: the signed intent recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: src/Delegate.sol
  lines:
  - 115
  - 116
  has: if (recovered != address(this)) {
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: src/Delegate.sol
  line: 191
  has: 'if (msg.sender != address(this)) revert InvalidAuthority({actual: msg.sender, expected: address(this)});'
  says: the unsigned batch is closed to callers other than the account
  for:
  - action
  - what
- id: no1271
  selector: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: used
  tx: '0xe0734c4e1d29f5c0ac286443eb27b6c3b52991f9ec8882f8706b46909d7fae7f'
  to: '0x279b834717c32a6cbce841f05434736c53457a21'
  ok: true
  says: another account's batch transaction succeeded
  for:
  - evidence-2
- id: intent
  logs: '0x1baac98e17a2c156ff7aa61769557c6ea9d00d4b'
  topic: '0x99e8c6914253d8c47bce78026c404b3e0ed1f82373fede49f6556939147ad718'
  from: 26153211
  to: 26153211
  count: 1
  says: this account ran one signed intent (IntentSubmitted) in that transaction's block
  for:
  - evidence-2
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1baac98e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to verified Delegate logic (0x5884bff4): execute runs a batch
    only when ECDSA recovers the account itself, and selfExecute only when the account calls itself; no ERC-1271
    or stored key. If it took this logic as real code it could neither sign nor send, so its 0.05 ETH and 0.67 USDC
    would lock; the delegation keeps working (a family replay passes under EIP-8151): a migration notice (PQ-20),
    re-rated from the old LOW to INFORMATIONAL, impact funds-locked. Three other accounts delegating to the same
    logic get rows added from this one. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute accepts only \"ecdsa\" with ECDSA.recover == address(this) (Delegate.sol:111-119), selfExecute needs msg.sender == this (191), no 1271; receipt shows IntentSubmitted relayed by 0x279b8347"
  claims: "9cfced0f87246ed8c5c9431a29e675a33414c441a61e2ca2898f4f02455c9b89"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 185, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "452db354646fe57f17bcacb56db0ad810487b267f79a4210deec66b309a89f9b"
related: []
---

## What happens

This account runs a batch-call logic through an EIP-7702 delegation, which keeps working. A batch runs only with an ECDSA signature recovering the account itself, or when the account calls itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc#code) runs a signed intent only when ECDSA recovers the account's own address; it has no other signature check.
- Another account [relayed an intent](https://etherscan.io/tx/0xe0734c4e1d29f5c0ac286443eb27b6c3b52991f9ec8882f8706b46909d7fae7f) this account signed, and it ran through the signed path.
- The [account](https://etherscan.io/address/0x1baac98e17a2c156ff7aa61769557c6ea9d00d4b) delegates to this logic, has nonce 1 and holds 0.05 ETH and 0.67 USDC.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to Delegate 0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc (verified, src/Delegate.sol). execute(Intent) (lines 100-140) accepts only signatureType "ecdsa" (lines 111, 118-119), recovers the signer of the intent's digest with OpenZeppelin ECDSA (line 114) and reverts unless it equals address(this) (lines 115-116); then it records each chain batch and runs its calls. selfExecute (line 191) requires msg.sender == address(this). The logic stores only processed batch ids; it has no owner, stored key, module or ERC-1271 path, and fallback/receive are empty. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so neither path could move its 0.05 ETH and 0.67 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 185 accounts delegate to this code.
- Ruled out: an ERC-1271 or other key path: the delegate's runtime code has no isValidSignature(bytes32,bytes) selector, any signature type other than "ecdsa" reverts (line 119), and the recovered address is compared with address(this) only (line 115).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA calls the precompile through Solidity's ecrecover (ECDSA.sol line 148), which forwards all gas; the family's replay 0xa4a1fdfe... (another account, 0x4466ae4e..., of the same code) succeeds under EIP-8151 alone. Not cited: it is another account.
- Ruled out: unused: three IntentSubmitted events from this account between blocks 26,151,914 and 26,153,211, each relayed by account 0x279b8347... (itself delegated to the same logic) through its selfExecute; the account holds ETH and USDC.
- Ruled out: other copies (185 more addresses run this code as a delegation) are their own rows, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 186 -> 185, every account on the delegate at block 26,438,999 (#3670).
