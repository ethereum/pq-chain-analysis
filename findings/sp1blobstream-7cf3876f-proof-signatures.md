---
id: sp1blobstream-7cf3876f-proof-signatures
format: 2
title: Celestia root bridge trusts validator signatures a quantum computer could forge
status: confirmed
severity: LOW
justification: "Only approved relayers bring headers in, and the guardian can name a post-quantum account as one (setRelayerApproval)."
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  name: "SP1Blobstream"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae#code
  proxy_of: "0x46ebfc399d3913bb9b99e73675722417f9c5d416"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8bf34d8df1ef0a8a7f27fc587202848e528018e6"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Approve a post-quantum account as relayer with setRelayerApproval, remove both present ones, and keep the relayer check on."
evidence_level: source
checks:
- id: program-key
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: blobstreamProgramVkey()(bytes32)
  is: '0x00b451fcd696cd0a4025e30bfed96343b1767ac6523a360fee1183f9e2e20745'
  says: the contract pins one program by its key
  for:
  - what
  - notes
- id: verify-proof
  source: '0x46ebfc399d3913bb9b99e73675722417f9c5d416'
  file: src/SP1Blobstream.sol
  line: 160
  has: 'verifier.verifyProof(blobstreamProgramVkey, publicValues, proof);'
  says: commitHeaderRange accepts a header range when the SP1 proof of the pinned program verifies
  for:
  - what
  - evidence-1
- id: guardian-sets-key
  source: '0x46ebfc399d3913bb9b99e73675722417f9c5d416'
  file: src/SP1Blobstream.sol
  line: 118
  has: 'function updateProgramVkey(bytes32 _programVkey) external onlyGuardian {'
  says: the guardian can replace the program key
  for: [notes]
- id: guardian-freeze
  source: '0x46ebfc399d3913bb9b99e73675722417f9c5d416'
  file: src/SP1Blobstream.sol
  line: 102
  has: 'function updateFreeze(bool _freeze) external onlyGuardian {'
  says: the guardian can freeze the contract, which stops new header ranges
  for: [notes]
- id: guardian
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x8bf34d8df1ef0a8a7f27fc587202848e528018e6'
  is: true
  says: the Safe 0x8bf34d8d holds the guardian role
  for: [admin, justification, evidence-3, action, notes]
- id: timelock
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf66846415d2bf9eabda9e84793ff9c0ea96d87f50fc41e66aa16469c6a442f05'
  - '0x8bf34d8df1ef0a8a7f27fc587202848e528018e6'
  is: true
  says: the same Safe holds the timelock role, which upgrades the proxy
  for:
  - admin
  - upgradeable
- id: guardian-code
  code: '0x8bf34d8df1ef0a8a7f27fc587202848e528018e6'
  is: contract
  says: the guardian is a contract (a multisig)
  for:
  - notes
- id: program-verifier
  ref: 'https://github.com/succinctlabs/sp1-blobstream/blob/32bfa21071cd20675f90472745ea2ae982ca3fb1/primitives/src/lib.rs#L11-L20'
  says: the Blobstream program checks a header update with tendermint's ProdVerifier
  for:
  - evidence-2
  - what
- id: ed25519
  ref: 'https://github.com/cometbft/tendermint-rs/blob/c7025490235ccfae3757a543607baf2d1109123a/tendermint/src/crypto/default/signature.rs#L8-L20'
  says: tendermint-rs verifies each validator vote with Ed25519
  for:
  - evidence-2
  - what
  - justification
- id: latest
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: latestBlock()(uint64)
  is: 13814400
  says: the last Celestia block it recorded is 13,814,400
  for:
  - notes
- id: not-frozen
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: frozen()(bool)
  is: false
  says: the contract is not frozen, so a new proof is still accepted
  for: [notes]
- id: stopped
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: latestBlock()(uint64)
  at: 25921711
  is: 13814400
  says: the last recorded Celestia block was already 13,814,400 right after the last header commit, at block 25,921,711
  for: [notes]
- id: only-forward
  source: '0x46ebfc399d3913bb9b99e73675722417f9c5d416'
  file: src/SP1Blobstream.sol
  line: 155
  has: 'if (po.targetBlock <= latestBlock || po.targetBlock - latestBlock > DATA_COMMITMENT_MAX) {'
  says: a header commit must move latestBlock forward, so an unchanged value means no commit since
  for: [what, notes]
