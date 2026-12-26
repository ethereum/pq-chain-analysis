---
id: onestepproverhostio-6d25e739-fault-proof-blob-opening
format: 2
title: EigenDA-Arbitrum chain disputes rest on KZG openings a forger could fake
status: confirmed
severity: MEDIUM
justification: "Calldata is no fix: a stolen batch poster's key can still post a blob. Only the owner's upgrade ends the path."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x6d25e739016f42b70885e63629c7356c2e29a2d7"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d25e739016f42b70885e63629c7356c2e29a2d7#code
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
action: "Upgrade the inbox and the prover so that no blob or EigenDA opening settles a step, and let disputes over earlier blobs close."
evidence_level: source
primitive: kzg
checks:
- id: kzg-call
  source: "0x6d25e739016f42b70885e63629c7356c2e29a2d7"
  file: src/osp/OneStepProverHostIo.sol
  line: 288
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0x6d25e739016f42b70885e63629c7356c2e29a2d7"
  file: src/osp/OneStepProverHostIo.sol
  line: 324
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0x6d25e739016f42b70885e63629c7356c2e29a2d7"
  file: src/osp/OneStepProverHostIo.sol
  line: 326
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: eigenda-kzg
  source: "0x6d25e739016f42b70885e63629c7356c2e29a2d7"
  file: src/osp/OneStepProverHostIo.sol
  line: 382
  has: "VerifyKzgProofWithG1Equivalence("
  says: EigenDA preimages are opened with a BN254 KZG pairing check in the contract's own code
  for: [what, notes]
- id: eigenda-extracted
  source: "0x6d25e739016f42b70885e63629c7356c2e29a2d7"
  file: src/osp/OneStepProverHostIo.sol
  line: 415
  has: "extracted = kzgProof[32:64];"
  says: the value that EigenDA opening claims becomes the answer
  for: [what]
- id: entry-hostio
  call: "0xa8aa9784fa7ec40dc81d298130746c2fa4785ec8"
  fn: proverHostIo()(address)
  is: "0x6d25e739016f42b70885e63629c7356c2e29a2d7"
  says: the one-step-proof entry 0xa8aa9784 uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0xabf2988264170a7f94e6fa76eca5965b906e229d"
  fn: osp()(address)
  is: "0xa8aa9784fa7ec40dc81d298130746c2fa4785ec8"
  says: the challenge manager 0xabf29882 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x451bd7813909b899da6ebec55e8ff823c057e14a"
  fn: challengeManager()(address)
  is: "0xabf2988264170a7f94e6fa76eca5965b906e229d"
  says: the rollup 0x451bd781 uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0x12ad349e5d72b582856290736e0f13fe5fa57aa4"
  fn: rollup()(address)
  is: "0x451bd7813909b899da6ebec55e8ff823c057e14a"
  says: the sequencer inbox 0x12ad349e belongs to that rollup
  for: [evidence-2, evidence-3]
- id: whitelist
  call: "0x451bd7813909b899da6ebec55e8ff823c057e14a"
  fn: validatorWhitelistDisabled()(bool)
  is: true
  says: "the rollup's validator whitelist is disabled: anyone can post and confirm assertions"
  for: [notes]
- id: batch-poster
  call: "0x12ad349e5d72b582856290736e0f13fe5fa57aa4"
  fn: "isBatchPoster(address)(bool)"
  args: ["0x54dd1659c232dec31386c52507982a4983d9bcb8"]
  is: true
  says: the sender of the cited blob batch is an authorized batch poster
  for: [evidence-3, notes]
- id: batch
  tx: "0x7810e5cf77b67905f5d9e4383766a544e0cb0814c7bdf4b0f262982fa3a0e0d5"
  to: "0x12ad349e5d72b582856290736e0f13fe5fa57aa4"
  ok: true
  says: a batch posted to that inbox as blobs
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0x12ad349e5d72b582856290736e0f13fe5fa57aa4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000f3dacb6e4d53b21dbeea21dc76378bf84cd92e18"
  says: the inbox runs the implementation at 0xf3dacb6e
  for: [action, justification]
- id: calldata-path
  selector: "0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation also takes a batch as calldata, which does not stop a blob batch"
  for: [notes]
- id: blob-gate
  source: "0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18"
  file: src/bridge/SequencerInbox.sol
  line: 427
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "the same inbox code takes a batch as blobs from any batch poster"
  for: [what, justification, action, notes]
- id: blob-switch
  source: "0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18"
  file: src/bridge/SequencerInbox.sol
  line: 128
  has: "bool internal immutable hostChainIsArbitrum"
  says: "the only switch that refuses blobs is fixed in the code: no setter changes it"
  for: [justification, action, notes]
- id: remove-poster
  source: "0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18"
  file: src/bridge/SequencerInbox.sol
  line: 869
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
  claims: "f891f6ece0647721ced5d3ef4e747b38cf5430acbdce349073a1c3ccf5217d80"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the inbox takes a blob batch from any batch poster, the only switch that refuses blobs is an immutable, and removing the poster stops calldata batches too, so ending the blob path takes the rollup owner's upgrade. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "3e42b6d85658262f61c4d851c8bfc3006ec83dafa1d0105eb4f30b3d0733333f"
related: []
---

## What happens

This prover settles steps of an EigenDA-based Arbitrum-stack chain's fraud proofs. A blob or EigenDA word is accepted once a KZG opening verifies, so the setup's secret opens it to any value. Switching to calldata doesn't end this: a stolen batch poster's key can still add a blob.

## Evidence

- Lines 288-326 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x6d25e739016f42b70885e63629c7356c2e29a2d7) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0x12ad349e5d72b582856290736e0f13fe5fa57aa4) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts batches as blobs](https://etherscan.io/tx/0x7810e5cf77b67905f5d9e4383766a544e0cb0814c7bdf4b0f262982fa3a0e0d5), from an authorized batch poster.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 324), and the value claimed at z (line 326) is written into machine memory once precompile 0x0a accepts the proof (line 288). For argumentData 3 the contract opens an EigenDA blob commitment with its own BN254 KZG pairing check (VerifyKzgProofWithG1Equivalence, lines 76-112, called at line 382) and uses the claimed value (line 415). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. one rollup's inbox reaches it: inbox 0x12ad349e, rollup 0x451bd781, challenge manager 0xabf29882, entry 0xa8aa9784. Guards: a forger who needs a new blob needs a batch poster's key (SequencerInbox line 427); anyone may validate. No setting refuses only blobs: the owner's setters (lines 860-922) cover time limits, posters, keysets, sequencers and the poster manager, and the EigenDA certificate verifier; the switch for blobs, hostChainIsArbitrum (line 128), is immutable; setIsBatchPoster(poster, false) stops calldata too.

### Checks

- eth_getCode at block 26,588,000: 19,342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x6d25e739016f42b70885e63629c7356c2e29a2d7: verified, name OneStepProverHostIo
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Second reading: the cited batch is type 3 with 1 blob, from 0x54dd1659..., an authorized poster; validatorWhitelistDisabled() on the rollup reads true.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest sequencer doesn't stop a blob from a stolen batch poster's key, and no setting refuses only blobs, so the fix is an upgrade by the rollup's owner.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).
- 2026-12-09: second reading: confirmed the source and chain-of-calls checks and the blob batch; rated LOW, because the sequencer could switch to calldata.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): calldata is not a fix. The batch poster's key is named as a guard; the inbox's setters were read, and none refuses only blobs.
