---
id: vacinsurance-332101ab-rotate-signer-before-migrating
format: 2
title: VAC insurance stops working if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; an admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  name: VACInsurance
  code: verified
  code_url: https://etherscan.io/address/0x332101ab1ad2856528f8addd5db7a974b83177ba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  file: VACInsurance.sol
  lines:
  - 2595
  - 2600
  has: .recover(signature)
  says: _validateSignature requires the ECDSA-recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: capital
  source: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  file: VACInsurance.sol
  lines:
  - 2831
  - 2862
  has: Flag.claimCapital,
  says: claimCapital returns the staked VAC only after _validateSignature passes
  for:
  - what
- id: stakein
  source: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  file: VACInsurance.sol
  line: 2770
  has: IERC20(vac).safeTransferFrom(msgSender, address(this), amount);
  says: buyInsurance pulls the user's VAC into the contract as the stake
  for:
  - evidence-2
  - whose
- id: setter
  source: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  file: VACInsurance.sol
  lines:
  - 2640
  - 2645
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: updateSigner lets a DEFAULT_ADMIN_ROLE holder replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  fn: signer()(address)
  is: '0xCEC1a915475C8A621AEdcbcbF88B2E4d45810916'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xcec1a915475c8a621aedcbcbf88b2e4d45810916'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: admin0
  call: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xaB219949c71B82d96366819e9d649Ec8A5E0003E'
  is: true
  says: this EOA holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin0nonce
  nonce: '0xab219949c71b82d96366819e9d649ec8a5e0003e'
  min: 148
  says: the admin EOA has sent transactions, so it is live
  for:
  - justification
- id: vacbal
  call: '0x4dae69d9f8ae321058b19e21a2445cbcd93b2f2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  is: '1103823400000000000000'
  says: the contract holds 1,103.8234 VAC
  for:
  - evidence-2
  - whose
- id: notpaused
  call: '0x332101ab1ad2856528f8addd5db7a974b83177ba'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-332101ab, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VACInsurance, used alone and not paused, needs a signature from one stored signer key to buy
    insurance, claim rewards and take back staked VAC (about 1,104 VAC of one user''s stake). A signer whose account
    takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL, re-rated from LOW: a live
    admin (an EOA, or a 2-of-3 multisig) replaces the key with updateSigner first, and the admin''s withdraw still
    moves the tokens, so nothing is locked. The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover equals stored signer on all three paths, not paused, live admin can replace signer; staked VAC is users' and the admin can still move it. INFORMATIONAL PQ-17 fits."
  claims: "adf6eb79c90a412c7acae2eff9e5172388433b24292a9398497f1a8f195a9515"
related: []
---

## What happens

Buying insurance, claiming rewards and taking back staked VAC each need a signature from one stored signer key, recovered with ECDSA. If that account takes real code, all three stop; an EIP-7702 delegation still recovers. An admin can set a new signer.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x332101ab1ad2856528f8addd5db7a974b83177ba#code) requires the recovered address to equal the stored signer.
- [updateSigner](https://etherscan.io/address/0x332101ab1ad2856528f8addd5db7a974b83177ba#code) lets an admin replace the signer; the contract holds about 1,104 VAC that users staked.

## Reviewer notes

### Mechanism

buyInsurance, claim and claimCapital each call _validateSignature (lines 2588-2602), which hashes the account, amount, index, expiry, flag, per-flag nonce and contract address, and requires the ECDSA-recovered address to equal the stored signer (line 2596). There is no ERC-1271 branch. claimCapital (line 2831) returns a user's staked VAC after the plan ends only with that signature. updateSigner (line 2640) is DEFAULT_ADMIN_ROLE only and calls _updateSigner (line 2696), which requires the new signer to have no code at all (onlyValidEoaAddr, line 2510, Address.isContract checks code length, line 1208), so even an EIP-7702-delegated account cannot be set as the new signer. At the block the signer is 0xcec1a915475c8a621aedcbcbf88b2e4d45810916 with no code and nonce 0, the contract is not paused, and DEFAULT_ADMIN_ROLE has two members: the EOA 0xab219949c71b82d96366819e9d649ec8a5e0003e (nonce 148) and a contract 0x1bda9d0e8dbd9b1eb353c50e1470da355b3fd444. An admin can also move any token out with withdraw (line 2674).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path without the signer: buyInsurance, claim and claimCapital all call _validateSignature; the only other exit for staked VAC is the admin's withdraw (line 2674), not a user path.
- Ruled out: a proxy or copies: the tool reads no proxy slots, no DELEGATECALL, and the dossier lists no copies or dependents.
- Ruled out: a rated issue: recovery uses the Solidity ecrecover built-in with all gas, and no party holds a signature it already acted on that is checked later; vouchers carry an expiry and nonce for the caller's own immediate use.
- Ruled out: an unset key or dead admin: signer is a code-less account (nonce 0, presumed live) and one admin is an EOA with 148 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
