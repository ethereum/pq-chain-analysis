---
id: transferfeeaudittoken-aa8a61ac-signed-shortcut-lost
format: 2
title: Token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; approve() from the account still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  name: TransferFeeAuditToken
  code: verified
  code_url: https://etherscan.io/address/0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b#code
  copies: 4
  family: 412b1c88e0992392482bb72e97a640da
  upgradeable: 'no'
  admin: '0x59cf9628daaf8f2ad045ecc71028c78ac8f36fb8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving an account to real code, set allowances with approve() from that account, since permit will
  refuse its signatures.
evidence_level: source
checks:
- id: permit-recover
  source: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, reverts unless it equals the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 call
  for:
  - evidence-1
  - what
- id: approve
  source: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve() sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  fn: name()(string)
  is: Tether USD
  says: the token's on-chain name
  for:
  - what
- id: supply
  call: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the total supply is 1,000,000 tokens
  for:
  - what
- id: admin-bal
  call: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59cf9628daaf8f2ad045ecc71028c78ac8f36fb8'
  is: '1000000000000000000000000'
  says: the admin holds the whole supply
  for:
  - what
- id: admin
  call: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  fn: defaultAdmin()(address)
  is: '0x59cf9628daaf8f2ad045ecc71028c78ac8f36fb8'
  says: the default admin is this account
  for:
  - what
- id: not-paused
  call: '0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-aa8a61ac, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c001633404af82ba20236a3937545ab2717f2ba20c55ecee8708155a9b70d413"
related: []
---

## What happens

This token, named Tether USD on chain, lets a holder approve a spender with an ECDSA-signed permit or by calling approve() itself. A holder whose account takes real code loses permit and keeps approve(); an EIP-7702 delegation keeps working. At the block its admin holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xaa8a61acfbc4efdc56b7ca93a9b99403065e954b#code) recovers the signer with ECDSA and requires it to equal the owner; approve() sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 42-65) checks the deadline, hashes the EIP-712 message with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 190) and reverts unless it equals owner, then calls _approve. There is no ERC-1271 branch. approve (ERC20.sol lines 120-124) sets the caller's allowance directly. Guards on the signed path: the deadline and the nonce only; _approve is not gated by the pause flag (ERC20Pausable gates _update only), and paused() is false at the block anyway. The token is not a proxy and has no upgrade function; its default admin and owner is 0x59cf9628daaf8f2ad045ecc71028c78ac8f36fb8, an account with no code, which holds the whole supply of 1,000,000 tokens at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: ERC20Permit.permit has none (lines 42-65).
- Ruled out: a pause closing the signed path: _approve is not behind whenNotPaused, and paused() is false at the block.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to ecrecover (no fixed gas amount), and no signature another party holds is re-checked later.
- Ruled out: the copies the study counted (3 more addresses) are not named in the dossier and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
