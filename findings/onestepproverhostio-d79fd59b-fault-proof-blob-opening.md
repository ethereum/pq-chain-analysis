---
id: onestepproverhostio-d79fd59b-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "A stolen batch poster's key can post a blob though the chain uses calldata; only the owner's upgrade ends that."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd79fd59b73c814d9607ab93c4a1adcea06f91692"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd79fd59b73c814d9607ab93c4a1adcea06f91692#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the sequencer inbox to refuse blob batches, or the prover to read no blob, before the KZG setup can be broken."
evidence_level: source
primitive: kzg
checks:
- id: kzg-call
  source: "0xd79fd59b73c814d9607ab93c4a1adcea06f91692"
  file: src/osp/OneStepProverHostIo.sol
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0xd79fd59b73c814d9607ab93c4a1adcea06f91692"
  file: src/osp/OneStepProverHostIo.sol
  line: 235
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0xd79fd59b73c814d9607ab93c4a1adcea06f91692"
  file: src/osp/OneStepProverHostIo.sol
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x5f8fe936f629af71e7af6c7844692f98019d6163"
  fn: proverHostIo()(address)
  is: "0xd79fd59b73c814d9607ab93c4a1adcea06f91692"
  says: the one-step-proof entry 0x5f8fe936 uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0xb9b007ae55b81dd1498bc500a54ad9ae53234c9c"
  fn: osp()(address)
  is: "0x5f8fe936f629af71e7af6c7844692f98019d6163"
  says: the challenge manager 0xb9b007ae uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x28293c7855797b0441000ef144119727f3cbca9b"
  fn: challengeManager()(address)
  is: "0xb9b007ae55b81dd1498bc500a54ad9ae53234c9c"
  says: the rollup 0x28293c78 uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0x8045b2aa6b823cba8f99ef3d3404f711619d3473"
  fn: rollup()(address)
  is: "0x28293c7855797b0441000ef144119727f3cbca9b"
  says: the sequencer inbox 0x8045b2aa belongs to that rollup
  for: [evidence-2, evidence-3]
- id: whitelist
  call: "0x28293c7855797b0441000ef144119727f3cbca9b"
  fn: validatorWhitelistDisabled()(bool)
  is: false
  says: "the rollup's validator whitelist is not disabled: only whitelisted validators can play a dispute"
  for: [notes]
- id: bridge
  call: "0x28293c7855797b0441000ef144119727f3cbca9b"
  fn: bridge()(address)
  is: "0x19df42e085e2c3fc4497172e412057f54d9f013e"
  says: the rollup names its bridge
  for: [what, notes]
