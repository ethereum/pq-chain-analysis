---
id: runcommitment-9f203f9a-fixed-signer
format: 2
title: Running stakes cannot be claimed if the attestor's account takes real code
status: candidate
severity: CRITICAL
justification: Breaks only if the fixed attestor key moves to real code; athletes cannot make it vouch, and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  name: RunCommitment
  code: verified
  code_url: https://etherscan.io/address/0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 10
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Deploy a new contract with a new attestor before moving the attestor key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  file: src/RunCommitment.sol
  line: 186
  has: if (recover(digest, signature) != attestor) revert InvalidSignature();
  says: claim requires the recovered signer to be the attestor
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  file: src/RunCommitment.sol
  lines:
  - 219
  - 230
  has: return ecrecover(digest, v, r, s);
  says: recover uses ecrecover only, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: immut
  source: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  file: src/RunCommitment.sol
  line: 50
  has: address public immutable attestor;
  says: the attestor is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  file: src/RunCommitment.sol
  lines:
  - 96
  - 98
  has: attestor = _attestor;
  says: the attestor is set once, in the constructor
  for:
  - action
  - justification
  - what
- id: sender
  source: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  file: src/RunCommitment.sol
  line: 167
  has: if (msg.sender != c.athlete) revert NotAthlete();
  says: only the athlete can send the claim
  for:
  - justification
  - what
- id: pay
  source: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  file: src/RunCommitment.sol
  line: 193
  has: '(bool ok,) = c.athlete.call{value: c.amount}("");'
  says: a successful claim pays the stake to the athlete
  for:
  - evidence-1
  - what
- id: forfeit
  source: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  file: src/RunCommitment.sol
  lines:
  - 201
  - 213
  has: '(bool ok,) = c.forfeitTo.call{value: c.amount}("");'
  says: after the deadline an unclaimed stake goes to its forfeit address
  for:
  - evidence-2
  - what
- id: attestor
  call: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  fn: attestor()(address)
  is: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  says: the attestor key the contract trusts
  for:
  - evidence-3
- id: attcode
  code: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  is: empty
  says: the attestor's account has no code
  for:
  - evidence-3
- id: attnonce
  nonce: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  is: 0
  says: the attestor has never sent a transaction
  for:
  - evidence-3
- id: next
  call: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  fn: nextCommitmentId()(uint256)
  is: 5
  says: five commitments exist, ids 0 to 4
  for:
  - what
- id: c3
  call: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  fn: commitments(uint256)(address,uint96,uint64,uint64,uint64,uint32,address,bool)
  args:
  - 3
  is:
  - '0x53958981f04597ef5402e95d8c5919749824a18d'
  - 2657810000000000
  - 1786752000
  - 1787443199
  - 1787529599
  - 5000
  - '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  - false
  says: commitment 3 is unsettled and holds an athlete's 0.00265781 ETH
  for:
  - what
- id: c4
  call: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  fn: commitments(uint256)(address,uint96,uint64,uint64,uint64,uint32,address,bool)
  args:
  - 4
  is:
  - '0x68dc3ad11fcfb0383ffc10f49e0460423050a905'
  - 2655630000000000
  - 1786752000
  - 1787443199
  - 1787529599
  - 1000
  - '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  - false
  says: commitment 4 is unsettled and holds an athlete's 0.00265563 ETH
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  is: 5313440000000000
  says: the contract holds exactly the two unsettled stakes
  for:
  - notes
- id: late
  call: '0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf'
  fn: forfeit(uint256)()
  args:
  - 3
  is: ''
  says: forfeit(3) runs at the block, so commitment 3's deadline (shared by commitment 4) has passed
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9f203f9a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: both stakes that make up the $10 are past their deadline, the athletes cannot claim or
    withdraw them, and forfeit() lets anyone send them to the forfeit address 0xd7c8...2f1a (the treasury in the
    contract''s own comment); whose should be operator, or left empty under a Question, not users. (the card was
    edited after this answer)'
