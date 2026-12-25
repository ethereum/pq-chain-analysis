---
id: onestepproverhostio-231173cc-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: candidate
severity: LOW
justification: "Its chain has posted only calldata batches; the sequencer's setting already keeps it so, with no contract change."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x231173cc90cb8486a7dbd1733b5105254316d50a"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x231173cc90cb8486a7dbd1733b5105254316d50a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the sequencer posting calldata, not blobs, while the KZG setup is pre-quantum.
evidence_level: source
primitive: kzg
checks:
- id: "kzg-call"
  source: "0x231173cc90cb8486a7dbd1733b5105254316d50a"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: "a blob word is accepted once the point-evaluation precompile accepts its KZG proof"
  for: [what, evidence-1]
- id: "fixed-z"
  source: "0x231173cc90cb8486a7dbd1733b5105254316d50a"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 235
  has: "require(bytes32(kzgProof[32:64]) == bytes32(z), \"KZG_PROOF_WRONG_Z\");"
  says: "the evaluation point is fixed by the requested offset"
  for: [notes]
- id: "extracted"
  source: "0x231173cc90cb8486a7dbd1733b5105254316d50a"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: "the value the proof claims at that point becomes the answer"
  for: [what, evidence-1]
- id: "entry-hostio"
  call: "0x9f403f2054736884518e6d3f510c02f5959bdcc6"
  fn: "proverHostIo()(address)"
  is: "0x231173cc90cb8486a7dbd1733b5105254316d50a"
  says: "the one-step-proof entry 0x9f403f20 uses this contract as its HostIo prover"
  for: [what, evidence-2]
- id: "c98865-cm-entry"
  call: "0xf4209dc69d04db7fe2799fbde4ad8eef20e71910"
  fn: "osp()(address)"
  is: "0x9f403f2054736884518e6d3f510c02f5959bdcc6"
  says: "chain 98865's challenge manager 0xf4209dc6 uses that entry"
  for: [what, evidence-2]
- id: "c98865-rollup-cm"
  call: "0x59ef2fba6ed4366cb1c3f67f232aaf824b536ab9"
  fn: "challengeManager()(address)"
  is: "0xf4209dc69d04db7fe2799fbde4ad8eef20e71910"
  says: "chain 98865's rollup 0x59ef2fba uses that challenge manager"
  for: [what, evidence-2]
- id: "c98865-bridge-rollup"
  call: "0xd53645c6b5e19b3ce2d00ba27d734dcc928fcc54"
  fn: "rollup()(address)"
  is: "0x59ef2fba6ed4366cb1c3f67f232aaf824b536ab9"
  says: "chain 98865's bridge 0xd53645c6 trusts that rollup"
  for: [what, evidence-2]
- id: "c98865-inbox"
  call: "0x3fd761a6efc2137f03f03da3d46933dd2e6ff0bb"
  fn: "rollup()(address)"
  is: "0x59ef2fba6ed4366cb1c3f67f232aaf824b536ab9"
  says: "the sequencer inbox 0x3fd761a6 belongs to that rollup"
  for: [evidence-3, notes]
- id: "c98865-batch"
  tx: "0x40e287d4a6fed6e46330dc27a5e755f67bee74d295e3081989916a3d8da6e2e5"
  to: "0x3fd761a6efc2137f03f03da3d46933dd2e6ff0bb"
  ok: true
  says: "its last batch, at block 23,834,285, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c98865-whitelist"
  call: "0x59ef2fba6ed4366cb1c3f67f232aaf824b536ab9"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c98865-inbox-impl"
  storage: "0x3fd761a6efc2137f03f03da3d46933dd2e6ff0bb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000734b78823c4d979045ec23f38b54a070df7769ff"
  says: "the inbox runs the implementation 0x734b7882"
  for: [action, justification]
- id: "calldata-734b7882"
  selector: "0x734b78823c4d979045ec23f38b54a070df7769ff"
  fn: "addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)"
  says: "that implementation takes a batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
sources:
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This prover settles single steps of Arbitrum-stack fraud proofs. It accepts a word of an L1 blob once the KZG precompile accepts its proof, so the setup's secret opens a posted blob to any value. Chain 98865 relies on it, but has posted only calldata batches: nothing can be taken this way today.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x231173cc90cb8486a7dbd1733b5105254316d50a) accept a blob word once precompile 0x0a accepts its KZG proof.
- Chain 98865's [bridge](https://etherscan.io/address/0xd53645c6b5e19b3ce2d00ba27d734dcc928fcc54) trusts a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain's [last batch](https://etherscan.io/tx/0x40e287d4a6fed6e46330dc27a5e755f67bee74d295e3081989916a3d8da6e2e5), at block 23,834,285, was posted as calldata.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 235), and the value claimed at z (line 237) is written into machine memory once precompile 0x0a accepts the proof (line 199). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. So a forged opening matters only where a disputable batch was posted as blobs. Entry 0x9f403f20 uses this prover; chain 98865: rollup 0x59ef2fba, bridge 0xd53645c6, inbox 0x3fd761a6, last batch at block 23,834,285.

### Checks

- eth_getCode at block 26,700,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x231173cc90cb8486a7dbd1733b5105254316d50a: verified, name OneStepProverHostIo
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Found from the challenge managers whose storage was set to this prover's one-step-proof entry (the history of storage writes), each walked at block 26,700,000 through osp(), proverHostIo(), resultReceiver() and the rollup's bridge; a rollup counts only when its bridge's rollup() names it. Other challenge managers that once used this entry now point elsewhere, or belong to rollups their bridges no longer trust.
- Each inbox's SequencerBatchDelivered logs from block 19,000,000: no blob batch, and no batch on any of them after block 23,834,285.
- Rating: no disputable blob exists, and each chain's sequencer is one known operator whose inbox already takes calldata with no contract change: LOW, as on the other blob-opening cards.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5394 (Group 3), as a candidate, LOW (as onestepproverhostio-0003a96b: no disputable blob, a sequencer setting).