- id: bridge-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x19df42e085e2c3fc4497172e412057f54d9f013e"]
  is: 17762950478128324324
  says: the bridge holds 17.762950478128324324 ETH at the block (Multicall3, not this prover's own balance)
  for: [notes]
- id: batch
  tx: "0x2224506f7b0e64129dd74d8a9a6e34ac5c63847b18ab186be2234cd7f3bb8321"
  to: "0x8045b2aa6b823cba8f99ef3d3404f711619d3473"
  ok: true
  says: a batch posted to that inbox as calldata, through addSequencerL2BatchFromOrigin
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0x8045b2aa6b823cba8f99ef3d3404f711619d3473"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000346aa678208f56e4c126462a0b722653b1ae44a4"
  says: the inbox runs the implementation at 0x346aa678
  for: [action, justification]
- id: calldata-path
  selector: "0x346aa678208f56e4c126462a0b722653b1ae44a4"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation also takes a batch as calldata, which does not stop a blob batch"
  for: [notes]
- id: blob-gate
  source: "0x346aa678208f56e4c126462a0b722653b1ae44a4"
  file: src/bridge/SequencerInbox.sol
  line: 609
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "the same inbox code takes a batch as blobs from any batch poster"
  for: [what, justification, action, notes]
- id: blob-switch
  source: "0x346aa678208f56e4c126462a0b722653b1ae44a4"
  file: src/bridge/SequencerInbox.sol
  line: 132
  has: "bool internal immutable hostChainIsArbitrum"
  says: "the only switch that refuses blobs is fixed in the code: no setter changes it"
  for: [justification, action, notes]
- id: remove-poster
  source: "0x346aa678208f56e4c126462a0b722653b1ae44a4"
  file: src/bridge/SequencerInbox.sol
  line: 1093
  has: "function setIsBatchPoster("
  says: "a batch poster can be removed, which stops its calldata batches too"
  for: [notes]
- id: batch-poster
  call: "0x8045b2aa6b823cba8f99ef3d3404f711619d3473"
  fn: "isBatchPoster(address)(bool)"
  args: ["0xba7f4cd9f6ad55d1e2452cdeb356cf778e242dd1"]
  is: true
  says: "the sender of the cited batch is an authorized batch poster"
  for: [what, notes]
- id: poster-key
  code: "0xba7f4cd9f6ad55d1e2452cdeb356cf778e242dd1"
  is: empty
  says: "that poster is an account key, not a contract"
  for: [notes]
- id: espresso-gate
  source: "0x346aa678208f56e4c126462a0b722653b1ae44a4"
  file: src/bridge/SequencerInbox.sol
  line: 709
  has: "bool result = espressoTEEVerifier.verify(signature, reportDataHash, teeType);"
  says: "a blob batch also needs a signature the Espresso verifier accepts"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KZG opening via 0x0A (lines 199,235,237) and the entry/challenge manager/rollup/inbox chain to this prover all re-read ok at block 26588000; blob/calldata posture stated"
  claims: "eac25b2f0dbc40daab7882d1f4d7b5f5692600213357dd825d7db36c9ffd740b"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the inbox takes a blob batch from any batch poster, the only switch that refuses blobs is an immutable, and removing the poster stops calldata batches too, so ending the blob path takes the rollup owner's upgrade. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "b3ac3f5859869bb136962f3ed6572359c11619eb6b3cf0e057ee4d1e8b4b597e"
related: []
---

## What happens

This prover settles steps of Arbitrum-stack fraud proofs. It accepts a 32-byte blob word once the KZG precompile accepts its proof, so the setup's secret opens a posted blob to any value. The chain posts no blob, but a stolen batch poster's key and a forged Espresso signature can add one.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xd79fd59b73c814d9607ab93c4a1adcea06f91692) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0x8045b2aa6b823cba8f99ef3d3404f711619d3473) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts its batches to L1 without a blob](https://etherscan.io/tx/0x2224506f7b0e64129dd74d8a9a6e34ac5c63847b18ab186be2234cd7f3bb8321): none of the batches in the 120,000 blocks checked used one.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 235), and the value claimed at z (line 237) is written into machine memory once precompile 0x0a accepts the proof (line 199). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. one rollup's inbox reaches it: inbox 0x8045b2aa, rollup 0x28293c78, challenge manager 0xb9b007ae, entry 0x5f8fe936. Its chain's last 24 batches from block 25,000,000 took no blob. Guards: a forger who needs a new blob needs a batch poster's key (SequencerInbox line 609); the validators are whitelisted, so one of their keys too. No setting refuses only blobs: the owner's setters (lines 1085-1147) cover time limits, posters, keysets, sequencers and the poster manager, and the Espresso verifier; the switch for blobs, hostChainIsArbitrum (line 132), is immutable; setIsBatchPoster(poster, false) stops calldata too. On this inbox a blob batch also needs a signature its Espresso verifier accepts (line 709); the owner can replace that verifier, and calldata batches need it too (line 368).

### Checks

- eth_getCode at block 26,588,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd79fd59b73c814d9607ab93c4a1adcea06f91692: verified, name OneStepProverHostIo
- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Second reading: validatorWhitelistDisabled() on the rollup reads false. The rollup's bridge() 0x19df42e0...013e holds 17.762950478128324324 ETH at the block (a checked read; not in value.usd). The inbox's batch log back 120,000 blocks: 20 batches, type 2, selector 0x8f111f3c; an Espresso certificate, no blob.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest sequencer doesn't stop a blob from a stolen batch poster's key, and no setting refuses only blobs, so the fix is an upgrade by the rollup's owner.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).
- 2026-12-09: second reading: confirmed the source and chain-of-calls checks and the batch log; rated LOW, because the chain posts no blob.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): calldata is not a fix. The batch poster's key is named as a guard; the inbox's setters were read, and none refuses only blobs.
