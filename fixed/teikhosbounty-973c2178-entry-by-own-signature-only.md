---
id: teikhosbounty-973c2178-entry-by-own-signature-only
format: 2
title: Bounty entrants whose accounts take real code cannot be named winner
status: candidate
severity: INFORMATIONAL
justification: Only an entrant that moves its own account to real code loses its claim; an EIP-7702 delegation keeps
  working.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x973c2178b09225d1de3ab037d40b3f24af696255'
  name: TeikhosBounty
  code: verified
  code_url: https://etherscan.io/address/0x973c2178b09225d1de3ab037d40b3f24af696255#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 902
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Enter and reveal from an account without real code; an entrant should not move its account to real code
  before revealing.
evidence_level: source
checks:
- id: commit
  source: '0x973c2178b09225d1de3ab037d40b3f24af696255'
  file: TeikhosBounty.sol
  lines:
  - 48
  - 52
  has: commitment[msg.sender].signature = _signature;
  says: an entrant commits its own signature while the bounty is unsolved
  for:
  - action
  - what
- id: reveal
  source: '0x973c2178b09225d1de3ab037d40b3f24af696255'
  file: TeikhosBounty.sol
  lines:
  - 70
  - 73
  has: if(ecrecover(isSolved.msgHash, v, r, s) == msg.sender) {
  says: the caller is named winner only if its committed signature recovers to it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reward
  source: '0x973c2178b09225d1de3ab037d40b3f24af696255'
  file: TeikhosBounty.sol
  lines:
  - 79
  - 81
  has: if(winner.winner != 0) selfdestruct(winner.winner);
  says: the balance goes to the winner
  for:
  - what
- id: unsolved
  storage: '0x973c2178b09225d1de3ab037d40b3f24af696255'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'isSolved.timestamp is zero: the bounty is unsolved'
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x973c2178b09225d1de3ab037d40b3f24af696255'
  is: 500002026000000000
  says: the bounty holds about 0.5 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-973c2178, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TeikhosBounty (verified): reveal names the caller winner only if its committed ECDSA signature
    recovers to the caller, so an entrant with real code can never be named winner; the bounty is unsolved and holds
    about 0.5 ETH. Not PQ-36: authenticate pays for finding a public key that fits a puzzle, not for knowing the
    private key of a key stored on chain. Re-rated from LOW to INFORMATIONAL PQ-21. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and storage checks that passed on the node (commit, reveal recovering to msg.sender, reward, unsolved, about 0.5 ETH), and the key holder loses its win only by moving its own account to real code, so it is a migration notice, INFORMATIONAL."
  claims: "2b89e0ad86319f647769351a76cbe80ec9bd1a3ba977e28b3e2272eb5ab86aab"
related: []
---

## What happens

This bounty pays the first entrant that committed a signature over the solved message from its own key. At reveal the signature must recover to the caller; an entrant whose account has real code recovers nothing and is never named winner. The bounty is still unsolved and holds about 0.5 ETH.

## Evidence

- [reveal](https://etherscan.io/address/0x973c2178b09225d1de3ab037d40b3f24af696255#code) names the caller winner only if its committed signature recovers to the caller.

## Reviewer notes

### Mechanism

commit (lines 48-52) stores the caller's signature while the bounty is unsolved. authenticate (lines 84-117) marks it solved when a public key is supplied whose hash decrypts the stored proof. reveal (lines 54-77), in the 7 days after, recovers the committed signature over the solved message hash and names the caller winner only if it recovers to msg.sender (line 70); otherwise the commitment is deleted. reward (lines 79-82) self-destructs the balance to the winner, else to a fixed address. No function names a winner without the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: reveal has none (lines 54-77).
- Ruled out: a fixed gas amount: ecrecover is called as a plain Solidity builtin (line 70).

### Questions

- authenticate compares a recovery with the address of the puzzle's public key (line 109-112); if that key's holder gave its account real code the bounty could never be solved. Who holds that key is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
