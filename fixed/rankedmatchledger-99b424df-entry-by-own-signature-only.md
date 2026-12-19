---
id: rankedmatchledger-99b424df-entry-by-own-signature-only
format: 2
title: Players with real-code accounts can no longer record ranked matches
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a player moves its own account to real code; its results then cannot be recorded.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  name: RankedMatchLedger
  code: verified
  code_url: https://etherscan.io/address/0x99b424df7812a81e269ab6ae684cfdacf433edfc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'This ledger cannot change: deploy one that accepts ERC-1271 before setting up, or tell players an EIP-7702
  delegation still signs.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  line: 122
  has: return ecrecover(digest, v, r, s);
  says: _signer returns the plain ecrecover result, with no code check or ERC-1271 call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig65
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  line: 116
  has: if (sig.length != 65) return address(0);
  says: only 65-byte ECDSA signatures are accepted
  for:
  - notes
- id: sigcmp
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  line: 101
  has: if (_signer(digest, winnerSig) != winner || _signer(digest, loserSig) != loser) return false;
  says: both recovered addresses must equal the two deck owners or nothing is recorded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  lines:
  - 91
  - 92
  has: address winner = registry.deckOwner(r.winnerDeck);
  says: the winner and loser are the owners of the decks named in the result, as the registry reports
  for:
  - evidence-1
  - justification
  - what
- id: bound-guard
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  line: 89
  has: if (!bound || block.timestamp > r.deadline) return false;
  says: record does nothing until the ledger is bound
  for:
  - what
- id: bind-once
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  line: 61
  has: if (bound || registry_.code.length == 0 || cards_.code.length == 0) return false;
  says: bind runs once; the registry and card contract cannot be changed afterwards
  for:
  - notes
- id: pair-limit
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  line: 36
  has: uint8 public constant MAX_PAIR_GAMES_PER_DAY = 3;
  says: a pair of players can have three results a day, a constant
  for:
  - notes
- id: bound
  call: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  fn: bound()(bool)
  is: false
  says: the ledger is not bound at the block
  for:
  - action
  - what
- id: bind-proof
  source: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  file: PERMANENT_CARDS/RankedMatchLedger.sol
  line: 62
  has: if (!PermanentDeployerProof.matches(msg.sender, deployerNonce, address(this))) return false;
  says: bind works only for the account whose CREATE at the given nonce produced this address
  for:
  - what
- id: bind-ok
  call: '0x99b424df7812a81e269ab6ae684cfdacf433edfc'
  fn: bind(uint64,address,address)(bool)
  args:
  - '8'
  - '0xcA11bde05977b3631167028862bE2a173976CA11'
  - '0xcA11bde05977b3631167028862bE2a173976CA11'
  from: '0xf26790341f796a12633c501e11ffad613a6527ce'
  is: true
  says: its creator can still bind it at the block (stand-in addresses with code)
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
- who: r-99b424df-b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    RankedMatchLedger records a result only through record, which needs both deck owners'' ECDSA signatures with
    no ERC-1271 path and no direct call. Dormant: the ledger is not bound at the block, and its creator can still
    bind it. The first refuter asked for a new action; with it the refuter agreed and the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: record (RankedMatchLedger.sol:88-113) needs both deck owners' ECDSA signatures via _signer (115-123, ecrecover only, no ERC-1271); bound false and bind-ok true at the block; no direct record path"
  claims: "af3b737bfe3d1eac615f8350767f8195171ab0fec81595ac5849917240f22043"
related: []
---

## What happens

This ledger records a ranked match only when the owners of both decks sign the result with ECDSA. A player whose account takes real code can no longer sign a result here; an EIP-7702 delegation keeps working. At the block it is not set up, so it records nothing; it can still be set up.

## Evidence

- [record](https://etherscan.io/address/0x99b424df7812a81e269ab6ae684cfdacf433edfc#code) requires both signatures to recover to the two deck owners the registry reports.
- [_signer](https://etherscan.io/address/0x99b424df7812a81e269ab6ae684cfdacf433edfc#code) checks a 65-byte signature with plain ecrecover and has no contract-signature path.

## Reviewer notes

### Mechanism

record (RankedMatchLedger.sol lines 88-113) returns false unless the ledger is bound and the result's deadline has not passed (line 89). It takes both deck owners from the registry (lines 91-92), requires live decks with matching hashes (lines 93-97) and an unused digest (line 100), then requires each signature to recover, through _signer (lines 115-123, plain ecrecover, 65 bytes, low s), to its deck owner (line 101). It then limits a pair to three results a day (lines 125-132), moves both ratings (line 105) and asks the card contract to etch the decks' cards (lines 106, 158-167). bind (lines 60-68) sets the registry and card contract once, only for the account that created this address; nothing changes them afterwards. At the block bound is false, so record returns false at line 89; a call of bind from the account whose CREATE produced this address, at nonce 8, with two addresses that hold code, returns true, so it can still be set up.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way to record a result: the external functions are bind (line 60), rating, domainSeparator, hashResult (views, lines 70-86) and record (line 88); only record moves ratings, wins and losses (lines 105-110).
- Ruled out: an ERC-1271 path for owners with code: _signer (lines 115-123) has none and no library is imported for it (lines 4-5).
- Ruled out: a signature checked after the other player relied on it: a winner holding a signed loss has delivered nothing against it, and what is at stake is a rating and card etches.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
