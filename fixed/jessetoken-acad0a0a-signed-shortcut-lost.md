---
id: jessetoken-acad0a0a-signed-shortcut-lost
format: 2
title: Jesse Token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed permit; a direct approve sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  name: JesseToken
  code: verified
  code_url: https://etherscan.io/address/0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly instead of permit once a holder's account takes real code; an EIP-7702 delegation keeps
  permit.
evidence_level: source
checks:
- id: recover
  source: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  file: JesseToken.sol
  line: 4109
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  file: JesseToken.sol
  line: 4110
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  file: JesseToken.sol
  line: 861
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  file: JesseToken.sol
  lines:
  - 432
  - 436
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-proxy
  storage: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: owner-zero
  call: '0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the Ownable owner is the zero address at the block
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
- who: r-acad0a0a, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: JesseToken: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ECDSA recovers the owner; approve sets the same allowance without a signature: PQ-19, INFORMATIONAL."
  claims: "c665fd8047d7aa37a7416cde2d32f91a609a17b591cd0a5bb2ba804725a18a41"
related: []
---

## What happens

Jesse Token lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. Once a holder's account takes real code, its permit signatures stop counting; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc#code) recovers the signer with ECDSA and reverts unless it is the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xacad0a0ad60e2a8b0a218d5ede32d890aa5d48cc#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 4092-4115) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 4109, which calls ecrecover at line 861) and reverts with ERC2612InvalidSigner unless it equals the owner named in the call (line 4110), then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert. approve (lines 432-436) sets the same allowance for the caller directly, so nothing is locked. The token is not a proxy and its Ownable owner is the zero address at the block (renounced), so the code cannot change; that touches only recoverERC20 and recoverETH, not the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature or 1271 reference; permit uses ECDSA only (line 4109).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a plain Solidity call with all gas (line 861).
- Ruled out: a rechecked signature held by another party: a permit is used once (nonce) and the holder can always set the allowance itself with approve.
- Ruled out: an upgrade path: the EIP-1967 slot is empty, upgradeTo is absent and owner() is the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
