---
id: contract-e3dc822d-fixed-signer
format: 2
title: Paymaster stops sponsoring once its fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the fixed signer''s account takes real code, users lose the sponsorship; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  code: bytecode
  code_url: https://etherscan.io/address/0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321#code
  copies: 1
  upgradeable: 'no'
  admin: '0x433704c40f80cbff02e86fd36bc8bac5e31eb0c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a paymaster with a new signer before the signer account takes real code; the owner can still call
  withdrawTo.
evidence_level: bytecode
checks:
- id: signer
  call: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  fn: verifyingSigner()(address)
  is: '0x433704c40f80cbff02e86fd36bc8bac5e31eb0c1'
  says: verifyingSigner() returns 0x433704c4…
  for:
  - evidence-2
  - justification
- id: compare
  bytecode: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  has: 7f000000000000000000000000433704c40f80cbff02e86fd36bc8bac5e31eb0c16001600160a01b031614610a89
  says: the code compares an address with the signer fixed as a constant and branches on the result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the code carries OpenZeppelin''s ''ECDSA: invalid signature'' error, so it recovers with ECDSA'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: sel-validate
  selector: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the code has validatePaymasterUserOp of EntryPoint v0.6
  for:
  - what
- id: entrypoint
  call: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the paymaster serves EntryPoint v0.6
  for:
  - what
- id: signer-eoa
  code: '0x433704c40f80cbff02e86fd36bc8bac5e31eb0c1'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  is: '0'
  says: the paymaster's deposit at EntryPoint v0.6 is empty
  for:
  - what
- id: owner
  storage: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  slot: '0x0'
  is: '0x000000000000000000000000433704c40f80cbff02e86fd36bc8bac5e31eb0c1'
  says: slot 0 holds the owner 0x433704c4…, the signer's account
  for:
  - action
  - evidence-2
- id: owner-only
  call: '0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321'
  data: '0x205c2878000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: withdrawTo checks the caller against the owner
  for:
  - action
- id: ep-open
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 92
  has: function handleOps(UserOperation[] calldata ops, address payable beneficiary) public nonReentrant {
  says: EntryPoint v0.6 handleOps takes calls from anyone, so the signer's own code can submit after vouching
  for:
  - justification
  - notes
  - what
- id: "refill"
  selector: "0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321"
  fn: "deposit()"
  says: "the code has the deposit function that refills its EntryPoint balance"
  for:
  - what
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3dc822d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-4337 v0.6 paymaster comparing the recovered ECDSA address with a signer fixed as
    a constant in its bytecode (0x433704c4..., offset 0xa30), so moved to fixed-signer; transferOwnership changes
    only the owner, the same account. PQ-17 INFORMATIONAL, covered, so no unfixed. Correction by the reader after
    the verify_card rejection: the author''s unfixed no-vouch is dropped, because EntryPoint v0.6 handleOps takes
    calls from anyone (EntryPoint.sol 92, check ep-open), the signer is also the owner, and only the operator''s
    own deposit is at stake, so the operator vouches in its own transaction; What happens reworded. Dormant: deposit
    and ETH are 0, and a public deposit() can refill it. Refuter agreed with the first text.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant signer 0x4337\u2026b0c1 (compare, signer), ECDSA with no 1271, empty v0.6 deposit and owner-only withdrawTo are checked; the signer is the owner and the money is its own, so it vouches (covered)"
  claims: "658894dae85ccaca2403b5cc3a1341b3a383fbef2aad56d47058e90c6d25eeb5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer is a constant in the code; users lose the sponsorship inside ERC-4337 validation and cannot make it vouch; dormant until refilled"
  claims: "72effa63809372adab76f8b88673ff2f71b5b24c0e8c4fda8938a9f6f8c8b614"
related: []
---

## What happens

This ERC-4337 paymaster pays gas for user operations that a signer fixed in its code approves with ECDSA. If that account takes real code, sponsorships stop: users lose them, the signer does not, and they cannot make it vouch. Its EntryPoint deposit is empty at the block; anyone can refill it.

## Evidence

- The [runtime code](https://etherscan.io/address/0xe3dc822d77f8ca7ac74c30b0dffea9fcdcaaa321#code) compares the recovered address with a constant signer, uses ECDSA errors and has no ERC-1271 selector.
- The signer and owner [0x4337…b0c1](https://etherscan.io/address/0x433704c40f80cbff02e86fd36bc8bac5e31eb0c1) is an account without code at the block.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. validatePaymasterUserOp (0xf465c77e, EntryPoint v0.6 0x5ff137d4 per entryPoint()) hashes the operation (getHash 0x94e1fc19), recovers the paymaster signature with the ECDSA precompile (STATICCALL with all gas at 0xd19) and at 0xa30 compares the result with verifyingSigner, a PUSH32 constant 0x433704c4... in the runtime code; a mismatch returns validation data with the failure flag set, a match returns success. No function writes the signer: it is an immutable. Owner functions (Ownable, slot 0, also 0x433704c4...): withdrawTo (0x205c2878), addStake, unlockStake, withdrawStake, transferOwnership, renounceOwnership; transferOwnership changes the owner, not the signer. Owner functions check the caller, so they keep working if that account takes real code. The deposit at EntryPoint v0.6 and the ETH balance are 0 at the block; deposit() (0xd0e30db0) can refill it. Amended text: users submit the signer's approval through the EntryPoint, whose validation runs before any code of the signer; they lose the sponsorship and the signer does not: unfixed third-party, as on verifyingpaymaster-ba60b040.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the claimed root issue (a stored signer replaceable by transferOwnership): the recovered address is compared with a constant in the code (0xa30), not with storage slot 0; transferOwnership changes only the owner, so this is a fixed signer.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: an upgrade path: not a proxy, no DELEGATECALL and no upgrade selector (scaffold facts).
- Ruled out: a fixed gas amount to the precompile: the STATICCALL forwards GAS (0xd18-0xd19).
- Ruled out: use: no transactions or recoveries were read for this address; its EntryPoint deposit is 0 at the block, so it sponsors nothing until refilled.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