- id: gate-on
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  fn: "checkRelayer()(bool)"
  is: true
  says: "the contract takes headers only from approved relayers: the relayer check is on"
  for: [what, evidence-3, justification, action, notes]
- id: gate-refuses
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  data: "0x8455a3cf0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x33eb1cdb"
  says: "commitHeaderRange from an account that is not approved is refused with RelayerNotApproved()"
  for: [what, justification, notes]
- id: gate-source
  source: "0x46ebfc399d3913bb9b99e73675722417f9c5d416"
  file: "src/SP1Blobstream.sol"
  lines: [75, 80]
  has: "if (checkRelayer && !approvedRelayers[msg.sender]) {"
  says: "the modifier refuses every other caller while the check is on"
  for: [notes]
- id: relayer
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  fn: "approvedRelayers(address)(bool)"
  args: ["0x9c0b0dbbae8a976ceea8c2a96f6d00c53839afdc"]
  is: true
  says: "this account is an approved relayer"
  for: [what, evidence-3, notes]
- id: relayer-plain
  code: "0x9c0b0dbbae8a976ceea8c2a96f6d00c53839afdc"
  is: "empty"
  says: "it has no code"
  for: [what, notes]
- id: relayer-key
  nonce: "0x9c0b0dbbae8a976ceea8c2a96f6d00c53839afdc"
  min: 14527
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: approve
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  data: "0xf62ac70f00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001"
  from: "0x8bf34d8df1ef0a8a7f27fc587202848e528018e6"
  is: "0x"
  says: "the guardian can approve another account as relayer"
  for: [what, evidence-3, justification, action, notes]
- id: remove
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  data: "0xf62ac70f0000000000000000000000009c0b0dbbae8a976ceea8c2a96f6d00c53839afdc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8bf34d8df1ef0a8a7f27fc587202848e528018e6"
  is: "0x"
  says: "and take the present one out"
  for: [action, notes]
- id: approve-stranger
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  data: "0xf62ac70f00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xea79172d"
  says: "another account cannot approve a relayer"
  for: [justification, notes]
- id: gate-off-stranger
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  data: "0x20986ce60000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xea79172d"
  says: "nor switch the relayer check off"
  for: [justification, notes]
- id: guardian-grants
  logs: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041"]
  from: 20027685
  to: 20027685
  count: 1
  says: "the guardian role was granted once, to that Safe, when the contract was set up"
  for: [notes]
- id: guardian-safe
  call: "0x8bf34d8df1ef0a8a7f27fc587202848e528018e6"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the guardian is a Safe that needs 4 signatures"
  for: [evidence-3, notes]
- id: entry-commit
  source: "0x46ebfc399d3913bb9b99e73675722417f9c5d416"
  file: "src/SP1Blobstream.sol"
  lines: [136, 139]
  has: "onlyApprovedRelayer"
  says: "commitHeaderRange, the one function that takes a proof, carries that modifier"
  for: [justification, notes]
- id: entry-genesis
  source: "0x46ebfc399d3913bb9b99e73675722417f9c5d416"
  file: "src/SP1Blobstream.sol"
  line: 107
  has: "function updateGenesisState(uint32 _height, bytes32 _header) external onlyGuardian {"
  says: "the only other function that stores a header is the guardian's"
  for: [justification, notes]
- id: gate-setter
  source: "0x46ebfc399d3913bb9b99e73675722417f9c5d416"
  file: "src/SP1Blobstream.sol"
  line: 128
  has: "function setCheckRelayer(bool _checkRelayer) external onlyGuardian {"
  says: "the relayer check is the guardian's to switch"
  for: [justification, notes]
- id: relayer-2
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  fn: "approvedRelayers(address)(bool)"
  args: ["0x3243552f3bcbce720db6f5ad0c1b7cd15458392d"]
  is: true
  says: "a second account is an approved relayer too"
  for: [what, evidence-3, notes]
- id: relayer-2-plain
  code: "0x3243552f3bcbce720db6f5ad0c1b7cd15458392d"
  is: "empty"
  says: "it has no code"
  for: [what, evidence-3, notes]
- id: relayer-2-key
  nonce: "0x3243552f3bcbce720db6f5ad0c1b7cd15458392d"
  min: 2
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: remove-2
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  data: "0xf62ac70f0000000000000000000000003243552f3bcbce720db6f5ad0c1b7cd15458392d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8bf34d8df1ef0a8a7f27fc587202848e528018e6"
  is: "0x"
  says: "the guardian can take this second relayer out as well"
  for: [justification, action, notes]
