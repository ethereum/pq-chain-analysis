---
id: onestepproverhostio-251e34e4-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "No inbox setting refuses blob batches; ending the forged-opening path takes an upgrade by the chain's administration."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x251e34e4644d06b319ad39c602b857e47cca13c3"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x251e34e4644d06b319ad39c602b857e47cca13c3#code
  proxy_of:
  copies: 14
  family: '0x7b578a9513f284c2f491b9133b3ebaa050e80781217a472ffdc41fa2d378201d'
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
action: Upgrade the challenge manager's prover or the inbox so that no KZG blob opening decides a dispute before KZG can be broken.
evidence_level: source
primitive: kzg
checks:
- id: "kzg-call"
  source: "0x251e34e4644d06b319ad39c602b857e47cca13c3"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: "a blob word is accepted once the point-evaluation precompile accepts its KZG proof"
  for: [what, evidence-1]
- id: "fixed-z"
  source: "0x251e34e4644d06b319ad39c602b857e47cca13c3"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 235
  has: "require(bytes32(kzgProof[32:64]) == bytes32(z), \"KZG_PROOF_WRONG_Z\");"
  says: "the evaluation point is fixed by the requested offset"
  for: [notes]
- id: "extracted"
  source: "0x251e34e4644d06b319ad39c602b857e47cca13c3"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: "the value the proof claims at that point becomes the answer"
  for: [what, evidence-1]
- id: "entry-hostio"
  call: "0x1f58949ab4c6a65c4055f45fdf9297c5f216cd95"
  fn: "proverHostIo()(address)"
  is: "0x251e34e4644d06b319ad39c602b857e47cca13c3"
  says: "the one-step-proof entry 0x1f58949a uses this contract as its HostIo prover"
  for: [what, evidence-2]
- id: "cm-entry"
  call: "0x893057442a952e3254ca53d007ad6bbb502f557e"
  fn: "osp()(address)"
  is: "0x1f58949ab4c6a65c4055f45fdf9297c5f216cd95"
  says: "the challenge manager 0x89305744 uses that entry"
  for: [what, evidence-2]
- id: "rollup-cm"
  call: "0x890025891508a463a636f81d2f532a97210240de"
  fn: "challengeManager()(address)"
  is: "0x893057442a952e3254ca53d007ad6bbb502f557e"
  says: "the rollup 0x89002589 uses that challenge manager"
  for: [what, evidence-2]
- id: "rollup-chain"
  call: "0x890025891508a463a636f81d2f532a97210240de"
  fn: "chainId()(uint256)"
  is: 2026
  says: "the rollup is chain 2026's"
  for: [what, evidence-2, notes]
- id: "bridge-rollup"
  call: "0x6b595398152999bbc759d5d8ed8169793f915488"
  fn: "rollup()(address)"
  is: "0x890025891508a463a636f81d2f532a97210240de"
  says: "the bridge 0x6b595398 trusts that rollup"
  for: [what, evidence-2, notes]
- id: "bridge-native"
  call: "0x6b595398152999bbc759d5d8ed8169793f915488"
  fn: "nativeToken()(address)"
  is: "0xcd0aa40948c662dedd9f157085fd6369a255f2f7"
  says: "the bridge's native token is 0xcd0aa409"
  for: [notes]
- id: "native-symbol"
  call: "0xcd0aa40948c662dedd9f157085fd6369a255f2f7"
  fn: "symbol()(string)"
  is: "ewEth"
  says: "that token is ewEth"
  for: [notes]
- id: "holdings"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc0000000000000000000000006b595398152999bbc759d5d8ed8169793f91548800000000000000000000000000000000000000000000000000000000000000000000000000000000cd0aa40948c662dedd9f157085fd6369a255f2f700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a082310000000000000000000000006b595398152999bbc759d5d8ed8169793f91548800000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000007fc58ea6fd0014c2"
  says: "the bridge holds no ETH and 9.2069 ewEth"
  for: [notes]
- id: "inbox-rollup"
  call: "0xffbf2b49524e09b1f1fbca707b830e79c68c2086"
  fn: "rollup()(address)"
  is: "0x890025891508a463a636f81d2f532a97210240de"
  says: "the sequencer inbox 0xffbf2b49 belongs to that rollup"
  for: [evidence-3, notes]
- id: "batch"
  tx: "0x9360f293ea2ce3d87a2960fdfebdeb453e2f9cc30be770d9fe7db4504623b27c"
  to: "0xffbf2b49524e09b1f1fbca707b830e79c68c2086"
  ok: true
  says: "its last batch, at block 23,301,655, posted as calldata"
  for: [evidence-3, notes]
- id: "whitelist-off"
  call: "0x890025891508a463a636f81d2f532a97210240de"
  fn: "validatorWhitelistDisabled()(bool)"
  is: true
  says: "the validator whitelist is off: a staker need not be listed to assert or dispute"
  for: [notes]
- id: "rollup-paused"
  call: "0x890025891508a463a636f81d2f532a97210240de"
  fn: "paused()(bool)"
  is: true
  says: "the rollup is paused"
  for: [what, notes]
- id: "rollup-owner"
  call: "0x890025891508a463a636f81d2f532a97210240de"
  fn: "owner()(address)"
  is: "0xc213d433802ea473e23623476b26fb12e9b4efe6"
  says: "the rollup's owner is 0xc213d433"
  for: [notes]
- id: "inbox-impl"
  storage: "0xffbf2b49524e09b1f1fbca707b830e79c68c2086"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000087ca4b22a63c546eb998c26ebec0afe2821fc03c"
  says: "the inbox runs the implementation 0x87ca4b22"
  for: [justification, action, notes]
