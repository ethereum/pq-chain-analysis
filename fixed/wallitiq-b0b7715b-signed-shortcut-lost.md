---
id: wallitiq-b0b7715b-signed-shortcut-lost
format: 2
title: WALLITIQ holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder that moves to real code; a direct approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  name: WALLITIQ
  code: verified
  code_url: https://etherscan.io/address/0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b#code
  copies: 2
  family: e9ccd19327501ed35d6cb012d7d1c0b5
  upgradeable: 'no'
  admin: '0x59f27fc5af2b83e8d7e4477fd83b7e15a6b7b3e3'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call once the holder's account has real code; its permit signatures
  stop working.
evidence_level: source
checks:
- id: recover
  source: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  file: WALLITIQ.sol
  line: 2407
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  file: WALLITIQ.sol
  lines:
  - 2408
  - 2410
  has: if (signer != owner) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  file: WALLITIQ.sol
  lines:
  - 438
  - 441
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  fn: owner()(address)
  is: '0x59f27fc5af2b83e8d7e4477fd83b7e15a6b7b3e3'
  says: the token's owner at the block
  for:
  - what
  - whose
- id: supply
  call: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 units
  for:
  - what
  - whose
- id: owner-balance
  call: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59f27fc5af2b83e8d7e4477fd83b7e15a6b7b3e3'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: not-paused
  call: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: no-pause
  selector: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: only-update
  source: '0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b'
  file: WALLITIQ.sol
  line: 2467
  has: override(ERC20, ERC20Pausable)
  says: WALLITIQ overrides only _update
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
- who: r-b0b7715b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WALLITIQ (verified): permit accepts only an ECDSA signature, no ERC-1271; approve is not overridden
    and works directly. Open for good (pause commented out, pause covers only transfers). The owner (no code) holds
    the whole supply: operator. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WALLITIQ (verified): permit accepts only an ECDSA signature, no ERC-1271; approve is not overridden and works directly. Open for good (pause commented out, pause covers only transfers). The owner (..."
  claims: "5154fde60002f5e36f6ede5ec136e01ed030d3e6a3ad724339c31154263d65e9"
related: []
---

## What happens

WALLITIQ is a token whose holders approve a spender by an ECDSA-signed permit or by a direct approve call. At this block its owner holds the whole supply. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xb0b7715b31f464423e8de7655e26f2aa3ee17e2b#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller as owner.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 2390-2413) checks the deadline, consumes the owner's nonce, builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 2407) and reverts unless it equals the owner argument (line 2408), then calls _approve. There is no ERC-1271 branch. approve (ERC20, lines 438-442) approves for msg.sender with no signature. WALLITIQ (lines 2442-2470) overrides only _update, so the permit and approve that run are these. The guards on the signed path are the deadline and the per-owner nonce; neither has a setter. ERC20Pausable gates only _update, which permit does not call, and the contract has no pause function (the pause, unpause and mint functions are commented out); paused() is false at the block. The owner can only transfer or renounce ownership; nothing it can do changes permit. At the block the owner EOA (nonce 2, no code) holds the whole supply of 1e27 units, so it is the only holder whose signatures permit accepts today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 2398-2413).
- Ruled out: a pause closing the path: paused() is false and no pause function exists; permit does not pass through _update anyway.
- Ruled out: an override of permit or approve in WALLITIQ: it overrides only _update (line 2467).
- Ruled out: not in use as an implementation: the address is a standalone token, not a proxy target; its supply is minted to and held by its owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
