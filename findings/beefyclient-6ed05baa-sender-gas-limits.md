---
id: beefyclient-6ed05baa-sender-gas-limits
format: 2
title: Snowbridge's submitFinal runs out of gas under EIP-8151 at its sender's limit
status: candidate
severity: LOW
justification: The last submitFinal left 5,387 gas spare; under EIP-8151 its 28 cold recoveries cost 3,100 more
  each, 86,800 in all.
category: breaks-at-activation
pattern: PQ-18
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
activity: {}
impact: liveness
action: Ask the accounts that send submitFinal to re-estimate its gas limit for EIP-8151 before activation.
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
  - what
- id: beefy
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 126
  has: '* @dev The ValidatorSet describes a BEEFY validator set'
  says: the stored set is a BEEFY validator set
  for:
  - what
- id: team
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 16
  has: docs.snowbridge.network
  says: the contract's own documentation link names Snowbridge
  for:
  - action
  - project
  - what
- id: docs
  ref: https://github.com/Snowfork/snowbridge/blob/cd4ad3288245b22eff3490dc13ae6aa6866d1162/docs/resources/infrastructure.md
  says: Snowbridge's own docs list this address as its BeefyClient and 0x27ca963c as its Gateway
  for:
  - action
  - evidence-3
  - project
  - what
- id: recover-final
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 518
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: verifyCommitment recovers each proof's signature and reverts unless it equals the named account
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 138
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature check calls the ecrecover builtin with all remaining gas
  for:
  - evidence-1
  - what
- id: revert
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a failed recovery reverts the call
  for:
  - evidence-1
- id: member
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 586
  has: return SubstrateMerkleProof.verify(vset.root, hashedLeaf, index, vset.length, proof);
  says: the proof's account must be a leaf of the stored validator set's Merkle root
  for:
  - evidence-1
