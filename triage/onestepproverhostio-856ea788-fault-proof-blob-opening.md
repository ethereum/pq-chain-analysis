---
id: onestepproverhostio-856ea788-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: candidate
severity: LOW
justification: "Its two rollups have posted only calldata batches; their sequencers' setting keeps it so, with no contract change."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x856ea788977bc771e8ca87471baec507a0f54771"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x856ea788977bc771e8ca87471baec507a0f54771#code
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
action: Keep both sequencers posting calldata, not blobs, while the KZG setup is pre-quantum.
evidence_level: source
primitive: kzg
checks:
- id: "kzg-call"
  source: "0x856ea788977bc771e8ca87471baec507a0f54771"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 201
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: "a blob word is accepted once the point-evaluation precompile accepts its KZG proof"
  for: [what, evidence-1]
- id: "fixed-z"
  source: "0x856ea788977bc771e8ca87471baec507a0f54771"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 237
  has: "require(bytes32(kzgProof[32:64]) == bytes32(z), \"KZG_PROOF_WRONG_Z\");"
  says: "the evaluation point is fixed by the requested offset"
  for: [notes]
- id: "extracted"
  source: "0x856ea788977bc771e8ca87471baec507a0f54771"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 239
  has: "extracted = kzgProof[64:96];"
  says: "the value the proof claims at that point becomes the answer"
  for: [what, evidence-1]
- id: "entry-hostio"
  call: "0x0537c93da3b1f8a525204165d1d93de0534c262f"
  fn: "proverHostIo()(address)"
  is: "0x856ea788977bc771e8ca87471baec507a0f54771"
  says: "the one-step-proof entry 0x0537c93d uses this contract as its HostIo prover"
  for: [what, evidence-2]
- id: "c432-cm-entry-6e5d"
  call: "0x38a1e52ee01ad54de3b2ce26a5b64920559b07ed"
  fn: "osp()(address)"
  is: "0x0537c93da3b1f8a525204165d1d93de0534c262f"
  says: "chain 432's challenge manager 0x38a1e52e uses that entry"
  for: [what, evidence-2]
- id: "c432-rollup-cm-6e5d"
  call: "0x6e5d05b983c3266988301779597ea46d176132b8"
  fn: "challengeManager()(address)"
  is: "0x38a1e52ee01ad54de3b2ce26a5b64920559b07ed"
  says: "chain 432's rollup 0x6e5d05b9 uses that challenge manager"
  for: [what, evidence-2]
- id: "c432-bridge-rollup-6e5d"
  call: "0xcd521b316f5b01760c85080ff10dd78296eb68cc"
  fn: "rollup()(address)"
  is: "0x6e5d05b983c3266988301779597ea46d176132b8"
  says: "chain 432's bridge 0xcd521b31 trusts that rollup"
  for: [what, evidence-2]
- id: "c432-inbox-6e5d"
  call: "0x910e10d1000a3acedee886e1e03f7663335715d7"
  fn: "rollup()(address)"
  is: "0x6e5d05b983c3266988301779597ea46d176132b8"
  says: "the sequencer inbox 0x910e10d1 belongs to that rollup"
  for: [evidence-3, notes]
- id: "c432-batch-6e5d"
  tx: "0xf6448722f84a7984a75df38ca2948b4f06016c52a2c989f20568fdf9520b0dd3"
  to: "0x910e10d1000a3acedee886e1e03f7663335715d7"
  ok: true
  says: "its last batch, at block 22,745,041, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c432-whitelist-6e5d"
  call: "0x6e5d05b983c3266988301779597ea46d176132b8"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c432-inbox-impl-6e5d"
  storage: "0x910e10d1000a3acedee886e1e03f7663335715d7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000276f99983d028f66cd63d67dcd36805e0d967398"
  says: "the inbox runs the implementation 0x276f9998"
  for: [action, justification]
- id: "calldata-276f9998"
  selector: "0x276f99983d028f66cd63d67dcd36805e0d967398"
  fn: "addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)"
  says: "that implementation takes a batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