- id: "blob-switch"
  source: "0x87ca4b22a63c546eb998c26ebec0afe2821fc03c"
  file: "src/bridge/SequencerInbox.sol"
  line: 458
  has: "if (hostChainIsArbitrum) revert DataBlobsNotSupported();"
  says: "the inbox refuses blob batches only when its host chain is Arbitrum"
  for: [justification, action, notes]
- id: "blob-switch-immutable"
  source: "0x87ca4b22a63c546eb998c26ebec0afe2821fc03c"
  file: "src/bridge/SequencerInbox.sol"
  line: 126
  has: "bool internal immutable hostChainIsArbitrum = ArbitrumChecker.runningOnArbitrum();"
  says: "that switch is fixed in the code: no setting changes it"
  for: [justification, action, notes]
- id: "nodes-created"
  call: "0x890025891508a463a636f81d2f532a97210240de"
  fn: "latestNodeCreated()(uint64)"
  is: 230
  says: "230 assertions exist"
  for: [notes]
- id: "nodes-confirmed"
  call: "0x890025891508a463a636f81d2f532a97210240de"
  fn: "latestConfirmed()(uint64)"
  is: 227
  says: "227 are confirmed: three wait"
  for: [notes]
- id: "poster-gate"
  source: "0x87ca4b22a63c546eb998c26ebec0afe2821fc03c"
  file: "src/bridge/SequencerInbox.sol"
  line: 415
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "only a batch poster adds a blob batch"
  for: [what, notes]
- id: "rollup-user-logic"
  storage: "0x890025891508a463a636f81d2f532a97210240de"
  slot: "0x2b1dbce74324248c222f0ec2d5ed7bd323cfc425b336f0253c5ccfda7265546d"
  is: "0x0000000000000000000000004944f77757ae7050a7ef843faca82fc449ab5901"
  says: "the rollup's user logic runs at 0x4944f777"
  for: [notes]
- id: "assert-paused"
  source: "0x4944f77757ae7050a7ef843faca82fc449ab5901"
  file: "src/rollup/RollupUserLogic.sol"
  line: 226
  has: ") public onlyValidator whenNotPaused {"
  says: "a new assertion waits while the rollup is paused"
  for: [what, notes]
- id: "dispute-paused"
  source: "0x4944f77757ae7050a7ef843faca82fc449ab5901"
  file: "src/rollup/RollupUserLogic.sol"
  line: 324
  has: ") external onlyValidator whenNotPaused {"
  says: "so does a new dispute"
  for: [notes]
- id: "confirm-paused"
  source: "0x4944f77757ae7050a7ef843faca82fc449ab5901"
  file: "src/rollup/RollupUserLogic.sol"
  line: 123
  has: ") internal whenNotPaused {"
  says: "and a confirmation"
  for: [notes]
sources:
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KZG word accepted at lines 199-237; the inbox refuses blobs only on an immutable; chain 2026's rollup is paused with three assertions waiting, so removing the poster alone does not settle withdrawals: MEDIUM"
  claims: "162b181db12aa68769fc1e742d2be3c089eed70de964a790a995974bd1a05b42"
related: []
---

## What happens

This prover settles single steps of Arbitrum-stack fraud proofs. It accepts a word of an L1 blob once the KZG precompile accepts its proof, so the setup's secret opens a blob to any value. Chain 2026's rollup, paused, relies on it; unpaused, a poster's key adds the blob.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x251e34e4644d06b319ad39c602b857e47cca13c3) accept a blob word once precompile 0x0a accepts its KZG proof.
- Chain 2026's [bridge](https://etherscan.io/address/0x6b595398152999bbc759d5d8ed8169793f915488) trusts a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain's [last batch](https://etherscan.io/tx/0x9360f293ea2ce3d87a2960fdfebdeb453e2f9cc30be770d9fe7db4504623b27c), at block 23,301,655, was posted as calldata.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, z is fixed by the requested offset (line 235), and the value claimed at z (line 237) enters machine memory once precompile 0x0a accepts the proof (line 199). The setup's secret opens a blob commitment at that z to any value. Chain 2026: inbox 0xffbf2b49, rollup 0x89002589, challenge manager 0x89305744, entry 0x1f58949a, bridge 0x6b595398. The rollup is paused: assertions, disputes and confirmations wait for its owner 0xc213d433 to unpause it; 230 assertions exist and 227 are confirmed. The validator whitelist is off. A forged opening needs a blob batch, which only a batch poster adds; the inbox has posted only calldata. The bridge holds no ETH and 9.2069 ewEth, its native token, which has no price.

### Checks

- eth_getCode at block 26,700,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x251e34e4644d06b319ad39c602b857e47cca13c3: verified, name OneStepProverHostIo
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Found as a copy of 0xaf3d2a6b's code (init_code_hash), walked at block 26,700,000 from entry to challenge manager to rollup, which the bridge's rollup() names.
- Batches: the inbox's SequencerBatchDelivered logs show only calldata (data-location byte 0) after its first batch (1, the separate-event kind); none since block 23,301,655.
- Value: the prover holds $0; the bridge's ETH and native token are read in holdings.
- Rating: MEDIUM (the owner's blob-path rule, 2026-12-26). The inbox refuses blobs only on an immutable switch, so the fix is an upgrade. Removing the idle poster isn't enough: the rollup is paused with three assertions waiting, so withdrawals would not settle.
- The chain's token gateway 0x6a1b2ea2 holds 0.02002 USDLR, unpriced; the other two have received no token.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5394 (lead, 21:27: file the live copies), as a candidate, MEDIUM by the 19:48 ruling on #5409.
- 2026-12-26: confirmed for #5490 by a second reader: the walk, the batches and the gateways re-read; MEDIUM kept.