- id: entry-final
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 343
  - 350
  has: ) external {
  says: submitFinal is external with no access control
  for:
  - action
- id: verify-before
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 366
  has: verifyCommitment(commitmentHash, ticketID, bitfield, vset, proofs);
  says: submitFinal verifies the stored set's proofs before it updates
  for:
  - notes
- id: loop
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  lines:
  - 504
  - 524
  has: for (uint256 i = 0; i < proofs.length; i++)
  says: verifyCommitment recovers each of the proofs it was passed
  for:
  - evidence-2
  - justification
  - what
- id: count
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 496
  has: if (proofs.length != numRequiredSignatures) {
  says: a submitFinal call carries exactly the required number of proofs
  for:
  - evidence-2
  - justification
  - what
- id: monotonic
  source: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  file: src/BeefyClient.sol
  line: 608
  has: if (commitment.blockNumber <= latestBeefyBlock) {
  says: a commitment must be newer than the latest verified block, so no later update was accepted
  for:
  - what
- id: latest
  call: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: latestBeefyBlock()(uint64)
  is: 28206087
  says: the last verified Polkadot block is 28,206,087
  for:
  - evidence-3
  - what
- id: current
  call: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: currentValidatorSet()(uint128,uint128,bytes32)
  is:
  - 3624
  - 600
  - '0x8cf0ea4b043e04dee9b18fd8b783bd18775566c1be14f362745add3798d0bd89'
  says: the stored set is session 3624 with 600 validators
  for:
  - notes
- id: gateway
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: BEEFY_CLIENT()(address)
  is: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  says: Snowbridge's gateway names another light client at the block
  for:
  - evidence-3
  - what
- id: live-latest
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: latestBeefyBlock()(uint64)
  is: 33923005
  says: the client the gateway names has verified Polkadot block 33,923,005
  for:
  - evidence-3
  - what
- id: lasttx
  tx: '0xc4b8395812c97d9e42d322c34dc08648efc03dac8b3afc5d20285d104dc90aba'
  to: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  ok: true
  says: 'the last successful submitFinal: block 23,582,549, limit 537,017, used 531,630, 28 proofs'
  for:
  - action
  - evidence-2
  - justification
  - what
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
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes a cold successful recovery cost 3,100 gas more, 200 more warm
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  code: '0xf3d021d51a725f5dbdce253248e826a8644be3c1'
  is: empty
  bytes: 0
  says: the transaction's sender, which set the gas limit, has no code
  for:
  - action
- id: gas
  bytecode: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  has: 82805260015afa15
  says: the recovery is a STATICCALL to precompile 1 given GAS, not a fixed amount
  for:
  - what
- id: no1271
  selector: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the client has no ERC-1271 entry point
  for:
  - notes
- id: impl-slot
  storage: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is 0, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ed05baa-gas, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18 (candidate: no replay of tx 0xc4b83958 is on record, so the failure rests on EIP-8151''s
    gas price and the code forwarding all gas): BeefyClient 0x6ed05baa''s last successful submitFinal (tx 0xc4b83958,
    block 23,582,549) carried 28 proofs (BeefyClient.sol 496) and used 531,630 of its 537,017 gas limit; verifyCommitment
    recovers each proof with ECDSA in a loop (504-524), so under EIP-8151 the 28 cold recoveries add 86,800 gas
    and that call runs out of gas at its sender''s limit. The client is superseded at the block: Snowbridge''s gateway
    names 0xbcbebc20. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-18 holds: verifyCommitment loops ECDSA.recover over each proof (BeefyClient.sol:504-524, 518); the last submitFinal (0xc4b83958) used 531,630 of 537,017 gas with 28 proofs, and 28 x 3,100 = 86,800 more under EIP-8151 exceeds the sender's limit."
  claims: "8a82ad308ed7d4fed3c2f4321355f7ddd0d817232bb848b5c3dd4ae48d1f2db8"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-18 holds: verifyCommitment loops ECDSA.recover over each proof (BeefyClient.sol:504-524, 518); the last submitFinal (0xc4b83958) used 531,630 of 537,017 gas with 28 proofs, and 28 x 3,100 = 86,800 more under EIP-8151 exceeds the sender's limit."
  claims: "8a82ad308ed7d4fed3c2f4321355f7ddd0d817232bb848b5c3dd4ae48d1f2db8"
related: []
---

## What happens

BeefyClient verifies Polkadot commitments, recovering each proof with ECDSA. Its last successful submitFinal carried 28 proofs, using 531,630 of 537,017 gas; under EIP-8151 each cold recovery costs 3,100 more, so it runs out of gas. Snowbridge's gateway names another light client at the block.

## Evidence

- [BeefyClient](https://etherscan.io/address/0x6ed05baa904df3de117ecfa638d4cb84e1b8a00c#code) recovers each validator proof with ECDSA, given all gas, and reverts unless it equals the proof's account.
- [The last successful submitFinal](https://etherscan.io/tx/0xc4b8395812c97d9e42d322c34dc08648efc03dac8b3afc5d20285d104dc90aba) used 531,630 of 537,017 gas; EIP-8151 adds 3,100 gas per cold recovery.
- [Snowbridge's gateway](https://etherscan.io/address/0x27ca963c279c93801941e1eb8799c23f407d68e7#code) names another light client at the block; this client last verified Polkadot block 28,206,087.

## Reviewer notes

### Mechanism

submitFinal (BeefyClient.sol 343-391) is external: it validates the caller's ticket (validateTicket 591-618) and calls verifyCommitment (366) with the stored set. That requires proofs.length == ticket.numRequiredSignatures (496) and loops over every proof (504-524): each must be in the subsampled bitfield and the set's Merkle root (513, 580-587), and ECDSA.recover(commitmentHash, v, r, s) must equal proof.account (518). OpenZeppelin ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol 139), which forwards all remaining gas; no gas amount is fixed (bytecode STATICCALL to 0x01 with GAS). Tx 0xc4b83958 (block 23,582,549, sender 0xf3d021d5..., an account without code) called submitFinal with 28 proofs and an empty access list: limit 537,017, used 531,630 (5,387 spare). All 28 proof accounts have no code at the block, so each recovery succeeds and each recovered address is cold (none is sender, target, coinbase or a precompile). Under EIP-8151 a cold successful recovery costs 6,100 instead of 3,000, 3,100 more each: 86,800 more, so 531,630 + 86,800 = 618,430 > 537,017 and the call halts out of gas. At the block: set 3624 has 600 validators; latestBeefyBlock is 28,206,087 (that tx); Snowbridge's gateway 0x27ca963c names another client 0xbcbebc20 (block 33,923,005); submitFinal has no access control or pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery calls precompile 1 with GAS (bytecode 0x82805260015afa15); no amount is fixed in code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent; proofs compare against a recovered address only.
- Ruled out: A bundled step: tx 0xc4b83958 calls this contract directly; its receipt logs only its NewMMRRoot.
- Ruled out: A proxy or upgrade: EIP-1967 implementation slot 0, no upgradeTo selector, upgradeable no, no access control in source.
- Ruled out: Other copies: no proxy or delegation read, one copy in the row.
- Ruled out: Gateway dependency: BEEFY_CLIENT() is 0xbcbebc20 at the block; superseded, not disabled: submitFinal stays open.
- Ruled out: A path closed for good: no pause, no access control, no upgrade; any account can submit a signed commitment.
- Ruled out: A validator with real code: all 28 proof accounts have no code at the block; that notice is a separate confirmed card.
- Ruled out: No replay: the record holds no run of 0xc4b83958; the failure rests on EIP-8151's price and all-gas forwarding; the card stays a candidate.

### Questions

- Please add the today, eip8151 and eip8151_more_gas runs of 0xc4b83958...: they would show the call fails at its 537,017 limit and how much more it uses; more gas fixing it rests on all-gas forwarding.
- Whether anything called this client in the 90 days to the block: the dossier holds no activity read, and only logs show calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
