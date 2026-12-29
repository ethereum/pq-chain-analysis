---
id: beefyclient-fa353402-rotate-signer-before-migrating
format: 2
title: "A Polkadot bridge's money locks once half of its validators take real code"
status: confirmed
severity: HIGH
justification: 'Users can''t make a validator vouch; once half have code, almost no message passes; only the validators can rotate first.'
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
impact: funds-locked
unfixed: third-party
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
- id: "gateway"
  call: "0x78a355f2f1177ae5a17caacb9611eefdb63ebccd"
  fn: "BEEFY_CLIENT()(address)"
  is: "0xfa353402466f95fb7c705f78531ac9e831cf1b4e"
  says: "a Snowbridge gateway names this client"
  for:
  - what
  - notes
- id: sample-min
  call: "0xfa353402466f95fb7c705f78531ac9e831cf1b4e"
  fn: minNumRequiredSignatures()(uint256)
  is: 10
  says: "the smallest sample before the additions for the set's size and repeated use"
  for: [what, justification, notes]
- id: sample-size
  source: "0xfa353402466f95fb7c705f78531ac9e831cf1b4e"
  file: src/BeefyClient.sol
  lines: [466, 470]
  has: "numRequiredSignatures += Math.log2(validatorSetLen, Math.Rounding.Ceil);"
  says: "the sample grows with the size of the set"
  for: [what, justification, notes]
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
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks confirm the 93-of-138 quorum, ECDSA recovery of the initial proof and sampled proofs, rotation only in submitFinal, and no owner or ERC-1271 path."
  claims: "ec4975620e837d6760b7fe10ddfd0e750a4bbeb0cbb152451fff71a2074c521e"
related: []
---

## What happens

This client tells a Snowbridge gateway what a Polkadot-style chain decided, once 93 of 138 validators claim it and a sample signs with ECDSA. If 46 take real code, updates start to fail; at half, almost none passes. The gateway's users then can't get bridged money out or make a validator vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xfa353402466f95fb7c705f78531ac9e831cf1b4e#code) recovers each validator proof with ECDSA and reverts unless it equals the account the proof names.
- [submitFinal](https://etherscan.io/address/0xfa353402466f95fb7c705f78531ac9e831cf1b4e#code) installs the next validator set only from a commitment the stored set signed; the client has no owner.

## Reviewer notes

### Mechanism

submitInitial (BeefyClient.sol 250-301) takes a commitment for the stored current (id 4003) or next (id 4004) set, proves one proof's account into the set's Merkle root (272, isValidatorInSet 580-587), recovers the commitment hash with OpenZeppelin ECDSA.recover and reverts unless it equals proof.account (280), and requires the bitfield to claim computeQuorum(length) = length - (length-1)/3 validators (286, 479-481): 93 of 138. submitFinal (343-391) calls verifyCommitment (486-525), which checks every sampled proof the same way (513, 518); the sample is drawn from the claimed bits. The sets change only in submitFinal: currentValidatorSet = nextValidatorSet and the next set from the leaf of the signed commitment's MMR root (379-383). There is no owner, admin or upgrade function. Under EIP-8151 a validator whose account has real code never recovers to proof.account. The quorum counts only the bits a relayer claims (286), and only the initial proof and a random sample of the claimed validators are recovered (502-518), so once 46 of the 138 cannot sign, a submission that claims them passes only when the sample of at least 19 of 93 misses them: 80 % of the time with 46 migrated, 9 % with 55, 0.2 % with 69, half of the set. A validator that replaces its BEEFY key on its chain before migrating reaches the client with the next set. At the block the client has verified up to BEEFY block 3,481,887 and holds no ETH. Idle for the 90 days to the block, not closed: any relayer can submit. Gateway 0x78a355f2 trusts only this client; 119 accounts sent tokens through it in 2024. Unfixed: third-party. Rated HIGH, like beefyclient-bcbebc20: others' funds would lock for good, and only a message the validators carry first (a gateway upgrade) prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: verifyCommitment and submitInitial compare only the recovered address with proof.account (280, 518).
- Ruled out: an owner or upgrade path: the scaffold reads no proxy, no owner() and no admin(); the source has no owner or upgrade function.
- Ruled out: the path closed for good: the stored sets are 4003 and 4004 with latestBeefyBlock 3,481,887; commitments those sets signed at later blocks would still be accepted, so a relayer can still advance it.
- Not established: which chain's validators sign for this client and which team runs it. The source names only Snowfork, the code's author. It does not change the rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open questions were answered or stated as not established, so the card can be confirmed (#6034).
- 2026-12-29: updates fail more often past a third, not always.
