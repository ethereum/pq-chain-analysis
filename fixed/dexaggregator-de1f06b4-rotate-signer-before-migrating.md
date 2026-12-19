---
id: dexaggregator-de1f06b4-rotate-signer-before-migrating
format: 2
title: Swap router stops working if its backend signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an approved key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  name: DexAggregator
  code: verified
  code_url: https://etherscan.io/address/0xde1f06b449449e71f7a4e44d215323420ee1d99f#code
  copies: 1
  admin: '0x3075e0223634269590927c4f252fe29659128176'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner approve a new backend key with updateInternalCaller before the old key's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  file: contracts/libraries/LibRouter.sol
  line: 145
  has: signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile and an unrecovered signer reverts
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  file: contracts/libraries/LibRouter.sol
  line: 232
  has: if iszero(eq(sload(keccak256(0, 0x40)), 1)) {
  says: the recovered signer must be marked 1 in the internalCallers mapping, otherwise the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: swapfn
  source: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  file: contracts/DexAggregator.sol
  line: 318
  has: address fromAddress = verifyBackendSignature(swapData);
  says: the swap function verifies the backend signature before it swaps
  for:
  - what
- id: setter
  source: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  file: contracts/DexAggregator.sol
  line: 41
  has: function updateInternalCaller(address caller, bool value) external onlyOwner {
  says: the owner can approve or remove a signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  fn: owner()(address)
  is: '0x3075e0223634269590927c4f252fe29659128176'
  says: the owner who can change the keys
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x3075e0223634269590927c4f252fe29659128176'
  is: empty
  says: the owner is a plain account, not a contract
  for:
  - action
  - evidence-2
  - justification
- id: signer-set
  call: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  fn: internalCallers(address)(bool)
  args:
  - '0x28de4113921bd79388b0ef80a259f871977442e9'
  is: true
  says: the key recovered in the cited swap is an approved key
  for:
  - evidence-3
- id: signer-eoa
  code: '0x28de4113921bd79388b0ef80a259f871977442e9'
  is: empty
  says: that approved key's account has no code at the block
  for:
  - evidence-3
- id: tx
  tx: '0x73c5bf664f20be1149fe36a05771c9eea311f6bdd935b24e65cbeb6fc9853b18'
  to: '0xde1f06b449449e71f7a4e44d215323420ee1d99f'
  ok: true
  says: a real swap call to this router succeeded in block 26,176,329
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-de1f06b4, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Swap router stops working if its backend signing key moves to real code. This swap router runs a
    swap only when a backend key approved by its owner signs it. It recovers that key with ECDSA. If an approved
    key''s account takes real code, its signatures stop counting and swaps fail until the owner approves another
    key. An EIP-7702 delegation keeps working. Have the owner approve a new backend key with updateInternalCaller
    before the old key''s account takes real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This swap router runs a swap only when a backend key approved by its owner signs it. It recovers that key with ECDSA. If an approved key's account takes real code, its signatures stop counting and swaps fail until the owner approves another key. An EIP-7702 delegation keeps working.

## Evidence

- [The signature check](https://etherscan.io/address/0xde1f06b449449e71f7a4e44d215323420ee1d99f#code) recovers the signer with ECDSA and requires it to be an approved key.
- [updateInternalCaller](https://etherscan.io/address/0xde1f06b449449e71f7a4e44d215323420ee1d99f#code) lets the owner, a plain account, approve or remove a key.
- [A swap](https://etherscan.io/tx/0x73c5bf664f20be1149fe36a05771c9eea311f6bdd935b24e65cbeb6fc9853b18) went through with a key that is still approved, and that key is a plain account.

## Reviewer notes

### Mechanism

swapWithBackendSignature and estimateSwapGas (DexAggregator.sol 303-320) call verifyBackendSignature, which calls LibRouter.verifySignature. It builds an EIP-712 digest that binds the router, the caller, the recipient, the assets and the deadline, recovers the signer with ecrecover (recoverSigner, LibRouter.sol 145; address zero reverts), and then reads internalCallers[signer] from storage slot 2 (LibRouter.sol 227-237). Anything but 1 reverts with InvalidSignature. Under EIP-8151 ecrecover returns nothing for an account with real code, so a key in that state gives address zero and the swap reverts. The owner (Ownable2Step) sets keys with updateInternalCaller (DexAggregator.sol 41). The router holds no funds; users only approve tokens to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for approved keys with real code: the signature check has none (LibRouter.sol 145-148, 227-237).
- Ruled out: a fixed gas amount for the recovery: ecrecover is the Solidity builtin and gets all the gas, so no gas fault.
- Ruled out: paused: the router is not paused at the block, and the owner can pause it.
- Ruled out: how many keys are approved: the mapping cannot be listed without event logs; only the key in the cited swap is shown as approved.
- Ruled out: who holds the backend key and the owner key: not shown on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
