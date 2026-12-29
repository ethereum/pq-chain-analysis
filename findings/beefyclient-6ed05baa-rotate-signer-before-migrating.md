---
id: beefyclient-6ed05baa-rotate-signer-before-migrating
format: 2
title: Snowbridge light client refuses validators whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Once half the validators take code, almost no update passes; relayers can't make one vouch; only signed sets rotate."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  name: BeefyClient
  project: snowbridge
  code: verified
  code_url: https://etherscan.io/address/0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Ask Polkadot's validators to rotate their BEEFY keys before moving their accounts to real code; a signed
  commitment installs the next set.
evidence_level: source
checks:
- id: polkadot
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 48
  - 50
  has: an MMR root that commits to the polkadot history
  says: the client verifies commitments that commit to Polkadot's block history
  for:
  - action
  - what
- id: beefy
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 126
  has: '* @dev The ValidatorSet describes a BEEFY validator set'
  says: the stored set is a BEEFY validator set
  for:
  - action
  - what
- id: project
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 16
  has: docs.snowbridge.network
  says: the contract's own documentation link names Snowbridge
  for:
  - project
- id: recover-initial
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 280
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: submitInitial recovers the proof's signature with ECDSA and reverts unless it equals the named account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-final
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 518
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: verifyCommitment recovers every sampled proof with ECDSA and reverts unless it equals the named account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 138
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature check calls the ecrecover precompile; no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a failed recovery reverts the call
  for:
  - evidence-1
  - what
- id: member
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 586
  has: return SubstrateMerkleProof.verify(vset.root, hashedLeaf, index, vset.length, proof);
  says: the proof's account must be a leaf of the stored validator set's Merkle root
  for:
  - justification
  - what
- id: quorum
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 480
  has: return numValidators - (numValidators - 1) / 3;
  says: 'the quorum is two thirds of the set: 401 of 600 validators'
  for:
  - justification
  - what
