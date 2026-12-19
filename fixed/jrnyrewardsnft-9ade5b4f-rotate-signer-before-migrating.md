---
id: jrnyrewardsnft-9ade5b4f-rotate-signer-before-migrating
format: 2
title: 'JRNYRewardsNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No signer is set. If the admin sets one, a signer with real code breaks signed mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  name: JRNYRewardsNFT
  code: verified
  code_url: https://etherscan.io/address/0x9ade5b4f0e8370db23e1934eba3c0b93804dc174#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b49a0289242e82d831970253f0d25776408e427'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Replace the signer with changeApprovedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  file: JRNYRewardsNFT.sol
  line: 1660
  has: return signer == _payload.recover(_signature);
  says: matchSignerAdmin recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  file: JRNYRewardsNFT.sol
  line: 1671
  has: function changeApprovedSigner
  says: changeApprovedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-refused
  source: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  file: JRNYRewardsNFT.sol
  lines:
  - 219
  - 220
  has: 'if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: The ECDSA library refuses a signature that recovers no address, so a signer of zero matches nothing
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: admin-slot
  storage: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  slot: 3
  is: '0x0000000000000000000000000b49a0289242e82d831970253f0d25776408e427'
  says: Slot 3 holds admin, so the contract's own variables start at slot 3 and signer is slot 9
  for:
  - notes
- id: signer-zero
  storage: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  slot: 9
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: signer (slot 9) is zero at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: signer-setter
  source: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  file: JRNYRewardsNFT.sol
  lines:
  - 1671
  - 1672
  has: 'function changeApprovedSigner(address newSigner) external onlyAdmin { signer = newSigner;'
  says: The admin can set the signer
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin
  call: '0x9ade5b4f0e8370db23e1934eba3c0b93804dc174'
  fn: admin()(address)
  is: '0x0b49a0289242e82d831970253f0d25776408e427'
  says: The admin can set the signer
  for:
  - what
  - evidence-3
  - notes
- id: admin-code
  code: '0x0b49a0289242e82d831970253f0d25776408e427'
  is: empty
  says: The admin has no code
  for:
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0x0b49a0289242e82d831970253f0d25776408e427'
  min: 1
  says: The admin's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer slot 9 is zero and ECDSA refuses a zero recovery (lines 219-220); the admin can changeApprovedSigner (1671); no 1271"
  claims: "ab04a5abfba7069a45c5097058921c2f827f97643103ca4728f5bf696b1f712f"
related: []
---

## What happens

JRNYRewardsNFT's authorizedMint is dormant: its stored signer is zero, and the ECDSA library refuses a signature that recovers no address. The admin can set a signer; then mints need its ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [authorizedMint](https://etherscan.io/address/0x9ade5b4f0e8370db23e1934eba3c0b93804dc174#code) checks an ECDSA signature in matchSignerAdmin against the stored signer; the library refuses a recovery of zero.
- [changeApprovedSigner](https://etherscan.io/address/0x9ade5b4f0e8370db23e1934eba3c0b93804dc174#code) sets the signer; only the admin can call it.
- The signer (slot 9) is zero at the block; the admin is [0x0b49…e427](https://etherscan.io/address/0x0b49a0289242e82d831970253f0d25776408e427), an account without code.

## Reviewer notes

### Mechanism

matchSignerAdmin (JRNYRewardsNFT.sol, line 1659) recovers a signer on line 1660 and tests it on line 1660 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeApprovedSigner (JRNYRewardsNFT.sol, line 1671) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: signer (slot 9) is zero, and the ECDSA library (line 219) refuses a signature that recovers no address, so authorizedMint (line 1607) always reverts. The admin, an account without code that has sent transactions, can set a signer with changeApprovedSigner (line 1671); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no signer is set and that the admin can set one with changeApprovedSigner; migration notice and rating stand.
