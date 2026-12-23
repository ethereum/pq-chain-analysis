---
id: rigoblockgovernance-5f860773-signed-shortcut-lost
format: 2
title: Rigoblock governance voters must vote directly before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain signed vote stops; the same voter can still call castVote directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f8607739c2d2d0b57a4292868c368ab1809767a'
  name: RigoblockGovernance
  code: verified
  code_url: https://etherscan.io/address/0xe5d8204f8335e9786ea7ce382771b865fe73a304#code
  proxy_of: '0xe5d8204f8335e9786ea7ce382771b865fe73a304'
  copies: 2
  family: 7fb0cc5ea439fab04137e9e990a64f4a
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Vote with castVote from the holder's own account, not by signature, once that account moves to real code.
evidence_level: source
checks:
- id: sig
  source: '0xe5d8204f8335e9786ea7ce382771b865fe73a304'
  file: contracts/governance/mixins/MixinVoting.sol
  line: 86
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed vote recovers the voter with ecrecover
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0xe5d8204f8335e9786ea7ce382771b865fe73a304'
  file: contracts/governance/mixins/MixinVoting.sol
  lines:
  - 63
  - 65
  has: _castVote(msg.sender, proposalId, voteType);
  says: castVote votes as the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f860773, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rigoblock governance voters must vote directly before moving to real code. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed
    as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySignature recovers the voter with ecrecover (MixinVoting.sol:86), no ERC-1271; castVote(63-65) votes as msg.sender; fits PQ-19, no pause/closing guard, nothing held."
  claims: "204a42a975416d6a007f463e2973a3d1441f54186e8bd8ce1e702efaa423bc0a"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySignature recovers with ecrecover (MixinVoting.sol:86), castVote uses msg.sender (63-65); proposalCount 25 at the block"
  claims: "204a42a975416d6a007f463e2973a3d1441f54186e8bd8ce1e702efaa423bc0a"
related: []
---

## What happens

Rigoblock's governance lets a stake holder vote by handing over an ECDSA signature, which it recovers. A holder whose account takes real code stops counting on that path; castVote from the account still works, and an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySignature](https://etherscan.io/address/0xe5d8204f8335e9786ea7ce382771b865fe73a304#code) recovers the signer with ecrecover and votes for it.
- [castVote](https://etherscan.io/address/0xe5d8204f8335e9786ea7ce382771b865fe73a304#code) votes for msg.sender with no signature.

## Reviewer notes

### Mechanism

castVoteBySignature (MixinVoting.sol 68-92) builds an EIP-712 digest, recovers the signatory with ecrecover (line 86) and calls _castVote for it; there is no ERC-1271 path. castVote (63-65) calls _castVote(msg.sender), so a voter with real code votes by calling. The address is an EIP-1967 proxy of the implementation; proposalCount is 25 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: castVoteBySignature has none (lines 68-92).
- Ruled out: Holds no ETH or priced tokens (value 0); voting moves no funds itself, execute runs proposals the vote approved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