- who: reader-197, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RunCommitment returns an athlete''s stake only on a claim signed by an attestor fixed at deploy;
    otherwise the stake is forfeited to a set address after its deadline. Kept as PQ-17 fixed-signer, INFORMATIONAL,
    impact funds-loss, unfixed third-party: athletes send the claim and cannot make the attestor vouch (PQ-17 rulings
    of 2026-12-19). Corrected by the reader on the refuter''s objection: whose was users, but both stakes it holds
    are past their deadline and only forfeit to 0xd7c8...2f1a, so whose is now empty with a question on who controls
    that address, and the card stays a candidate.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs athlete caller (RunCommitment.sol:167) and ecrecover==immutable attestor (186, 50, 98), no 1271/setter; user-submitted claim with fixed key is third-party per PQ-17 ruling"
  claims: "7bac0103c3f6d6e09190ea01fe82b14669d3890b95fda9e01cfaf702dbd49b52"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "31a0070b23728f7b947df38ee11a2acfb3ed3aa1982fae0a78e15bb819586c60"
related: []
---

## What happens

Athletes stake ETH on a running goal and get it back only with a signature from one attestor key fixed at deploy. If that key's account takes real code, claims fail, as the athlete cannot make the attestor vouch, and stakes go to the forfeit address. Both unsettled stakes are past their deadline.

## Evidence

- [claim](https://etherscan.io/address/0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf#code) pays the stake back only when the recovered signer equals the immutable attestor.
- [forfeit](https://etherscan.io/address/0x9f203f9a80c1afa2e2bf9e28c2b4481d41d1bbaf#code) sends an unclaimed stake to the forfeit address once its deadline has passed.
- [The attestor](https://etherscan.io/address/0xb7784f012d24531441c1c0e6eb629759181e83da) is an account without code that has never sent a transaction.

## Reviewer notes

### Mechanism

claim (lines 163-195) checks that the caller is the athlete (line 167), that the deadline has not passed (168), the window, threshold and an unused transcript hash, then builds the EIP-712 digest and requires recover(digest, signature) to equal the immutable attestor (line 186). recover (219-230) rejects bad lengths and high s, then calls ecrecover with all gas (229); there is no ERC-1271 branch. On a match the stake is sent to the athlete with all gas (193). attestor is immutable (line 50), set once in the constructor (98); the contract has no owner, setter or upgrade path. An unclaimed stake goes to its forfeitTo address once the deadline passes (forfeit, 201-213, callable by anyone). If the attestor's account takes real code, ecrecover returns nothing for it, every claim reverts and each stake ends at its forfeit address. Under the amended text the attestor's own code would have to vouch in the athlete's transaction; the athlete, who loses, cannot make it do so. At the block, five commitments exist; ids 0-2 are settled and ids 3 and 4 are unsettled and past their deadline (forfeit(3) runs at the block), so no stake can be claimed today, but commit (114) lets anyone open a new one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the attestor: no function lets the attestor key release a stake; claim requires the athlete as caller (line 167).
- Ruled out: an ERC-1271 path for an attestor with code: recover calls ecrecover only (lines 219-230).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all gas forwarded (line 229); nothing breaks with nobody migrating.
- Ruled out: an athlete that takes real code: claim pays with a call that forwards all gas and has no code-size check (line 193), so the athlete still gets paid; this is not a code-size gate.
- Ruled out: a signature another party relied on earlier: the attestation is checked in the same call that pays, and the athlete delivers nothing against it.
- Ruled out: the attestor as beneficiary of a failure: the forfeit address of every commitment, 0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a, is not the attestor.

### Questions

- Whose are the two expired stakes it holds: they can no longer be claimed and forfeit() sends them to 0xd7c8...2f1a, an account with no code that the source calls the treasury; who controls it?

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others lose funds, with no update path.
