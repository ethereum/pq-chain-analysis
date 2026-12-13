---
id: seedrhythms-8073ed9e-rotate-signer-before-migrating
format: 2
title: A pass signer, once set, must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Passes are off today; a signer set later that moves to real code stops passes until the owner replaces
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  name: SeedRhythms
  project: holon-research
  code: verified
  code_url: https://etherscan.io/address/0x8073ed9e775bf06d5fbb990160a87700e7e76b7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd45fa073e2ece7a878022a751c9503f514d6138c'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the pass signer with setPassSigner before its account takes real code; no signer is set today.
evidence_level: source
checks:
- id: recover
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 111
  has: (address who, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 112
  has: if (err != ECDSA.RecoverError.NoError || who != signer) revert BadPass();
  says: the recovered address must equal the stored pass signer
  for:
  - evidence-1
  - justification
  - what
- id: 'off'
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 102
  has: if (signer == address(0)) revert PassesOff();
  says: a zero pass signer turns pass mints off
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 179
  has: function setPassSigner(address newSigner) external onlyOwner {
  says: only the owner can call setPassSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 181
  has: passSigner = newSigner;
  says: setPassSigner replaces the stored pass signer
  for:
  - action
  - evidence-2
  - what
- id: unpause
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 202
  has: function unpause() external onlyOwner {
  says: the owner can unpause
  for:
  - evidence-3
  - what
- id: signer
  call: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  fn: passSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pass signer is set at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  fn: owner()(address)
  is: '0xd45fa073e2ece7a878022a751c9503f514d6138c'
  says: the owner that can set the pass signer and unpause
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0xd45fa073e2ece7a878022a751c9503f514d6138c'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xd45fa073e2ece7a878022a751c9503f514d6138c'
  is: 11
  says: the owner has sent 11 transactions, so its key is in use
  for:
  - justification
- id: pausetx
  tx: '0x315ee4b45c9dd5befec65c6dec39fcbb1d0df669a8ca1bfdbdf12fcb2dc3fbbd'
  to: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  ok: true
  says: the owner's pause() call to this contract at block 26,304,581 succeeded
  for:
  - evidence-3
- id: payout
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 148
  has: if (_send(treasury, t)) emit Withdrawn(treasury, t);
  says: what the contract holds is paid out to the project's treasury (and artist)
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  is: '100000000000000000'
  says: the contract holds 0.1 ETH of mint proceeds
  for:
  - whose
- id: team
  source: '0x8073ed9e775bf06d5fbb990160a87700e7e76b7a'
  file: contracts/SeedRhythms.sol
  line: 13
  has: /// seed rhythms v2, holon research.
  says: the verified source names holon research as its maker
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8073ed9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts.project: holon-research comes only from the contract''s own doc comment (line 13), a self-given
    name; leave project empty until the chain or the team confirms it'
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SeedRhythms (verified NFT): mintWithPass accepts an EIP-712 workshop pass only when ECDSA recovers
    the stored passSigner, with no ERC-1271 path; the owner, a live account without code, sets it with setPassSigner.
    Dormant at the block: passSigner is zero and minting is paused, but the owner can set a signer and unpause,
    so the path is not closed. Once set, a signer that takes real code stops passes until replaced: PQ-17, INFORMATIONAL
    (was LOW), liveness; whose operator (mint proceeds go to the treasury). The refuter objected only to the project
    name holon-research. I keep it: it comes from the verified source''s own maker line (line 13, ''seed rhythms
    v2, holon research'', with the holonresear.ch link), which AGENTS.md accepts as the source of a team name, like
    an @author line; the lead confirms team names. No other objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SeedRhythms.sol:102-112 checks the pass against passSigner; setPassSigner (179) and unpause (202) by a live owner keep the unset, paused path dormant, not closed"
  claims: "11534f8921bf2bbc8b5f080975f55531d67d9744772d45f568bd70e61eee393c"
related: []
---

## What happens

SeedRhythms mints an NFT at any price to a holder of a pass signed by its stored pass signer, checked with ECDSA. No signer is set and minting is paused, so passes are off; the owner can set one and unpause. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithPass](https://etherscan.io/address/0x8073ed9e775bf06d5fbb990160a87700e7e76b7a#code) recovers the pass with ECDSA and requires the stored signer; a zero signer turns passes off.
- [setPassSigner](https://etherscan.io/address/0x8073ed9e775bf06d5fbb990160a87700e7e76b7a#code) lets the owner, an account without code, replace the signer; no signer is set.
- The owner [paused minting](https://etherscan.io/tx/0x315ee4b45c9dd5befec65c6dec39fcbb1d0df669a8ca1bfdbdf12fcb2dc3fbbd); it can unpause.

## Reviewer notes

### Mechanism

mintWithPass reads passSigner, reverts with PassesOff when it is zero, then builds an EIP-712 digest over the caller, the rhythm, the session and the deadline, recovers it with ECDSA.tryRecover and reverts with BadPass unless the recovered address equals passSigner. The pass lets the caller mint at any price, zero included, once per session. setPassSigner (onlyOwner) writes passSigner; renounceOwnership always reverts, so an owner always exists. At the block passSigner is zero and the contract is paused: the owner, an account without code that has sent 11 transactions, paused it at block 26,304,581. The path is dormant, not closed: the owner can set a signer and unpause. Once a signer is set, an account with real code at that address no longer recovers, and passes stop until the owner sets another key. The public mint at the floor price (0.1 ether by default) needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintWithPass uses only ECDSA.tryRecover and an equality check (lines 111-112).
- Ruled out: a path closed for good: passSigner is zero and the contract is paused, but the owner is an account without code with nonce 11 and can call setPassSigner and unpause; renouncing ownership always reverts.
- Ruled out: a failure with nobody migrating: the recovery goes through Solidity's ecrecover with all gas, no fixed gas amount, and the dossier lists no replays or recoveries for this address.
- Ruled out: a direct path for the same act: public mint needs at least the floor price, so the free or below-floor pass mint has no equivalent without a signature; the signer grants passes to others and does not act itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
