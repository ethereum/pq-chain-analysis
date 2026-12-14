---
id: mynawalletsimple7702-4ac2777d-7702-own-key-only
format: 2
title: MynaWalletSimple7702 accepts only the account's own key
status: confirmed
severity: INFORMATIONAL
justification: The account's own key is the only signer; an account that takes this logic as real code cannot authorise
  through it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ac2777da352d808c432e76874ad1c948bd4c009'
  name: MynaWalletSimple7702
  code: verified
  code_url: https://etherscan.io/address/0x4ac2777da352d808c432e76874ad1c948bd4c009#code
  copies: 2
  family: 9fcd6e480a49cd4cb94abb3bf417ae4f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move anything the account holds out, before taking real code at its address.
evidence_level: source
checks:
- id: code-here
  code: '0x4ac2777da352d808c432e76874ad1c948bd4c009'
  is: contract
  bytes: 1882
  says: the address runs its own 1,882 bytes of account logic
  for:
  - notes
- id: validate-selector
  selector: '0x4ac2777da352d808c432e76874ad1c948bd4c009'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the deployed logic has the ERC-4337 validateUserOp entry point
  for:
  - what
- id: recover
  source: '0x4ac2777da352d808c432e76874ad1c948bd4c009'
  file: src/MynaWalletSimple7702.sol
  line: 163
  has: address recovered = ECDSA.recover(customOpHash, userOp.signature);
  says: the signature is recovered with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4ac2777da352d808c432e76874ad1c948bd4c009'
  file: src/MynaWalletSimple7702.sol
  line: 165
  has: if (recovered != address(this)) {
  says: the recovered address must be the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x4ac2777da352d808c432e76874ad1c948bd4c009'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 entry point
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ac2777d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MynaWalletSimple7702 is EIP-7702 account logic: validateUserOp (src/MynaWalletSimple7702.sol
    line 118) rebuilds the operation hash from the sender, call data, nonce and deadline (line 162), recovers the
    signer with ECDSA.recover (line 163) and fails validation unless the recovered address equals address(this)
    (line 165). PQ-20, INFORMATIONAL (the row was LOW): as a delegation address(this) is the account, so its own
    key passes; an account that took this logic as real code could not authorise through it, and the logic has no
    other key or ERC-1271 path. The refuter agreed on the comparison and the missing other path.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers with ECDSA and requires address(this) (MynaWalletSimple7702.sol:163-165), with no other key or ERC-1271 path; as a delegation it keeps working."
  claims: "7f35cee0fa0feeda87b992ddcaaeccc5f64b8d1a9e89324b6fdbe9239f4b6c47"
related: []
---

## What happens

MynaWalletSimple7702 authorises an operation only when the recovered signer is the address the code runs at. As an EIP-7702 delegation that address is the account, so it keeps working. An account that takes this logic as real code fails the check, and no other key or contract-signature path exists.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x4ac2777da352d808c432e76874ad1c948bd4c009#code) recovers the signature with ECDSA and requires the result to equal address(this).
- [The logic](https://etherscan.io/address/0x4ac2777da352d808c432e76874ad1c948bd4c009#code) has no isValidSignature path, so a contract account is never asked another way.

## Reviewer notes

### Mechanism

validateUserOp (src/MynaWalletSimple7702.sol line 118) rebuilds the operation hash from the sender, call data, nonce and deadline (line 162), recovers the signer with ECDSA.recover (line 163) and sets SIG_VALIDATION_FAILED unless the recovered address equals address(this) (line 165). Under an EIP-7702 delegation address(this) is the delegating account, so its own key passes; an account that took this code as real code would have to recover to itself, and EIP-8151 returns no address for an account with code, so the check fails. The contract has no other signer and no isValidSignature function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A stored key or owner beside the account check: the only comparison is with address(this).
- Ruled out: An ERC-1271 path: the code has no isValidSignature selector.
- Ruled out: A path closed today: the code runs as delegate logic, where the comparison resolves to the account.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover is called from Solidity, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