- id: bitfield
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 286
  has: if (Bitfield.countSetBits(bitfield) < computeQuorum(vset.length)) {
  says: submitInitial reverts unless the bitfield claims at least the quorum
  for:
  - justification
  - what
- id: monotonic
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 253
  has: if (commitment.blockNumber <= latestBeefyBlock) {
  says: a commitment must be newer than the latest verified block, so no later update was accepted
  for:
  - what
- id: verify-before
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 366
  has: verifyCommitment(commitmentHash, ticketID, bitfield, vset, proofs);
  says: the stored set's proofs are verified before the set is replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 379
  - 383
  has: nextValidatorSet.root = leaf.nextAuthoritySetRoot;
  says: submitFinal installs the next validator set from the signed commitment's MMR leaf
  for:
  - action
  - evidence-2
  - justification
  - what
- id: leaf
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 374
  - 375
  has: MMRProof.verifyLeafProof(newMMRRoot, keccak256(encodeMMRLeaf(leaf)), leafProof, leafProofOrder);
  says: the next set's leaf must prove into the new MMR root
  for:
  - evidence-2
- id: entry-initial
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 250
  - 252
  has: external
  says: submitInitial is external with no access control
  for:
  - what
- id: entry-final
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 343
  - 350
  has: ) external {
  says: submitFinal is external with no access control
  for:
  - what
- id: current
  call: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: currentValidatorSet()(uint128,uint128,bytes32)
  is:
  - 3624
  - 600
  - '0x8cf0ea4b043e04dee9b18fd8b783bd18775566c1be14f362745add3798d0bd89'
  says: the current set has 600 validators and root 0x8cf0ea4b...0bd89
  for:
  - justification
  - what
- id: next
  call: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: nextValidatorSet()(uint128,uint128,bytes32)
  is:
  - 3625
  - 600
  - '0x8cf0ea4b043e04dee9b18fd8b783bd18775566c1be14f362745add3798d0bd89'
  says: the next set is session 3625 with the same 600 validators
  for:
  - notes
- id: latest
  call: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: latestBeefyBlock()(uint64)
  is: 28206087
  says: the last verified Polkadot block is 28,206,087
  for:
  - evidence-3
  - what
- id: gateway
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: BEEFY_CLIENT()(address)
  is: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  says: Snowbridge's gateway names another light client at the block
  for:
  - evidence-3
  - what
- id: docs
  ref: https://github.com/Snowfork/snowbridge/blob/cd4ad3288245b22eff3490dc13ae6aa6866d1162/docs/resources/infrastructure.md
  says: Snowbridge's own docs list this address as its BeefyClient and 0x27ca963c as its Gateway
  for:
  - action
  - evidence-3
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the client has no ERC-1271 entry point
  for:
  - notes
- id: gas
  bytecode: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  has: 82805260015afa15
  says: the recovery is a STATICCALL to precompile 1 given GAS, not a fixed amount
  for:
  - notes
- id: lastwrite
  logs: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  topic: '0xd95fe1258d152dc91c81b09380498adc76ed36a6079bcb2ed31eff622ae2d0f1'
  from: 23582549
  to: 23582549
  count: 1
  has: '0x0000000000000000000000000000000000000000000000000000000001ae6407'
  says: a NewMMRRoot at block 23,582,549 carried block number 28,206,087
  for:
  - what
- id: lasttx
  tx: '0xc4b8395812c97d9e42d322c34dc08648efc03dac8b3afc5d20285d104dc90aba'
  to: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  ok: true
  says: the submission that wrote block 28,206,087 succeeded
  for:
  - what
- id: live-latest
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: latestBeefyBlock()(uint64)
  is: 33923005
  says: the client the gateway names has verified Polkadot block 33,923,005
  for:
  - what
- id: loop
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 504
  - 524
  has: for (uint256 i = 0; i < proofs.length; i++)
  says: verifyCommitment recovers each of the proofs it was passed
  for:
  - notes
- id: count
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 496
  has: if (proofs.length != numRequiredSignatures) {
  says: a submitFinal call carries exactly the required number of proofs
  for:
  - notes
- id: "who-sends"
  source: "0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c"
  file: "src/BeefyClient.sol"
  lines: [250, 251]
  has: "external"
  says: "submitInitial is open to any sender"
  for:
  - what
  - justification
  - notes
- id: sample-min
  call: "0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c"
  fn: minNumRequiredSignatures()(uint256)
  is: 17
  says: "the smallest sample before the additions for the set's size and repeated use"
  for: [what, justification, notes]
- id: sample-size
  source: "0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c"
  file: src/BeefyClient.sol
  lines: [466, 470]
  has: "numRequiredSignatures += Math.log2(validatorSetLen, Math.Rounding.Ceil);"
  says: "the sample grows with the size of the set"
  for: [what, justification, notes]
- id: caller-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x16dbee3682f7387cbf31c7057c323915146c8c32"]
  at: 26730000
  is: 0
  says: "this contract, which once called the client, holds no ETH"
  for: [what, notes]
- id: caller-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x31894e185be062a37a0b8e755c8005453bf167bf"]
  at: 26730000
  is: 0
  says: "this contract, which once called the client, holds no ETH"
  for: [what, notes]
- id: caller-3
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x36ff91f2090f9f5d26f07fafa3f7fc59c0af2c39"]
  at: 26730000
  is: 0
  says: "this contract, which once called the client, holds no ETH"
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6ed05baa, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: it says the client works until a validator''s account takes real code, but the
    last real submitFinal (0xc4b83958, 28 proofs) used 531,630 of its 537,017 gas limit; under EIP-8151 its 28 cold
    recoveries add up to 86,800 gas, so it runs out of gas at activation with nobody migrating, and a rated PQ-18
    finding is missing beside this notice.; impact/severity: the address also has an activation-day failure (PQ-18,
    LOW) in addition to this migration notice; the reader should add that rat (the card was edited after this answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: submitInitial and submitFinal recover each proof with ECDSA (BeefyClient.sol
    280, 518) and require the recovered account to be a leaf of the stored set''s Merkle root (272, 586); quorum
    is 401 of 600 (479-481), so a third of validators with real code stops updates, and a signed commitment installs
    the next set (374-383). The client is not active at the block: the gateway names another light client and latestBeefyBlock
    is 28,206,087. Resolved the refuter''s objection: added a sender-gas-limits row for this address, reworded the
    justification, added the gas detail and the loop and count checks; the separate PQ-18 card will be linked in
    related when filed. Reworded after filing: the ruled-out line was shortened and two check ids were
    renamed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice holds: submitInitial/submitFinal recover each proof with ECDSA (BeefyClient.sol 280, 518) against the stored set's Merkle root, quorum 401/600; gateway names another client."
  claims: "e2dddd6f21f191830385c9cdec10365527b895cca274efd71a2f5b4081924b2a"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice holds: submitInitial/submitFinal recover each proof with ECDSA (BeefyClient.sol 280, 518) against the stored set's Merkle root, quorum 401/600; gateway names another client."
  claims: "e2dddd6f21f191830385c9cdec10365527b895cca274efd71a2f5b4081924b2a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source recovers each proof with ECDSA and only a signed commitment installs the next set; gateway names another client and latestBeefyBlock equals the last write (23,582,549); no other reader found."
  claims: "cc859568f006cb2458ec1099c14f69c7e75c5fd79c3fdd1776ec46daa9c8ed62"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The three caller contracts hold 0 ETH at 26,730,000 (caller-1 to -3 re-ran); the gateway names another client, the last write is block 23,582,549, and the rest of the card is unchanged."
  claims: "234258d31f1a6647d48b873f5425f4a8889db9517a5b12fd3c66ca3ca2467b9e"
related: []
---

## What happens

It accepts Polkadot commitments signed with ECDSA by its stored validator set. If over a third take real code, updates start to fail; at half, almost none passes. A sender can't make a validator vouch. Snowbridge's gateway now names another client, and nothing else in use was found to rely on this.

## Evidence

- [BeefyClient](https://etherscan.io/address/0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c#code) recovers each validator proof with ECDSA and reverts unless it equals the account the proof names; an EIP-7702 delegation still recovers.
- [submitFinal](https://etherscan.io/address/0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c#code) installs the next validator set from a signed commitment's leaf, after the stored set's proofs verify.
- [Snowbridge's gateway](https://etherscan.io/address/0x27ca963c279c93801941e1eb8799c23f407d68e7#code) names another light client at the block; this client's last verified Polkadot block is 28,206,087.

## Reviewer notes

### Mechanism

submitInitial (src/BeefyClient.sol 250-301) proves proof.account into vset.root (272, 580-587) and requires ECDSA.recover(commitmentHash, signature) == proof.account (280), newer than latestBeefyBlock (253), with a bitfield claiming computeQuorum(vset.length) = length - (length-1)/3 (286, 479-481). submitFinal (343-391) validates the ticket and calls verifyCommitment (366), which recovers every sampled proof the same way (518-520) and requires proofs.length == ticket.numRequiredSignatures (496-498); a next-session commitment checks the MMR leaf proof (374-375) and installs the next set from the leaf (379-383), so only a commitment signed by the stored set can replace it. At the block the set is id 3624 with 600 validators and root 0x8cf0ea4b...0bd89; latestBeefyBlock is 28,206,087 (last written at block 23,582,549). Snowbridge's gateway 0x27ca963c names BEEFY_CLIENT 0xbcbebc20. Under EIP-8151 a recovery of an account with real code returns nothing, so such a validator cannot equal proof.account; ECDSA.recover treats an empty recovery as invalid (ECDSA.sol 139-142) and reverts; a 7702 delegation still recovers. The last real submission, tx 0xc4b83958 (block 23,582,549), carried 28 proofs and used 531,630 of its 537,017 gas limit (5,387 spare); verifyCommitment recovers each proof in a loop (504-524), so under EIP-8151 the 28 cold recoveries add 86,800 gas and that call runs out of gas at activation: a separate PQ-18 row for this address covers it. submitInitial and submitFinal have no gate on their sender. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Ruled out: An ERC-1271 path: selector 0x1626ba7e is absent; proofs are compared with a recovered address only.
- Ruled out: A proxy, upgrade or owner: the tool reads no proxy or delegation and upgradeable no.
- Ruled out: A live dependency of Snowbridge's gateway: BEEFY_CLIENT() is 0xbcbebc20, another client at block 33,923,005; this client's last write was block 23,582,549.

- Readers: searched, none holds funds. Internal calls to this client since block 20,000,000 came from Snowbridge's gateway (4,376 transactions, the last at block 23,582,509, before it moved to another client) and, in four calls between blocks 25,078,171 and 25,078,436, from three small contracts that one account had just created, each run once or twice and holding no ETH since (`caller-1` to `caller-3`). The gateway's address for its client is fixed in its code until the next upgrade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: says who reads the client, from a search of its callers (#6055).
- 2026-12-29: the three other callers were read: none is in use (batch 32, #6034).
