---
id: governor-b789eb50-signed-shortcut-lost
format: 2
title: Headline DAO voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb789eb50c71d0fc49d9f3126a6ba67f0c78810cc'
  name: Governor
  code: verified
  code_url: https://etherscan.io/address/0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d#code
  proxy_of: '0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d'
  copies: 110
  family: 80097be42626f5b2c47b4fb40c7c060b
  upgradeable: 'yes'
  admin: '0x41a27ae22e4fe934524e5643683a261537f52725'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from their own address; their signed votes
  stop counting.
evidence_level: source
checks:
- id: impl
  storage: '0xb789eb50c71d0fc49d9f3126a6ba67f0c78810cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000046ea3fd17deb7b291aea60e67e5cb3a104fea11d'
  says: this proxy runs the verified Governor implementation the source is read from
  for:
  - evidence-1
  - what
- id: sigvote
  source: '0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d'
  file: src/governance/governor/Governor.sol
  line: 256
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: castVoteBySig recovers the signer of the vote with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d'
  file: src/governance/governor/Governor.sol
  line: 259
  has: if (recoveredAddress == address(0) || recoveredAddress != _voter) revert INVALID_SIGNATURE();
  says: the signed vote reverts unless the recovered address is the named voter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d'
  file: src/governance/governor/Governor.sol
  lines:
  - 204
  - 205
  has: return _castVote(_proposalId, msg.sender, _support, "");
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: weight
  source: '0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d'
  file: src/governance/governor/Governor.sol
  lines:
  - 483
  - 484
  has: return settings.token.getPastVotes(_account, _timestamp);
  says: a vote's weight is the voter's recorded holding of the DAO token
  for:
  - whose
- id: no1271
  selector: '0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry, so a voter with code is not asked another way
  for:
  - what
- id: token
  call: '0xb789eb50c71d0fc49d9f3126a6ba67f0c78810cc'
  fn: token()(address)
  is: '0x3e4a08b6dA666D7C239221E4429340975eC09C48'
  says: the governor is initialized and counts votes from this DAO token
  for:
  - what
  - whose
- id: tokenname
  call: '0x3e4a08b6da666d7c239221e4429340975ec09c48'
  fn: name()(string)
  is: Headline
  says: the DAO token is named Headline
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b789eb50, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Headline DAO governor castVoteBySig lost to a migrated voter, castVote
    remains; delegateBySig is in token 0x3e4a08b6 (own row); refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig requires ecrecover == voter (Governor.sol 256-259); castVote counts the caller's vote; checks pass"
  claims: "c960e6e5d4de63c0609319ba467abb6b38bdfb5ef51b5f5e44e9dc04e495f5de"
related: []
---

## What happens

The governor of the Headline DAO counts a vote the voter sends from their own account, or one signed with ECDSA that anyone delivers. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d#code) recovers the voter with ECDSA and rejects any other address; castVote counts the caller's own vote.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 228-262) is external: it checks the deadline, builds the EIP-712 digest of (voter, proposalId, support, nonce, deadline), calls ecrecover (line 256) and reverts with INVALID_SIGNATURE unless the recovered address is non-zero and equals the named voter (line 259), then counts the vote through _castVote. Under EIP-8151 ecrecover returns no address for an account with real code, so the call reverts and the vote is not counted; a delegated account still recovers. castVote (lines 204-206) and castVoteWithReason count msg.sender's own vote through the same _castVote, so the act stays open without a signature. _castVote takes the voter's weight from the DAO token's getPastVotes (lines 483-485). This address is an EIP-1967 proxy to the verified implementation 0x46ea3fd17deb7b291aea60e67e5cb3a104fea11d; at block 26,438,999 it is initialized: its token is 0x3e4a08b6dA666D7C239221E4429340975eC09C48 (named Headline, 359 tokens), and its owner and treasury are 0x41A27AE22e4fE934524e5643683A261537f52725.

### Checks

- Header facts: this address alone, at block 26,438,999; 110 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: the implementation's code has no isValidSignature(bytes32,bytes) selector, and castVoteBySig compares only the recovered address (line 259).
- Ruled out: an unused copy: the proxy is initialized at the block (token, treasury and owner set; contractVersion 1.2.0), so the signed path is live here.
- Ruled out: the token's delegateBySig named in the old row: it runs in the token contract 0x3e4a08b6dA666D7C239221E4429340975eC09C48, not at this address; it belongs to that address's own row.
- Ruled out: a fixed gas amount or a replay that fails with nobody migrating: ecrecover is called with all gas by Solidity, and the dossier lists no replay and no recoveries for this address.
- Ruled out: a signature re-checked later: the signed vote is counted in the call that recovers it, so this stays a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
