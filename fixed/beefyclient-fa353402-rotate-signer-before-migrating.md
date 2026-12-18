---
id: beefyclient-fa353402-rotate-signer-before-migrating
format: 2
title: BEEFY light client drops validators whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until validators take real code; once 46 have, sampled submissions start failing and a new
  set may never install.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  name: BeefyClient
  code: verified
  code_url: https://etherscan.io/address/0xfa353402466f95fb7c705f78531ac9e831cf1b4e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask the chain's validators to replace their BEEFY keys before moving those accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  file: src/BeefyClient.sol
  line: 280
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: the initial proof is recovered with ECDSA and must equal the account it names
  for:
  - evidence-1
  - justification
  - what
- id: sampled
  source: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  file: src/BeefyClient.sol
  line: 518
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: every sampled proof of the final submission is checked the same way
  for:
  - evidence-1
  - what
- id: set
  source: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  file: src/BeefyClient.sol
  lines:
  - 585
  - 586
  has: return SubstrateMerkleProof.verify(vset.root, hashedLeaf, index, vset.length, proof);
  says: the proof's account must be a leaf of the stored set's Merkle root
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  file: src/BeefyClient.sol
  line: 480
  has: return numValidators - (numValidators - 1) / 3;
  says: 'the bitfield must claim length - (length-1)/3 validators: 93 of 138'
  for:
  - justification
  - what
- id: verified
  source: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  file: src/BeefyClient.sol
  line: 366
  has: verifyCommitment(commitmentHash, ticketID, bitfield, vset, proofs);
  says: the stored set's proofs are verified before the set is replaced
  for:
  - action
  - evidence-2
  - what
- id: rotate
  source: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  file: src/BeefyClient.sol
  lines:
  - 379
  - 382
  has: nextValidatorSet.root = leaf.nextAuthoritySetRoot;
  says: submitFinal installs the next set from the leaf of the signed commitment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: current
  call: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  fn: currentValidatorSet()(uint128,uint128,bytes32)
  is:
  - 4003
  - 138
  - '0x38c50d8c477be0df80ab8549ff411ba7eec5c1df73645da6d7ec6fa2679eb6fd'
  says: the current set is id 4003 with 138 validators
  for:
  - what
- id: next
  call: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  fn: nextValidatorSet()(uint128,uint128,bytes32)
  is:
  - 4004
  - 138
  - '0x38c50d8c477be0df80ab8549ff411ba7eec5c1df73645da6d7ec6fa2679eb6fd'
  says: the next set is id 4004 with the same 138 validators
  for:
  - notes
- id: latest
  call: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  fn: latestBeefyBlock()(uint64)
  is: 3481887
  says: the client has verified up to BEEFY block 3,481,887
  for:
  - notes
- id: noowner
  selector: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - evidence-2
- id: no1271
  selector: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the client has no ERC-1271 entry point
  for:
  - notes