- id: relayer-old
  call: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  fn: "approvedRelayers(address)(bool)"
  args: ["0x44eb418a966ff47f5af6f48aea6afde0bf193a8d"]
  is: false
  says: "the first relayer, 0x44eb418a, is no longer approved"
  for: [notes]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25e85-3d95-7593-a99b-33ff9fa9d839, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: commitHeaderRange verifies an SP1 proof of Ed25519-checked Celestia validator votes (SP1Blobstream.sol:160); guardian can freeze; not frozen at block"
  claims: "92b2d92cd14cc5b42cc73467bf4c9e8c61fdd42945c1fc0d4c5e1b574e1db13f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayer check on; both approved relayers are plain accounts the guardian Safe can remove and replace by a post-quantum one; no other way to add a header."
  claims: "cb33543a6a47744054d9968cc46991442320acf7eea75adb527ce4768c313e43"
related:
- sp1vector-02993cdc-proof-signatures
---

## What happens

This contract records Celestia data roots when an SP1 proof shows that Celestia's validators signed the headers. A quantum attacker who recovers those Ed25519 keys and an approved relayer's key gets false roots recorded. The guardian can let in a post-quantum relayer only.

## Evidence

- [commitHeaderRange](https://etherscan.io/address/0x46ebfc399d3913bb9b99e73675722417f9c5d416#code) records a header range when a proof of the pinned program verifies.
- The [program](https://github.com/succinctlabs/sp1-blobstream/blob/32bfa21071cd20675f90472745ea2ae982ca3fb1/primitives/src/lib.rs#L11-L20) checks validator votes with tendermint's verifier, which uses [Ed25519](https://github.com/cometbft/tendermint-rs/blob/c7025490235ccfae3757a543607baf2d1109123a/tendermint/src/crypto/default/signature.rs#L8-L20).
- The [guardian](https://etherscan.io/address/0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae#readProxyContract) is a Safe that names the relayers. The relayer check is on, and both approved relayers are plain accounts.

## Reviewer notes

### Mechanism

commitHeaderRange (line 160) verifies an SP1 proof against blobstreamProgramVkey and stores a data commitment for the range. The program's get_header_update_verdict runs tendermint-light-client-verifier's ProdVerifier, whose voting-power check verifies every vote with ed25519_consensus. Celestia validators' Ed25519 keys are public. With their private keys a forger signs headers of its choosing and the proof of them is honest. A post-quantum proof system would not stop it. But only an approved relayer can submit it: the relayer check is on (gate-on, gate-refuses), and the two approved relayers, 0x9c0b0dbb and 0x3243552f, are plain accounts whose keys can be forged too.

Rated LOW (exposure rubric, step 3; census on #5908, 2026-12-28, and the rule on #209 that a setting can name an account). The guardian Safe 0x8bf34d8d can approve a post-quantum account and remove both present relayers (approve, remove, remove-2). Forged votes then have no way in, and honest headers can still be brought in. No other account is left approved (all setRelayerApproval calls in the traces, a reading). No other function records a header without the guardian (entry-commit, entry-genesis), and only the guardian can switch the check off (gate-setter, gate-off-stranger). The same Safe holds the timelock role, which upgrades the proxy. Freezing the contract is no fix: it closes it for its readers.

### Checks

- eth_getCode at block 26,588,000: 177 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x46ebfc399d3913bb9b99e73675722417f9c5d416
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x46ebfc399d3913bb9b99e73675722417f9c5d416: verified, name SP1Blobstream
- Dormant: the last recorded Celestia block is 13,814,400; no log of the contract in the 10,000 blocks to the block (a reading, not a check). Celestia's documentation says Succinct's Blobstream deployments are no longer maintained (a lead).
- The program source is succinctlabs/sp1-blobstream at commit 32bfa210; the tendermint-rs commit is the v0.40.3 tag its lock file pins.

### History

- 2026-12-10: read for #1040 by skylenet: what still trusts these roots. Blockscout lists no contract call into this address at all, only the relayer's header commits, the last at block 25,921,710; latestBlock was 13,814,400 then and at the block, and a commit must raise it, so no root was added since. The rating follows the fix: the guardian Safe can freeze it with one setting, so LOW, whatever reads it. Confirmed at LOW; the team is left empty.
- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #266.
- 2026-12-28: LOW kept for another reason (#5908): the relayer check, which the guardian can put behind a post-quantum account. The old reason was the freeze.
