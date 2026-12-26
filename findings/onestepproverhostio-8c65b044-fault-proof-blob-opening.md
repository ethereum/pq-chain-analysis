---
id: onestepproverhostio-8c65b044-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "Calldata is no fix: a stolen batch poster's key can still post a blob. Only the owner's upgrade ends the path."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8c65b044283d6423e9a4359ad79d711f9930f948"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c65b044283d6423e9a4359ad79d711f9930f948#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade each inbox to refuse blob batches, or the prover to read no blob, and let disputes over earlier blobs close first."
evidence_level: source
primitive: kzg
checks:
- id: kzg-call
  source: "0x8c65b044283d6423e9a4359ad79d711f9930f948"
  file: src/osp/OneStepProverHostIo.sol
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0x8c65b044283d6423e9a4359ad79d711f9930f948"
  file: src/osp/OneStepProverHostIo.sol
  line: 235
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0x8c65b044283d6423e9a4359ad79d711f9930f948"
  file: src/osp/OneStepProverHostIo.sol
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x7811670b42d6e6c7e430f5d4b2097d6832e0b153"
  fn: proverHostIo()(address)
  is: "0x8c65b044283d6423e9a4359ad79d711f9930f948"
  says: the one-step-proof entry 0x7811670b uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0x7e86f3764dac173223dbda10bfc5f78a48cef0ad"
  fn: osp()(address)
  is: "0x7811670b42d6e6c7e430f5d4b2097d6832e0b153"
  says: the challenge manager 0x7e86f376 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x2d16b1ca78079a1c3e79c93d017558c7d685e57f"
  fn: challengeManager()(address)
  is: "0x7e86f3764dac173223dbda10bfc5f78a48cef0ad"
  says: the rollup 0x2d16b1ca uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0xa150ff19a31e1054f950098869834affe9bc6fdc"
  fn: rollup()(address)
  is: "0x2d16b1ca78079a1c3e79c93d017558c7d685e57f"
  says: the sequencer inbox 0xa150ff19 belongs to that rollup
  for: [evidence-2, evidence-3]
- id: whitelist
  call: "0x2d16b1ca78079a1c3e79c93d017558c7d685e57f"
  fn: validatorWhitelistDisabled()(bool)
  is: false
  says: "the rollup's validator whitelist is not disabled: only whitelisted validators can play a dispute"
  for: [notes]
- id: batch-poster
  call: "0xa150ff19a31e1054f950098869834affe9bc6fdc"
  fn: "isBatchPoster(address)(bool)"
  args: ["0xbe7f4edb6257b4d2c77293c380f19ce96a4fa41e"]
  is: true
  says: the sender of the cited blob batch is an authorized batch poster
  for: [evidence-3, notes]
- id: batch
  tx: "0xfe7b9c1ce7e6a3148c2b0e3fcb861914ff5542a7dba8cd4bae55d3102a744e7d"
  to: "0xa150ff19a31e1054f950098869834affe9bc6fdc"
  ok: true
  says: a batch posted to that inbox as blobs
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0xa150ff19a31e1054f950098869834affe9bc6fdc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d13c64be3d3f777073c5272b6f61765c6d48608a"
  says: the inbox runs the implementation at 0xd13c64be
  for: [action, justification]
- id: calldata-path
  selector: "0xd13c64be3d3f777073c5272b6f61765c6d48608a"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation also takes a batch as calldata, which does not stop a blob batch"
  for: [notes]
- id: blob-gate
  source: "0xd13c64be3d3f777073c5272b6f61765c6d48608a"
  file: src/bridge/SequencerInbox.sol
  line: 415
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "the same inbox code takes a batch as blobs from any batch poster"
  for: [what, justification, action, notes]
- id: blob-switch
  source: "0xd13c64be3d3f777073c5272b6f61765c6d48608a"
  file: src/bridge/SequencerInbox.sol
  line: 126
  has: "bool internal immutable hostChainIsArbitrum"
  says: "the only switch that refuses blobs is fixed in the code: no setter changes it"
  for: [justification, action, notes]
- id: remove-poster
  source: "0xd13c64be3d3f777073c5272b6f61765c6d48608a"
  file: src/bridge/SequencerInbox.sol
  line: 742
  has: "function setIsBatchPoster("
  says: "a batch poster can be removed, which stops its calldata batches too"
  for: [notes]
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
  claims: "9034ad59438052a18304b136bb313c83d868a0c35bb83dbcaf095bea2d6622b1"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the inbox takes a blob batch from any batch poster, the only switch that refuses blobs is an immutable, and removing the poster stops calldata batches too, so ending the blob path takes the rollup owner's upgrade. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "80a87446338f34df7193bf29b20e4a01083f329ef4900b33f17dcb518ffe0768"
related: []
---

## What happens

This prover settles steps of Arbitrum-stack fraud proofs. It accepts a 32-byte blob word once the KZG precompile accepts its proof, so the setup's secret opens a posted blob to any value. Switching to calldata doesn't end this: a stolen batch poster's key can still add a blob.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x8c65b044283d6423e9a4359ad79d711f9930f948) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0xa150ff19a31e1054f950098869834affe9bc6fdc) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts batches as blobs](https://etherscan.io/tx/0xfe7b9c1ce7e6a3148c2b0e3fcb861914ff5542a7dba8cd4bae55d3102a744e7d), from an authorized batch poster.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 235), and the value claimed at z (line 237) is written into machine memory once precompile 0x0a accepts the proof (line 199). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. 3 rollups' inboxes reach it: inbox 0xa150ff19, rollup 0x2d16b1ca, challenge manager 0x7e86f376, entry 0x7811670b. Other inboxes on it: 0x2e1d9bf1 (calldata) and 0xdf41d94e, which stopped in block 25,654,467. The inbox 0xa150ff19 took 1,455 blob batches from block 25,000,000. Guards: a forger who needs a new blob needs a batch poster's key (SequencerInbox line 415); the validators are whitelisted, so one of their keys too. No setting refuses only blobs: the owner's setters (lines 733-790) cover time limits, posters, keysets, sequencers and the poster manager; the switch for blobs, hostChainIsArbitrum (line 126), is immutable; setIsBatchPoster(poster, false) stops calldata too.

### Checks

- eth_getCode at block 26,588,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x8c65b044283d6423e9a4359ad79d711f9930f948: verified, name OneStepProverHostIo
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Second reading: the cited batch is type 3 with 2 blobs, from 0xbe7f4edb..., an authorized poster; validatorWhitelistDisabled() on the rollup reads false.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest sequencer doesn't stop a blob from a stolen batch poster's key, and no setting refuses only blobs, so the fix is an upgrade by the rollup's owner.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).
- 2026-12-09: second reading: confirmed the source and chain-of-calls checks and the blob batch; rated LOW, because the sequencer could switch to calldata.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): calldata is not a fix. The batch poster's key is named as a guard; the inbox's setters were read, and none refuses only blobs.
