---
id: sponsorpaymaster-7b40d0ac-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only a signer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A signer key fixed in code validates sponsorship; if that account takes real code, sponsorship stops."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41"
  name: "SponsorPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41#code
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x25fa2a4a722d1a8cb941eefda5a0fdab9a011f20"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Deploy a new paymaster with a new signer key before the signer's account takes real code."
evidence_level: source
checks:
- id: signer-immutable
  source: "0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41"
  file: "@account-abstraction/contracts/samples/VerifyingPaymaster.sol"
  line: 25
  has: "address public immutable verifyingSigner;"
  says: "the paymaster fixes its signer at deployment"
  for: [what, evidence-1, justification, action]
- id: signer-check
  source: "0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41"
  file: "@account-abstraction/contracts/samples/VerifyingPaymaster.sol"
  line: 83
  has: "if (verifyingSigner != ECDSA.recover(hash, signature)) {"
  says: "sponsorship is refused unless the signature recovers the fixed signer"
  for: [what, evidence-1, justification]
- id: key-getter
  call: "0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41"
  data: "0x23d9ac9b"
  is: "0x000000000000000000000000b867ae9cbddf380d97a48932894ee5ac9fc54237"
  says: "verifyingSigner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xb867ae9cbddf380d97a48932894ee5ac9fc54237"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: no-signer-setter
  selector: '0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - notes
- id: signer-not-in-storage
  call: '0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41'
  fn: verifyingSigner()(address)
  override:
    '0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41':
      state:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0xb867ae9cbddf380d97a48932894ee5ac9fc54237'
  says: 'with all storage cleared the getter still gives the signer: it is in the code'
  for:
  - notes
- id: owner-cannot-set
  call: '0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41'
  data: '0xf5cba98c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x25fa2a4a722d1a8cb941eefda5a0fdab9a011f20'
  reverts: true
  says: 'even the owner cannot call a signer setter: the call reverts'
  for:
  - notes
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VerifyingPaymaster.sol 25, 32, 83: immutable verifyingSigner set in constructor, checked with ECDSA.recover; no setter; signer has no code; not the sender: no-vouch"
  claims: "eaafe73ae7f9e45ca5cabd8338086b6a7c62c80a0614c35baea7393c32681c11"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed no-vouch holds: verifyingSigner is immutable (line 25), no setVerifyingSigner selector, a setter call reverts even from the owner, getter survives cleared storage (new checks ok)"
  claims: "bd8a19a7db1c3868a20c1c028a74982d6b83b527e08e514846efdb7cb895fa88"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the immutable signer key it fixes at deployment. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [VerifyingPaymaster.sol](https://etherscan.io/address/0x7b40d0ac94ae485d0b0b7f107560fd49c215dc41#code) fixes verifyingSigner and refuses a signature that does not recover it (lines 25, 83).
- verifyingSigner() returns [0xb867…4237](https://etherscan.io/address/0xb867ae9cbddf380d97a48932894ee5ac9fc54237) at the block, an account with no code.
- [The signer account](https://etherscan.io/address/0xb867ae9cbddf380d97a48932894ee5ac9fc54237) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

SponsorPaymaster inherits the standard VerifyingPaymaster. VerifyingPaymaster.sol line 25 declares address public immutable verifyingSigner, set in the constructor (line 32); line 83 refuses the operation when verifyingSigner != ECDSA.recover(hash, signature). SponsorPaymaster.sol sets the signer in its constructor; its owner only withdraws the deposit and stake, and renounceOwnership reverts. Under EIP-8151 the recovery returns no address once the signer's account has real code, so every sponsorship is refused. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777): the immutable verifyingSigner (VerifyingPaymaster.sol lines 25, 32, 83) has no setter; the owner's functions are the standard stake, deposit and ownership ones.
- 2026-12-27: stays unfixed no-vouch under the census session's ruling on #5704: the signer is an immutable and no setter or upgrade exists, so no direct call replaces it.
