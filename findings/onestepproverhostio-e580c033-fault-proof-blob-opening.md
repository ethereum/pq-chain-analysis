---
id: onestepproverhostio-e580c033-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: confirmed
severity: LOW
justification: "The chain has stopped; one Safe ends the path with a setting, removing the poster, and withdrawals still settle."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe580c0338fc26ffc71c376cae6b82f9de6e06289"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe580c0338fc26ffc71c376cae6b82f9de6e06289#code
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
action: "Remove the chain's idle batch poster with setIsBatchPoster, so that nobody can add a blob batch."
evidence_level: source
primitive: kzg
checks:
- id: "kzg-call"
  source: "0xe580c0338fc26ffc71c376cae6b82f9de6e06289"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: "a blob word is accepted once the point-evaluation precompile accepts its KZG proof"
  for: [what, evidence-1]
- id: "fixed-z"
  source: "0xe580c0338fc26ffc71c376cae6b82f9de6e06289"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 235
  has: "require(bytes32(kzgProof[32:64]) == bytes32(z), \"KZG_PROOF_WRONG_Z\");"
  says: "the evaluation point is fixed by the requested offset"
  for: [notes]
- id: "extracted"
  source: "0xe580c0338fc26ffc71c376cae6b82f9de6e06289"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: "the value the proof claims at that point becomes the answer"
  for: [what, evidence-1]
- id: "entry-hostio"
  call: "0xd534457d005a895072e54b84dc51baa5b11a44ac"
  fn: "proverHostIo()(address)"
  is: "0xe580c0338fc26ffc71c376cae6b82f9de6e06289"
  says: "the one-step-proof entry 0xd534457d uses this contract as its HostIo prover"
  for: [what, evidence-2]
- id: "cm-entry"
  call: "0xe8acc0e28a82a26d498f2c66b64c56b9ef996c2e"
  fn: "osp()(address)"
  is: "0xd534457d005a895072e54b84dc51baa5b11a44ac"
  says: "the challenge manager 0xe8acc0e2 uses that entry"
  for: [what, evidence-2]
- id: "rollup-cm"
  call: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  fn: "challengeManager()(address)"
  is: "0xe8acc0e28a82a26d498f2c66b64c56b9ef996c2e"
  says: "the rollup 0x8f98f9ae uses that challenge manager"
  for: [what, evidence-2]
- id: "rollup-chain"
  call: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  fn: "chainId()(uint256)"
  is: 2911
  says: "the rollup is chain 2911's"
  for: [what, evidence-2, notes]
- id: "bridge-rollup"
  call: "0x73c6af7029e714dff1f1554f88b79b335011da68"
  fn: "rollup()(address)"
  is: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  says: "the bridge 0x73c6af70 trusts that rollup"
  for: [what, evidence-2, notes]
- id: "bridge-native"
  call: "0x73c6af7029e714dff1f1554f88b79b335011da68"
  fn: "nativeToken()(address)"
  is: "0xccccb68e1a848cbdb5b60a974e07aae143ed40c3"
  says: "the bridge's native token is 0xccccb68e"
  for: [notes]
- id: "native-symbol"
  call: "0xccccb68e1a848cbdb5b60a974e07aae143ed40c3"
  fn: "symbol()(string)"
  is: "TOPIA"
  says: "that token is TOPIA"
  for: [notes]
- id: "holdings"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc00000000000000000000000073c6af7029e714dff1f1554f88b79b335011da6800000000000000000000000000000000000000000000000000000000000000000000000000000000ccccb68e1a848cbdb5b60a974e07aae143ed40c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a0823100000000000000000000000073c6af7029e714dff1f1554f88b79b335011da6800000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000010b47eee5483b90000"
  says: "the bridge holds no ETH and 308.1540 TOPIA"
  for: [notes]
- id: "inbox-rollup"
  call: "0xaf5800adf22301968613c37da9c3c2a486ea915a"
  fn: "rollup()(address)"
  is: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  says: "the sequencer inbox 0xaf5800ad belongs to that rollup"
  for: [evidence-3, notes]
- id: "batch"
  tx: "0x8343a2e0d94367b94baf757c870f044b1d749bfd67d0d0ce3d4c57e563a35a9f"
  to: "0xaf5800adf22301968613c37da9c3c2a486ea915a"
  ok: true
  says: "its last batch, at block 23,992,948, posted as calldata"
  for: [evidence-3, notes]
- id: "whitelist-off"
  call: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  fn: "validatorWhitelistDisabled()(bool)"
  is: true
  says: "the validator whitelist is off: a staker need not be listed to assert or dispute"
  for: [notes]
- id: "rollup-paused"
  call: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  fn: "paused()(bool)"
  is: false
  says: "the rollup is not paused"
  for: [what, notes]
- id: "rollup-owner"
  call: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  fn: "owner()(address)"
  is: "0x88d3f3f43ecd46635bd9f546be7c4d52ebc20881"
  says: "the rollup's owner is 0x88d3f3f4"
  for: [notes]
- id: "inbox-impl"
  storage: "0xaf5800adf22301968613c37da9c3c2a486ea915a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000fdb1487798e3104ac23c885f9bc94b98102ff0bd"
  says: "the inbox runs the implementation 0xfdb14877"
  for: [justification, action, notes]
- id: "remove-poster"
  call: "0x88d3f3f43ecd46635bd9f546be7c4d52ebc20881"
  data: "0xbca8c7b5000000000000000000000000af5800adf22301968613c37da9c3c2a486ea915a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000446e7df3e7000000000000000000000000c1d59449a546ba80d332de629724df8e9a9e9584000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x798fa726f0b4df564681446d051b344e3fe4a6ca"
  is: "0x"
  says: "one Safe can remove the batch poster through the rollup's owner contract"
  for: [justification, action, notes]
