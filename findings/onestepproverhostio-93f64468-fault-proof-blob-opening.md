---
id: onestepproverhostio-93f64468-fault-proof-blob-opening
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
  address: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x93f64468ff52ba8b92ca574284e960ee8e4ecd76#code
  proxy_of:
  copies: 14
  family: '0x7b578a9513f284c2f491b9133b3ebaa050e80781217a472ffdc41fa2d378201d'
  upgradeable:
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
  source: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  file: src/osp/OneStepProverHostIo.sol
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  file: src/osp/OneStepProverHostIo.sol
  line: 235
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  file: src/osp/OneStepProverHostIo.sol
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x922597a6c219d65a3b96e647644a0412056611b3"
  fn: proverHostIo()(address)
  is: "0x93f64468ff52ba8b92ca574284e960ee8e4ecd76"
  says: the one-step-proof entry 0x922597a6 uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0x19a6ffc45dde55d93c99114ddc3b277025e5fdf3"
  fn: osp()(address)
  is: "0x922597a6c219d65a3b96e647644a0412056611b3"
  says: the challenge manager 0x19a6ffc4 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x6fa8b24c85409a4fcb541c9964766862aa007f39"
  fn: challengeManager()(address)
  is: "0x19a6ffc45dde55d93c99114ddc3b277025e5fdf3"
  says: the rollup 0x6fa8b24c uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0xb7d188eb30e7984f93bec34ee8b45a148bd594c6"
  fn: rollup()(address)
  is: "0x6fa8b24c85409a4fcb541c9964766862aa007f39"
  says: the sequencer inbox 0xb7d188eb belongs to that rollup
  for: [evidence-2, evidence-3]
- id: whitelist
  call: "0x6fa8b24c85409a4fcb541c9964766862aa007f39"
  fn: validatorWhitelistDisabled()(bool)
  is: false
  says: "the rollup's validator whitelist is not disabled: only whitelisted validators can play a dispute"
  for: [notes]
- id: bridge
  call: "0x6fa8b24c85409a4fcb541c9964766862aa007f39"
  fn: bridge()(address)
  is: "0x69ab55146bc52a0b31f74dbdc527b8b7e9c7c27c"
  says: the rollup names its bridge
  for: [what, notes]
- id: bridge-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x69ab55146bc52a0b31f74dbdc527b8b7e9c7c27c"]
  is: 115346244524431328292
  says: the bridge holds 115.346244524431328292 ETH at the block (Multicall3, not this prover's own balance)
  for: [notes]
- id: batch
  tx: "0x89c4ad54077834164a850f77dee71564166ed3a8e779747984f20dc23e8afb94"
  to: "0xb7d188eb30e7984f93bec34ee8b45a148bd594c6"
  ok: true
  says: a batch posted to that inbox as calldata, through addSequencerL2BatchFromOrigin
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0xb7d188eb30e7984f93bec34ee8b45a148bd594c6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000004642231e4b36e7468efa3754aee8e9fdf9ad86f8"
  says: the inbox runs the implementation at 0x4642231e
  for: [action, justification]
- id: calldata-path
  selector: "0x4642231e4b36e7468efa3754aee8e9fdf9ad86f8"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation also takes a batch as calldata, which does not stop a blob batch"
  for: [notes]
- id: blob-gate
  source: "0x4642231e4b36e7468efa3754aee8e9fdf9ad86f8"
  file: src/bridge/SequencerInbox.sol
  line: 415
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "the same inbox code takes a batch as blobs from any batch poster"
  for: [what, justification, action, notes]
- id: blob-switch
  source: "0x4642231e4b36e7468efa3754aee8e9fdf9ad86f8"
  file: src/bridge/SequencerInbox.sol
  line: 126
  has: "bool internal immutable hostChainIsArbitrum"
  says: "the only switch that refuses blobs is fixed in the code: no setter changes it"
  for: [justification, action, notes]
- id: remove-poster
  source: "0x4642231e4b36e7468efa3754aee8e9fdf9ad86f8"
  file: src/bridge/SequencerInbox.sol
  line: 742
  has: "function setIsBatchPoster("
  says: "a batch poster can be removed, which stops its calldata batches too"
  for: [notes]
- id: batch-poster
  call: "0xb7d188eb30e7984f93bec34ee8b45a148bd594c6"
  fn: "isBatchPoster(address)(bool)"
  args: ["0x58480e2a163ba83282a11231134263bc1d7a79e9"]
  is: true
  says: "the sender of the cited batch is an authorized batch poster"
  for: [what, notes]
- id: poster-key
  code: "0x58480e2a163ba83282a11231134263bc1d7a79e9"
  is: empty
  says: "that poster is an account key, not a contract"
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
  claims: "54c625309e7877713a19d840cf156b62aa117dc439a7a40fc614e470f72e9f86"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 18 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the inbox takes a blob batch from any batch poster, the only switch that refuses blobs is an immutable, and removing the poster stops calldata batches too, so ending the blob path takes the rollup owner's upgrade. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "25ac574910f9a31d12289ac8b24c3af6ce716a780f5dce3134b14665c7cd57c2"
related: []
---

## What happens

This prover settles steps of Arbitrum-stack fraud proofs. It accepts a 32-byte blob word once the KZG precompile accepts its proof, so the setup's secret opens a posted blob to any value. The chain posts calldata, but a stolen batch poster's key can add a blob.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x93f64468ff52ba8b92ca574284e960ee8e4ecd76) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0xb7d188eb30e7984f93bec34ee8b45a148bd594c6) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts batches as calldata](https://etherscan.io/tx/0x89c4ad54077834164a850f77dee71564166ed3a8e779747984f20dc23e8afb94), and none of the batches in the 120,000 blocks checked used a blob.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 235), and the value claimed at z (line 237) is written into machine memory once precompile 0x0a accepts the proof (line 199). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. one rollup's inbox reaches it: inbox 0xb7d188eb, rollup 0x6fa8b24c, challenge manager 0x19a6ffc4, entry 0x922597a6. Its chain posts calldata: no blob batch from block 25,000,000. Guards: a forger who needs a new blob needs a batch poster's key (SequencerInbox line 415); the validators are whitelisted, so one of their keys too. No setting refuses only blobs: the owner's setters (lines 733-790) cover time limits, posters, keysets, sequencers and the poster manager; the switch for blobs, hostChainIsArbitrum (line 126), is immutable; setIsBatchPoster(poster, false) stops calldata too.

### Checks

- eth_getCode at block 26,588,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x93f64468ff52ba8b92ca574284e960ee8e4ecd76: verified, name OneStepProverHostIo
- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Second reading: validatorWhitelistDisabled() on the rollup reads false. The rollup's bridge() 0x69ab5514...c27c holds 115.346244524431328292 ETH at the block (a checked read; not in value.usd). The inbox's SequencerBatchDelivered logs back 120,000 blocks: 98 batches, all calldata.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest sequencer doesn't stop a blob from a stolen batch poster's key, and no setting refuses only blobs, so the fix is an upgrade by the rollup's owner.
- Not read: who runs this chain; other priced tokens or gateways at the bridge (as left in onestepproverhostio-a07cd154).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).
- 2026-12-09: second reading: confirmed the source and chain-of-calls checks and the batch log; rated LOW, because the chain posts no blob.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): calldata is not a fix. The batch poster's key is named as a guard; the inbox's setters were read, and none refuses only blobs.
