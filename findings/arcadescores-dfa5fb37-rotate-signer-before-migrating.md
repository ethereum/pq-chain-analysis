---
id: arcadescores-dfa5fb37-rotate-signer-before-migrating
format: 2
title: 'ArcadeScores: replace a verifier key before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a verifier's account takes real code, and the owner can store a replacement
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  name: ArcadeScores
  code: verified
  code_url: https://etherscan.io/address/0xdfa5fb3727e417015d6fefacee0144c85626c667#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6cb431889cbd828256c216b25d49b632f62848f8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Add a replacement verifier with setVerifier before a verifier's account takes real code.
evidence_level: source
checks:
- id: record
  source: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  file: src/ArcadeScores.sol
  line: 191
  has: isVerifier[ECDSA.recoverCalldata(digest(a), signature)]
  says: recording a score recovers the attestation signature and requires the recovered address to be a stored verifier
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: player
  source: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  file: src/ArcadeScores.sol
  line: 189
  has: if (nft.ownerOf(a.tokenId) != a.player) revert NotOwner();
  says: a score is recorded for the player that owns the token, so the signed path serves the players
  for:
  - whose
- id: recoverlib
  source: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  file: ../operations/lib/solady/src/utils/ECDSA.sol
  lines:
  - 104
  - 110
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the recovery hands the precompile all remaining gas and reverts InvalidSignature when it returns nothing
  for:
  - what
- id: setverifier
  source: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  file: src/ArcadeScores.sol
  lines:
  - 404
  - 407
  has: function setVerifier(address verifier, bool allowed) external onlyOwner
  says: the owner can add or remove a stored verifier
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  fn: owner()(address)
  is: '0x6cb431889cbd828256c216b25d49b632f62848f8'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-3
- id: ownerkey
  code: '0x6cb431889cbd828256c216b25d49b632f62848f8'
  is: empty
  says: the owner is a key account, not a contract
  for:
  - action
  - evidence-3
- id: ownernonce
  nonce: '0x6cb431889cbd828256c216b25d49b632f62848f8'
  is: 1187
  says: the owner's key had sent 1,187 transactions by the block, so it can act
  for:
  - action
  - evidence-3
- id: verifier
  call: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  fn: isVerifier(address)(bool)
  args:
  - '0x1fc16c0d47c627c421e095d3db76d7ff473abf88'
  is: true
  says: the address the latest submissions recovered is a stored verifier
  for:
  - evidence-2
  - what
- id: verifiernocode
  code: '0x1fc16c0d47c627c421e095d3db76d7ff473abf88'
  is: empty
  says: that verifier's account has no code, so its signatures still recover today
  for:
  - evidence-2
  - what
- id: verifiernonce
  nonce: '0x1fc16c0d47c627c421e095d3db76d7ff473abf88'
  is: 0
  says: the verifier's key had sent no transactions by the block; it signs off chain
  for:
  - notes
- id: txuse
  tx: '0x5167264ee7dea7730fd72a54e9a7656641fab564a516e0a8735d8c80b343e5d4'
  to: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  ok: true
  says: a real score submission through the signed path succeeded
  for:
  - evidence-2
- id: replay
  replay: '0x5167264ee7dea7730fd72a54e9a7656641fab564a516e0a8735d8c80b343e5d4'
  run: eip8151
  ok: true
  says: the same submission still succeeds under the change while the verifier's account has no code
  for:
  - justification