- id: "poster-listed"
  call: "0xaf5800adf22301968613c37da9c3c2a486ea915a"
  fn: "isBatchPoster(address)(bool)"
  args: ["0xc1d59449a546ba80d332de629724df8e9a9e9584"]
  is: true
  says: "the account that sent the last batch is still a batch poster"
  for: [justification, action, notes]
- id: "safe"
  call: "0x798fa726f0b4df564681446d051b344e3fe4a6ca"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that Safe needs 4 signatures"
  for: [notes]
- id: "nothing-pending"
  call: "0x8f98f9ae2f2836ed3a628c23311ad9976b9fbf1b"
  fn: "latestConfirmed()(uint64)"
  is: 2757
  says: "the last assertion made, 2757, is confirmed: none waits"
  for: [justification, notes]
- id: "blob-switch"
  source: "0xfdb1487798e3104ac23c885f9bc94b98102ff0bd"
  file: "src/bridge/SequencerInbox.sol"
  line: 458
  has: "if (hostChainIsArbitrum) revert DataBlobsNotSupported();"
  says: "the inbox refuses blob batches only when its host chain is Arbitrum"
  for: [justification, action, notes]
- id: "blob-switch-immutable"
  source: "0xfdb1487798e3104ac23c885f9bc94b98102ff0bd"
  file: "src/bridge/SequencerInbox.sol"
  line: 126
  has: "bool internal immutable hostChainIsArbitrum = ArbitrumChecker.runningOnArbitrum();"
  says: "that switch is fixed in the code: no setting changes it"
  for: [justification, action, notes]
- id: "poster-gate"
  source: "0xfdb1487798e3104ac23c885f9bc94b98102ff0bd"
  file: "src/bridge/SequencerInbox.sol"
  line: 415
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "only a batch poster adds a blob batch"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: KZG word accepted at lines 199-237; chain 2911 stopped posting, nothing pending; the Safe's setIsBatchPoster passes, and I simulated a forced-in message asserted and confirmed without the poster: LOW"
  claims: "5b38670959eaaaa154d42a7dea5a179ffc2a27c56daab2674509d0fc5c0d21de"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KZG word accepted at lines 199-237; chain 2911 stopped posting, nothing pending; the Safe's setIsBatchPoster passes, and I simulated a forced-in message asserted and confirmed without the poster; the card says no node is shown to run: LOW"
  claims: "d60c3b0db19a49a14acbb15e32699f7a5177849844efbcd3f829cec1f85a29dd"
related: []
---

## What happens

This prover settles single steps of Arbitrum-stack fraud proofs. It accepts a word of an L1 blob once the KZG precompile accepts its proof, so the setup's secret opens a blob to any value. Chain 2911, which no longer posts, relies on it; a stolen poster's key can add the blob.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xe580c0338fc26ffc71c376cae6b82f9de6e06289) accept a blob word once precompile 0x0a accepts its KZG proof.
- Chain 2911's [bridge](https://etherscan.io/address/0x73c6af7029e714dff1f1554f88b79b335011da68) trusts a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain's [last batch](https://etherscan.io/tx/0x8343a2e0d94367b94baf757c870f044b1d749bfd67d0d0ce3d4c57e563a35a9f), at block 23,992,948, was posted as calldata.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, z is fixed by the requested offset (line 235), and the value claimed at z (line 237) enters machine memory once precompile 0x0a accepts the proof (line 199). The setup's secret opens a blob commitment at that z to any value. Chain 2911: inbox 0xaf5800ad, rollup 0x8f98f9ae, challenge manager 0xe8acc0e2, entry 0xd534457d, bridge 0x73c6af70. The rollup is not paused; its owner 0x88d3f3f4 acts for one Safe, 0x798fa726 (4 of 6). The validator whitelist is off. A forged opening needs a blob batch, which only a batch poster adds; the inbox has posted only calldata. The bridge holds no ETH and 308.1540 TOPIA, its native token, which has no price.

### Checks

- eth_getCode at block 26,700,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xe580c0338fc26ffc71c376cae6b82f9de6e06289: verified, name OneStepProverHostIo
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Found as a copy of 0xaf3d2a6b's code (init_code_hash), walked at block 26,700,000 from entry to challenge manager to rollup, which the bridge's rollup() names.
- Batches: the inbox's SequencerBatchDelivered logs show only calldata (data-location byte 0) after its first batch (1, the separate-event kind); none since block 23,992,948.
- Value: the prover holds $0; the bridge's ETH and native token are read in holdings.
- Rating: LOW (the owner's blob-path rule, 2026-12-26; the lead's test for stopped chains, #209, 2026-12-25). The chain has posted no batch since block 23,992,948 and none of its 2,757 assertions waits. Simulated at the block: the owner removes the poster; a user's message is forced in after the delay, asserted by a new validator and confirmed 45,818 blocks later with its send root in the outbox; a blob from the old poster is refused. The state root in the run was made up: it shows that the contracts let a withdrawal root through, not that anyone runs a node for this chain.
- No token has ever entered the chain's three token gateways (0x9e795a6b, 0xa3ce2558, 0x86b6e73a).

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5394 (lead, 21:27: file the live copies), as a candidate, MEDIUM by the 19:48 ruling on #5409.
- 2026-12-26: confirmed for #5490 by a second reader; MEDIUM to LOW: one setting ends the path on a stopped chain, run at the block.
