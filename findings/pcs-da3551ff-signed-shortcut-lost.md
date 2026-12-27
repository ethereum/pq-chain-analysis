---
id: pcs-da3551ff-signed-shortcut-lost
format: 2
title: PCS token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda3551ff4e1191f48b765077fb7677528f535599'
  name: PCS
  code: verified
  code_url: https://etherscan.io/address/0xda3551ff4e1191f48b765077fb7677528f535599#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve by a direct call, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xda3551ff4e1191f48b765077fb7677528f535599'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0xda3551ff4e1191f48b765077fb7677528f535599'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: approve
  source: '0xda3551ff4e1191f48b765077fb7677528f535599'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xda3551ff4e1191f48b765077fb7677528f535599'
  fn: totalSupply()(uint256)
  is: 0
  says: no PCS exists at the block
  for:
  - what
- id: minted
  call: '0xda3551ff4e1191f48b765077fb7677528f535599'
  fn: cumulativeMinted()(uint256)
  is: 0
  says: nothing has ever been minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-da3551ff, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open; none minted yet'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open; none is minted at the block and the minter is a live contract: PQ-19, INFORMATIONAL."
  claims: "4fe8b043515f1e4f6f3c9814760f71e9377fb76b798953941d2c2d8b2326839a"
related: []
---

## What happens

The PCS token's permit sets an allowance only when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open. No PCS has been minted yet.

## Evidence

- [permit](https://etherscan.io/address/0xda3551ff4e1191f48b765077fb7677528f535599#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0xda3551ff4e1191f48b765077fb7677528f535599#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

PCS inherits OpenZeppelin 5.6.1 ERC20Permit. permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover, which calls the ecrecover builtin with all gas (ECDSA.sol line 190), and reverts with ERC2612InvalidSigner unless the signer equals owner; then it sets the allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) sets the caller's allowance directly. Minting is limited to the immutable minter; at the block totalSupply and cumulativeMinted are 0, so no holder exists yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 42-65).
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to ecrecover, no fixed gas amount.
- Ruled out: unused implementation: the code has no proxy slots and no DELEGATECALL; the token is deployed directly with its own minter in an immutable; no copies are listed.
- Ruled out: a signature held by another party and checked later: a permit is used by its submitter at once, and the holder can always change the allowance by approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