- id: "c432-cm-entry-c9e3"
  call: "0xda1a2c83264459701447c99237b094debb90d94d"
  fn: "osp()(address)"
  is: "0x0537c93da3b1f8a525204165d1d93de0534c262f"
  says: "chain 432's challenge manager 0xda1a2c83 uses that entry"
  for: [what, evidence-2]
- id: "c432-rollup-cm-c9e3"
  call: "0xc9e3faa034b02ec43769532fab465aadd063309d"
  fn: "challengeManager()(address)"
  is: "0xda1a2c83264459701447c99237b094debb90d94d"
  says: "chain 432's rollup 0xc9e3faa0 uses that challenge manager"
  for: [what, evidence-2]
- id: "c432-bridge-rollup-c9e3"
  call: "0x17249cb25840c75a75a6591bebc46996c6525759"
  fn: "rollup()(address)"
  is: "0xc9e3faa034b02ec43769532fab465aadd063309d"
  says: "chain 432's bridge 0x17249cb2 trusts that rollup"
  for: [what, evidence-2]
- id: "c432-inbox-c9e3"
  call: "0x0884518b2999428bf3235ac4f2ea6aee7d0a0ba1"
  fn: "rollup()(address)"
  is: "0xc9e3faa034b02ec43769532fab465aadd063309d"
  says: "the sequencer inbox 0x0884518b belongs to that rollup"
  for: [evidence-3, notes]
- id: "c432-batch-c9e3"
  tx: "0xab31ee243f5acf46afdeeabe6a03ae361ea2748f5f7730a97c16029ed0f182b4"
  to: "0x0884518b2999428bf3235ac4f2ea6aee7d0a0ba1"
  ok: true
  says: "its last batch, at block 23,797,991, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c432-whitelist-c9e3"
  call: "0xc9e3faa034b02ec43769532fab465aadd063309d"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c432-inbox-impl-c9e3"
  storage: "0x0884518b2999428bf3235ac4f2ea6aee7d0a0ba1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000276f99983d028f66cd63d67dcd36805e0d967398"
  says: "the inbox runs the implementation 0x276f9998"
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

This prover settles single steps of Arbitrum-stack fraud proofs. It accepts a word of an L1 blob once the KZG precompile accepts its proof, so the setup's secret opens a posted blob to any value. Two rollups of chain 432 rely on it; both posted only calldata: nothing can be taken this way today.

## Evidence

- Lines 201-239 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x856ea788977bc771e8ca87471baec507a0f54771) accept a blob word once precompile 0x0a accepts its KZG proof.
- Chain 432's [bridge](https://etherscan.io/address/0xcd521b316f5b01760c85080ff10dd78296eb68cc) trusts a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain's [last batch](https://etherscan.io/tx/0xf6448722f84a7984a75df38ca2948b4f06016c52a2c989f20568fdf9520b0dd3), at block 22,745,041, was posted as calldata.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 237), and the value claimed at z (line 239) is written into machine memory once precompile 0x0a accepts the proof (line 201). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. So a forged opening matters only where a disputable batch was posted as blobs. Entry 0x0537c93d uses this prover; chain 432: rollup 0x6e5d05b9, bridge 0xcd521b31, inbox 0x910e10d1, last batch at block 22,745,041; chain 432: rollup 0xc9e3faa0, bridge 0x17249cb2, inbox 0x0884518b, last batch at block 23,797,991.

### Checks

- eth_getCode at block 26,700,000: 19,557 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x856ea788977bc771e8ca87471baec507a0f54771: verified, name OneStepProverHostIo
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Found from the challenge managers whose storage was set to this prover's one-step-proof entry (the history of storage writes), each walked at block 26,700,000 through osp(), proverHostIo(), resultReceiver() and the rollup's bridge; a rollup counts only when its bridge's rollup() names it. Other challenge managers that once used this entry now point elsewhere, or belong to rollups their bridges no longer trust.
- Each inbox's SequencerBatchDelivered logs from block 19,000,000: no blob batch, and no batch on any of them after block 23,797,991.
- Rating: no disputable blob exists, and each chain's sequencer is one known operator whose inbox already takes calldata with no contract change: LOW, as on the other blob-opening cards.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5394 (Group 3), as a candidate, LOW (as onestepproverhostio-0003a96b: no disputable blob, a sequencer setting).