- id: author
  source: '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  file: src/BeefyClient.sol
  line: 2
  has: 'SPDX-FileCopyrightText: 2023 Snowfork'
  says: the code is Snowfork's; it does not say who deployed this copy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa353402466f95fb7c705f78531ac9e831cf1b4e'
  is: 0
  says: the client holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fa353402, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: off by one; quorum 93 of 138 leaves 92 at 46 migrated validators, so even in the card''s
    model it fails at 46 (a third), not past 46; what-3/justification: not a hard stop; only the initial proof and
    a random sample of 19 of the 93 claims are recovered, so beyond a third submissions fail whenever the sample
    hits a migrated validator and fail more often as more migrate; the card should say that instead of ''stops for
    good past 46''; what happens: the client is dormant (0 transactions in 90 d (the card was edited after this
    answer)'
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BeefyClient (Snowfork BEEFY light client, 138 validators, set 4003): stores a root only when the
    claimed bitfield reaches 93 and the initial proof and a random sample of claimed proofs recover with ECDSA;
    no owner, and a new set installs only from the stored set''s signed commitment: PQ-17, INFORMATIONAL, liveness.
    Candidate: which chain''s validators sign and which contract trusts the client stay open questions. Refuter
    disagreed; resolved by the reader: the threshold is 46 migrated validators, and failure is probabilistic (only
    sampled proofs are recovered), so the card no longer says it stops for good; the mechanism says the client had
    no call in 90 days and any relayer can submit again. The card check then rejected a leftover mechanism sentence
    (no commitment reaches quorum); corrected to the sampled behaviour and re-checked.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover must equal proof.account (BeefyClient.sol 280, 518), quorum 93 of 138 (480, set 4003), sets change only in submitFinal (379-382); no owner/admin/1271"
  claims: "1b9918d4fe69f60a5927508826cbf1b85b0c4a5697bc269303046e1d4a5fc7aa"
related: []
---

## What happens

This BEEFY light client stores a root when 93 of its 138 validators claim a commitment and a sample sign it with ECDSA. Validators whose accounts take real code stop counting; EIP-7702 delegations still work. Once 46 take real code, sampled submissions fail; new sets need the stored set's votes.

## Evidence

- The [verified source](https://etherscan.io/address/0xfa353402466f95fb7c705f78531ac9e831cf1b4e#code) recovers each validator proof with ECDSA and reverts unless it equals the account the proof names.
- [submitFinal](https://etherscan.io/address/0xfa353402466f95fb7c705f78531ac9e831cf1b4e#code) installs the next validator set only from a commitment the stored set signed; the client has no owner.

## Reviewer notes

### Mechanism

submitInitial (BeefyClient.sol 250-301) takes a commitment for the stored current (id 4003) or next (id 4004) set, proves one proof's account into the set's Merkle root (272, isValidatorInSet 580-587), recovers the commitment hash with OpenZeppelin ECDSA.recover and reverts unless it equals proof.account (280), and requires the bitfield to claim computeQuorum(length) = length - (length-1)/3 validators (286, 479-481): 93 of 138. submitFinal (343-391) calls verifyCommitment (486-525), which checks every sampled proof the same way (513, 518); the sample is drawn from the claimed bits. The sets change only in submitFinal: currentValidatorSet = nextValidatorSet and the next set from the leaf of the signed commitment's MMR root (379-383). There is no owner, admin or upgrade function. Under EIP-8151 a validator whose account has real code never recovers to proof.account. The quorum counts only the bits a relayer claims (286), and only the initial proof and a random sample of the claimed validators are recovered (502-518), so once 46 of the 138 cannot sign, a submission that claims them passes only when the sample misses them, and fails more often as more migrate. A validator that replaces its BEEFY key on its chain before migrating reaches the client with the next set. At the block the client has verified up to BEEFY block 3,481,887 and holds no ETH. The client had no call in the 90 days to the block; any relayer can submit again, so it is idle, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: verifyCommitment and submitInitial compare only the recovered address with proof.account (280, 518).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the ecrecover builtin, which forwards all remaining gas (ECDSA.sol 139).
- Ruled out: an owner or upgrade path: the scaffold reads no proxy, no owner() and no admin(); the source has no owner or upgrade function.
- Ruled out: a signature others rely on that is checked later: proofs are call arguments and nothing stores a signature, so a relayer resubmits with other proofs and loses only gas.
- Ruled out: the path closed for good: the stored sets are 4003 and 4004 with latestBeefyBlock 3,481,887; commitments those sets signed at later blocks would still be accepted, so a relayer can still advance it.

### Questions

- Which chain's validators sign for this client, and which team runs it? The source names only Snowfork as the code's author; the stored set holds 138 validators (set 4003, BEEFY block 3,481,887).
- Which contract trusts this client (a gateway whose BEEFY client is this address), and does it still receive submissions? Answering needs the creation transaction, logs or a search of other contracts' code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