- id: verifierset
  logs: '0xdfa5fb3727e417015d6fefacee0144c85626c667'
  topic: '0x7a6dd775b9b6aa6ebde6f0c51172ef328eb9658e095364751705f28234e7257c'
  from: 26300000
  to: 26438999
  count: 1
  has: 0000000000000000000000001fc16c0d47c627c421e095d3db76d7ff473abf88
  says: the contract's only VerifierSet event set 0x1fc16c0d as a verifier
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dfa5fb37, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-80, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArcadeScores, a game leaderboard (verified source): recording a score needs an attestation signature
    that solady''s recoverCalldata must recover to a stored verifier, with no ERC-1271 path; the owner (a live key,
    nonce 1,187) stores verifiers with setVerifier. PQ-17 migration notice, INFORMATIONAL (the row was LOW): nothing
    breaks until a verifier''s account takes real code; the owner stores a replacement first; a delegation still
    verifies. The verifier the recent submissions recovered (0x1fc16c0d, no code, never broadcast) is the contract''s
    only one ever stored - a VerifierSet event log over the contract''s whole life (it had no code at block 26,300,000)
    shows one event setting it - and the author''s open question about the rest of the mapping is answered by that
    check, folded into the card at settle. The real submission and its published replay both succeed under the change
    today, so no rated issue sits beside the notice; the leaderboard holds 0 ETH. Refuter agreed with no objections
    (15 checks) and closed the author''s question with the log read; reader folded it in and re-submitted.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: record() recovers the attestation with solady's recoverCalldata (all remaining gas to the precompile, reverting InvalidSignature when nothing returns - so no fixed-gas issue) and requires the recovered address in the isVerifier mapping (line 191 re-read); the owner (codeless, 1,187 transactions) stores verifiers with setVerifier (lines 404-407); the only verifier ever stored is 0x1fc16c0d - a VerifierSet log scan over the contract's whole life (it had no code at block 26,300,000) returned exactly one event, setting that address, and the latest traced submissions recovered it; its account has no code and never broadcast, so the path works today and the real submission plus its dossier replay succeed under the change. PQ-17 and INFORMATIONAL fit: a stored key the owner replaces, nothing breaks until that account takes real code, a delegation still verifies. The author's open question about the rest of the mapping was answered by the refuter's log read and folded in as the verifierset check at settle, so no question remains. whose left empty is honest. No other card covers this address."
  claims: "2310467bf7f328e8d15464ecab07d4519e53e6a0391d19e9dbf0352ce6335d40"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recover line, the isVerifier gate, the plain-key verifier and the owner-only setter all re-read as the card states at the block; the skipped replay run is not a claim the notice rests on"
  claims: "2310467bf7f328e8d15464ecab07d4519e53e6a0391d19e9dbf0352ce6335d40"
related: []
---

## What happens

Recording a score on this leaderboard needs a signature from a verifier the owner has stored. If a verifier's account takes real code, scores it attests are refused until the owner stores another verifier. An EIP-7702 delegation keeps working; the contract's only stored verifier has no code today.

## Evidence

- The [verified source](https://etherscan.io/address/0xdfa5fb3727e417015d6fefacee0144c85626c667#code) accepts a score only when the attestation's recovered signer is a stored verifier.
- A recent [score submission](https://etherscan.io/tx/0x5167264ee7dea7730fd72a54e9a7656641fab564a516e0a8735d8c80b343e5d4) succeeded through this path; the verifier it recovered has no code.
- [setVerifier](https://etherscan.io/address/0xdfa5fb3727e417015d6fefacee0144c85626c667#code) lets the owner store another verifier; the owner is a live key account.

## Reviewer notes

### Mechanism

record() checks the ticket, the ruleset and that the attested player still owns the token, then gates the score on a signature: line 191 recovers the EIP-712 attestation signature with solady's ECDSA.recoverCalldata and requires the recovered address in the isVerifier mapping, else BadSignature(). recoverCalldata gives the precompile all remaining gas and reverts InvalidSignature() when the precompile returns nothing. Under EIP-8151 the precompile returns nothing when the recovered account holds real code (an EIP-7702 delegation still recovers), so a verifier whose account takes real code blocks every submission attested with its signatures until the owner adds a replacement with setVerifier (onlyOwner). At block 26,438,999 the owner is 0x6cb431889cbd828256c216b25d49b632f62848f8, an account with no code that had sent 1,187 transactions; isVerifier(0x1fc16c0d47c627c421e095d3db76d7ff473abf88) is true, the address recovered in the two latest traced submissions (blocks 26,377,480 and 26,377,483), and that account has no code. The replayed submission succeeded today and under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback for a signer with code: the recovery path is the precompile alone; when it returns nothing the library reverts InvalidSignature (solady ECDSA.sol lines 107-110).
- Ruled out: No fixed gas at the precompile: recoverCalldata passes gas(), so the change's higher recovery price alone cannot fail the call.
- Ruled out: Nothing fails with nobody migrating: the replayed submission succeeds under EIP-8151 at the block's state, because the verifier's account has no code; no sender-gas-limit failure either.
- Ruled out: The recovered address is a stored verifier, not the caller or the player named in the call; the player does not sign, so the user's own-signature patterns do not fit.
- Ruled out: The address is in use: the study's 90-day read counts 14 calls, the latest in block 26,377,483, and the replayed submission succeeded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
