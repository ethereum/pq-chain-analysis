---
id: sweeprbatchv5partnerfees-9728af50-rotate-signer-before-migrating
format: 2
title: Sweepr sweeps stop if its fee signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9728af50eee177869b044a8011203b771d67cfeb'
  name: SweeprBatchV5PartnerFees
  project: sweepr
  code: verified
  code_url: https://etherscan.io/address/0x9728af50eee177869b044a8011203b771d67cfeb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3d790019e072d9b1f62c17ffdbcc7fee401ea272'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the fee signer with setFeeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: entry
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  lines:
  - 163
  - 176
  has: _validateFeeAuthorization(feeAuth, outputToken, feeSignature);
  says: the sweep entry point validates the fee authorization before anything else
  for:
  - what
- id: validate
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  lines:
  - 262
  - 264
  has: if (feeAuth.user != msg.sender) revert InvalidFeeAuthorization();
  says: the authorization must name the caller and be within its deadline
  for:
  - what
- id: recover
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  lines:
  - 273
  - 274
  has: if (recovered != feeSigner) revert InvalidFeeSignature();
  says: the recovered address must equal the stored feeSigner
  for:
  - evidence-1
  - what
- id: zero
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  lines:
  - 338
  - 339
  has: if (signer == address(0)) revert InvalidFeeSignature();
  says: a zero recovery reverts with InvalidFeeSignature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  lines:
  - 119
  - 123
  has: function setFeeSigner(address newSigner) external onlyOwner {
  says: the owner can write a new nonzero fee signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9728af50eee177869b044a8011203b771d67cfeb'
  fn: owner()(address)
  is: '0x3d790019e072d9b1f62c17ffdbcc7fee401ea272'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x3d790019e072d9b1f62c17ffdbcc7fee401ea272'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, so it can still send transactions
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x3d790019e072d9b1f62c17ffdbcc7fee401ea272'
  is: 17
  says: the owner has sent 17 transactions
  for:
  - notes
- id: signer
  call: '0x9728af50eee177869b044a8011203b771d67cfeb'
  fn: feeSigner()(address)
  is: '0xa4a0c9d3e422466e1a55a0a910bf51d552895b5d'
  says: the fee signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0xa4a0c9d3e422466e1a55a0a910bf51d552895b5d'
  is: empty
  says: the fee signer's account has no code at the block
  for:
  - evidence-2
- id: router1
  call: '0x9728af50eee177869b044a8011203b771d67cfeb'
  fn: allowedRouters(address)(bool)
  args:
  - '0xcf5540fffcdc3d510b18bfca6d2b9987b0772559'
  is: true
  says: the first router set at deployment is enabled
  for:
  - notes
- id: router2
  call: '0x9728af50eee177869b044a8011203b771d67cfeb'
  fn: allowedRouters(address)(bool)
  args:
  - '0x6131b5fae19ea4f9d964eac0408e4408b66337b5'
  is: true
  says: the second router set at deployment is enabled
  for:
  - notes
- id: routerset
  logs: '0x9728af50eee177869b044a8011203b771d67cfeb'
  topic: '0x81639ab8f3fbb025b1e08849071d6ba211e0153cc8c447680595775116b67a1a'
  from: 25467002
  to: 25467002
  count: 2
  says: the deployment added two routers (RouterAdded at block 25,467,002)
  for:
  - notes
- id: permit2
  code: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: contract
  says: Permit2 has code at the block
  for:
  - notes
- id: permit2ref
  call: '0x9728af50eee177869b044a8011203b771d67cfeb'
  fn: PERMIT2()(address)
  is: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  says: the Permit2 address the contract calls
  for:
  - notes
- id: lock
  storage: '0x9728af50eee177869b044a8011203b771d67cfeb'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the reentrancy lock (slot 4) is clear
  for:
  - notes
- id: pull
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  line: 240
  has: PERMIT2.permitTransferFrom(permit, transferDetails, msg.sender, permitSignature);
  says: tokens are pulled from the caller inside the sweep call
  for:
  - notes
- id: nofallback
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  lines:
  - 325
  - 341
  has: address signer = ecrecover(digest, v, r, s);
  says: _recover uses ecrecover only, with no ERC-1271 call
  for:
  - notes
- id: gas
  bytecode: '0x9728af50eee177869b044a8011203b771d67cfeb'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL takes the remaining gas (GAS opcode), not a constant
  for:
  - notes
- id: team
  source: '0x9728af50eee177869b044a8011203b771d67cfeb'
  file: src/SweeprBatchV5PartnerFees.sol
  line: 13
  has: Sweepr-signed
  says: the verified source names Sweepr as the fee signer's operator
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9728af50, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SweeprBatchV5PartnerFees: the only sweep function checks a fee authorization signed by the stored
    feeSigner (no code) every time, even at zero fee; a zero recovery reverts InvalidFeeSignature; no ERC-1271 and
    no unsigned path (PQ-17, not PQ-19). The owner (EIP-7702-delegated account, 17 txs) can setFeeSigner (simulated
    call succeeds). Live: both routers enabled, Permit2 has code. No later Sweepr version found. whose left empty
    (holds 0 ETH; tokens pass through in-call). LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish a live sweep path requiring feeSigner recovery, no signature fallback, and an active owner's setFeeSigner rotation; no duplicate is filed."
  claims: "f8dd956983e040ebcf3c166448fe13ffae695000aaab82eeb0dc67bdc3b30e4d"
related: []
---

## What happens

This contract swaps a user's tokens through Permit2 and splits fees; every sweep needs a fee authorization signed by one stored key. If that key's account takes real code, sweeps revert until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x9728af50eee177869b044a8011203b771d67cfeb#code) recovers the fee signature with ecrecover, reverts on zero and requires the stored feeSigner.
- The [owner](https://etherscan.io/address/0x3d790019e072d9b1f62c17ffdbcc7fee401ea272) can replace the key with setFeeSigner; the signer's account has no code at the block.

## Reviewer notes

### Mechanism

The sweep entry point, sweepWithPermit2AndFeeSplit, calls _validateFeeAuthorization first: the authorization must name the caller, match the output token, be before its deadline and use a fresh nonce; then _recover runs ecrecover on its EIP-712 digest and the result must equal the stored feeSigner, else InvalidFeeSignature. _recover itself reverts with InvalidFeeSignature when ecrecover returns zero, which is what a signer with real code gets under EIP-8151. setFeeSigner (onlyOwner) writes a new nonzero key. State at block 26,438,999: feeSigner is 0xa4a0...5b5d, an account with no code; the owner is 0x3d79...a272, an account with an EIP-7702 delegation that has sent 17 transactions; both routers set at deployment are enabled; Permit2 has code; the reentrancy lock is clear. The signed path is live. Tokens are pulled from the user by Permit2 inside the same call, so a reverted sweep leaves them with the user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recover only calls ecrecover (lines 325-341).
- Ruled out: a sweep without the fee signature: sweepWithPermit2AndFeeSplit validates it before pulling any token (line 176).
- Ruled out: a signature checked after others relied on it: the fee authorization is checked in the same call that uses it, and must name the caller (line 262).
- Ruled out: a fixed gas amount on the recovery: the recovery's staticcall passes all remaining gas (GAS then STATICCALL in the runtime code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
