---
id: dogecoin-42069313-rotate-signer-before-migrating
format: 2
title: DOGE bridge minters must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A minter moving to real code stops its mints; the owner can add a new minter first. Tight-gas mints
  are separate.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4206931337dc273a630d328da6441786bfad668f'
  name: Dogecoin
  code: verified
  code_url: https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35ae5a983217f52652d038611c28ea7303fc8143'
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d: 16535
impact: liveness
action: Add a new minter with setMinter and remove the old one before moving a minter's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 27
  has: address signer = ecrecover(hash, _v, _r, _s);
  says: joinParty recovers the signer of the instruction with ecrecover
  for:
  - evidence-1
  - what
- id: minter
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 28
  has: require(minters[signer], "Not signed by a minter");
  says: the recovered address must be a stored minter
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 30
  has: mintCore(_to, _amount);
  says: a valid instruction mints tokens to the recipient it names
  for:
  - what
  - whose
- id: multi
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  line: 49
  has: if (!minters[signer]) { continue; }
  says: multiJoinParty skips instructions not signed by a minter
  for:
  - what
- id: setminter
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: Dogecoin.sol
  lines:
  - 17
  - 21
  has: function setMinter(address _minter, bool _canMint) public ownerOnly()
  says: the owner sets or clears any minter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owneronly
  source: '0x4206931337dc273a630d328da6441786bfad668f'
  file: SafelyOwned.sol
  line: 16
  has: require (msg.sender == owner, "Owner only");
  says: ownerOnly compares the caller with the stored owner, with no signature
  for:
  - action
  - evidence-2
- id: owner
  call: '0x4206931337dc273a630d328da6441786bfad668f'
  fn: owner()(address)
  is: '0x35ae5a983217f52652d038611c28ea7303fc8143'
  says: the owner that can call setMinter
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x35ae5a983217f52652d038611c28ea7303fc8143'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: minter-now
  call: '0x4206931337dc273a630d328da6441786bfad668f'
  fn: minters(address)(bool)
  args:
  - '0x420693133795e8a8022691a047585afbeff4127d'
  is: 'true'
  says: the address recovered in recent mints is a minter
  for:
  - notes
- id: signer-code
  code: '0x420693133795e8a8022691a047585afbeff4127d'
  is: empty
  says: that minter has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42069313, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks unless a minter moves to real code'' is false; real mint transactions
    replayed under EIP-8151 alone run out of gas on their senders'' tight limits, so the card should not say nothing
    breaks.; breaks-by-itself: a rated PQ-18 finding (LOW: the relayer/sender raises its gas limit) is missing for
    this address; the PQ-17 notice can stay but must not deny the activation-day failure. (the card was edited after
    this answer)'
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dogecoin bridged token (verified): joinParty and multiJoinParty mint only on an ECDSA signature
    of a stored minter; the owner (an account without code) replaces minters with setMinter. Re-rated from LOW to
    INFORMATIONAL PQ-17. The refuter objected that the justification (''nothing breaks unless a minter moves to
    real code'') denies the mints that run out of gas under EIP-8151 alone; those are this address''s sender-gas-limits
    card, so the reader rewrote the justification to name them as a separate issue and added the point to ruled_out.
    This token''s permit has its own filed card.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: joinParty/multiJoinParty mint only on ecrecover of a stored minter (Dogecoin.sol:27-28,49) with no ERC-1271 path; setMinter is ownerOnly and owner 0x35ae...8143 has no code"
  claims: "69957f4ccd4c8b777ea5a5de8e9fcc4ece73dbc1b539cffc5e191ea8273bac4a"
related: []
---

## What happens

This DOGE token mints bridged coins only when a minter signs the instruction with ECDSA; the owner adds and removes minters. A minter whose account takes real code can no longer mint; an EIP-7702 delegation keeps working.

## Evidence

- [joinParty](https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code) recovers the signer with ecrecover and reverts unless it is a stored minter.
- [setMinter](https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code) lets the owner, an account without code, add or remove minters.

## Reviewer notes

### Mechanism

joinParty (Dogecoin.sol, lines 23-34) hashes the instruction (to, amount, instructionId) with EIP-712, recovers the signer with ecrecover and requires minters[signer]; it then mints and marks the instruction fulfilled. multiJoinParty (lines 36-58) does the same per instruction and skips those not signed by a minter. setMinter (lines 17-21, ownerOnly, which compares msg.sender with owner) writes the minters mapping. At block 26,438,999 the owner is 0x35ae...8143, an account without code (nonce 1), and 0x4206...127d, the only address recovered in the study's two-week window, is a minter and has no code. No path mints without a minter signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for minters with code: joinParty and multiJoinParty have none (lines 23-58).
- Ruled out: an owner mint without a signature: mintCore is reached only from joinParty and multiJoinParty.
- Ruled out: an owner unable to act: owner() is an account without code at the block, so setMinter can still be called.
- Ruled out: both replays (0x3747...a4 and 0x5053...cd) fail under EIP-8151 alone with out of gas at the sender's gas limit; that is the separate sender-gas-limits row on this address, not this notice.
- Ruled out: permit (ERC20.sol, lines 133-143) is a holder's signed shortcut beside approve; a separate issue, not folded in here.
- Ruled out: other minters: not enumerated (needs Minter event logs); the card speaks of minters in general, not of a count.
- Ruled out: mints that fail under EIP-8151 with nobody migrating: two real mints run out of gas at their senders' limits in the study's replays; that is a separate issue of this address (sender gas limits), not this notice, so the justification no longer says that nothing breaks without a migration (raised by the refuter).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
