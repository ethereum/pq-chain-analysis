---
id: sp1vector-02993cdc-proof-signatures
format: 2
title: Avail header bridge trusts validator signatures a quantum attacker could forge
status: confirmed
severity: LOW
justification: "Only approved relayers bring headers in, and the guardian can name a post-quantum account as one (setRelayerApproval)."
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  name: "SP1Vector"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x02993cdc11213985b9b13224f3af289f03bf298d#code
  proxy_of: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7f2f87b0efc66fea0b7c30c61654e53c37993666"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Approve a post-quantum account as the only relayer with setRelayerApproval, and keep the relayer check switched on."
evidence_level: source
checks:
- id: program-key
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: vectorXProgramVkey()(bytes32)
  is: '0x001541b598ce955da73db74ddd8780608a8123fc41e3e51379b805890d90ec58'
  says: the contract pins one program by its key
  for:
  - what
  - notes
- id: verify-proof
  source: '0xc6217f1549cab6f22ac4ac56d42e6c248731a33d'
  file: src/SP1Vector.sol
  line: 277
  has: 'verifier.verifyProof(vectorXProgramVkey, publicValues, proof);'
  says: commitHeaderRange accepts a header range when the SP1 proof of the pinned program verifies
  for:
  - what
  - evidence-1
- id: guardian-sets-key
  source: '0xc6217f1549cab6f22ac4ac56d42e6c248731a33d'
  file: src/SP1Vector.sol
  line: 141
  has: 'function updateVectorXProgramVkey(bytes32 _vectorXProgramVkey) external onlyGuardian {'
  says: the guardian can replace the program key
  for: [notes]
- id: guardian-freeze
  source: '0xc6217f1549cab6f22ac4ac56d42e6c248731a33d'
  file: src/SP1Vector.sol
  line: 146
  has: 'function updateFreeze(bool _freeze) external onlyGuardian {'
  says: the guardian can freeze the contract, which stops new header ranges
  for: [notes]
- id: avail-bridge
  call: '0x054fd961708d8e2b9c10a63f6157c74458889f0a'
  fn: vectorx()(address)
  is: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  says: Avail's bridge contract reads its roots from this contract
  for:
  - notes
- id: guardian
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x7f2f87b0efc66fea0b7c30c61654e53c37993666'
  is: true
  says: the Safe 0x7f2f87b0 holds the guardian role
  for: [admin, justification, evidence-3, action, notes]
- id: timelock
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf66846415d2bf9eabda9e84793ff9c0ea96d87f50fc41e66aa16469c6a442f05'
  - '0x7f2f87b0efc66fea0b7c30c61654e53c37993666'
  is: true
  says: the same Safe holds the timelock role, which upgrades the proxy
  for:
  - admin
  - upgradeable
- id: guardian-code
  code: '0x7f2f87b0efc66fea0b7c30c61654e53c37993666'
  is: contract
  says: the guardian is a contract (a multisig)
  for:
  - notes
- id: ed25519
  ref: 'https://github.com/succinctlabs/sp1-vector/blob/d2c3bd57fc8ebb0d02e8f9cfd1f89794f1e0effb/primitives/src/justification.rs#L8-L13'
  says: the SP1 Vector program verifies each GRANDPA precommit signature with ed25519_consensus
  for:
  - evidence-2
  - what
  - justification
- id: ed25519-call
  ref: 'https://github.com/succinctlabs/sp1-vector/blob/d2c3bd57fc8ebb0d02e8f9cfd1f89794f1e0effb/primitives/src/justification.rs#L78'
  says: the justification check calls that verification for every precommit
  for:
  - evidence-2
  - what
- id: live
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: latestBlock()(uint32)
  is: 3828992
  says: the contract has recorded Avail headers up to block 3,828,992
  for:
  - notes
- id: bridge-reads-roots
  source: '0x737539737b44493f65c17eafe165197b6410d254'
  file: src/AvailBridgeV1.sol
  line: 416
  has: 'bytes32 dataRootCommitment = vectorx.dataRootCommitments(input.rangeHash);'
  says: the bridge checks every message proof against a data root commitment read from this contract
  for: [what, evidence-1, notes]
- id: bridge-mints
  source: '0x737539737b44493f65c17eafe165197b6410d254'
  file: src/AvailBridgeV1.sol
  line: 232
  has: 'avail.mint(dest, value);'
  says: receiveAVAIL mints the amount a proven message names to the recipient it names
  for: [what, evidence-1, notes]
- id: bridge-token
  call: '0x054fd961708d8e2b9c10a63f6157c74458889f0a'
  fn: avail()(address)
  is: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  says: the bridge mints the AVAIL token 0xeeb4d840
  for: [what, notes]
- id: token-bridge
  call: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  fn: bridge()(address)
  is: '0x054fd961708d8e2b9c10a63f6157c74458889f0a'
  says: the AVAIL token takes mints from that bridge
  for: [what, notes]
- id: token-supply
  call: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  fn: totalSupply()(uint256)
  is: 888466163676717828805664979
  says: AVAIL on Ethereum has a supply of about 888 million at the block
  for: [notes]
- id: gate-on
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  fn: "checkRelayer()(bool)"
  is: true
  says: "the contract takes headers only from approved relayers: the relayer check is on"
  for: [what, evidence-3, justification, action, notes]
- id: gate-refuses
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  data: "0x8455a3cf0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x33eb1cdb"
  says: "commitHeaderRange from an account that is not approved is refused with RelayerNotApproved()"
  for: [what, justification, notes]
- id: gate-source
  source: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  file: "src/SP1Vector.sol"
  lines: [110, 115]
  has: "if (checkRelayer && !approvedRelayers[msg.sender]) {"
  says: "the modifier refuses every other caller while the check is on"
  for: [notes]
- id: relayer
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  fn: "approvedRelayers(address)(bool)"
  args: ["0x61ab85bae30435f43a276d51968d3fa947093966"]
  is: true
  says: "this account is an approved relayer"
  for: [what, evidence-3, notes]
- id: relayer-plain
  code: "0x61ab85bae30435f43a276d51968d3fa947093966"
  is: "empty"
  says: "it has no code"
  for: [what, notes]
- id: relayer-key
  nonce: "0x61ab85bae30435f43a276d51968d3fa947093966"
  min: 607
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: approve
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  data: "0xf62ac70f00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7f2f87b0efc66fea0b7c30c61654e53c37993666"
  is: "0x"
  says: "the guardian can approve another account as relayer"
  for: [what, evidence-3, justification, action, notes]
- id: remove
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  data: "0xf62ac70f00000000000000000000000061ab85bae30435f43a276d51968d3fa9470939660000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7f2f87b0efc66fea0b7c30c61654e53c37993666"
  is: "0x"
  says: "and take the present one out"
  for: [action, notes]
- id: approve-stranger
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  data: "0xf62ac70f00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xea79172d"
  says: "another account cannot approve a relayer"
  for: [justification, notes]
- id: gate-off-stranger
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  data: "0x20986ce60000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xea79172d"
  says: "nor switch the relayer check off"
  for: [justification, notes]
- id: guardian-grants
  logs: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041"]
  from: 20344818
  to: 20344818
  count: 1
  says: "the guardian role was granted to that Safe once"
  for: [notes]
- id: guardian-safe
  call: "0x7f2f87b0efc66fea0b7c30c61654e53c37993666"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the guardian is a Safe that needs 4 signatures"
  for: [evidence-3, notes]
- id: entry-commit
  source: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  file: "src/SP1Vector.sol"
  line: 225
  has: "onlyApprovedRelayer {"
  says: "commitHeaderRange carries that modifier"
  for: [justification, notes]
- id: entry-rotate
  source: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  file: "src/SP1Vector.sol"
  line: 310
  has: "function rotate(bytes calldata proof, bytes calldata publicValues) external onlyApprovedRelayer {"
  says: "so does rotate, the only other function that takes a proof"
  for: [justification, notes]
- id: entry-range
  source: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  file: "src/SP1Vector.sol"
  lines: [168, 176]
  has: ") external onlyGuardian {"
  says: "writing header ranges directly is the guardian's"
  for: [justification, notes]
- id: entry-genesis
  source: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  file: "src/SP1Vector.sol"
  lines: [156, 159]
  has: "onlyGuardian"
  says: "and so is setting a start header"
  for: [notes]
- id: gate-setter
  source: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  file: "src/SP1Vector.sol"
  line: 216
  has: "function setCheckRelayer(bool _checkRelayer) external onlyGuardian {"
  says: "the relayer check is the guardian's to switch"
  for: [justification, notes]
- id: deployer-out
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xded0000e32f8f40414d3ab3a830f735a3553e18e"]
  is: false
  says: "the deployer, the first guardian, no longer holds the role"
  for: [notes]
- id: deployer-no-admin
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xded0000e32f8f40414d3ab3a830f735a3553e18e"]
  is: false
  says: "nor the admin role, which could grant it"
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: commitHeaderRange verifies an SP1 proof of the pinned program (SP1Vector.sol:277) checking Avail's Ed25519 GRANDPA votes; the bridge mints AVAIL against the stored roots (AvailBridgeV1.sol:232,416)."
  claims: "dbb1ac9f5fe2e9d1af0dab6f98b625110238ad0b406a93a631c1eb45ed7faa88"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: checkRelayer is on, only approved relayers commit or rotate, and the guardian Safe can approve another account; a scan of every setRelayerApproval call shows 0x61ab85ba is the one approved today"
  claims: "a40d355d2be8a44d8660c9876679b680abf99268d1025e7b451a3e84ff91cae9"
related:
- sp1blobstream-7cf3876f-proof-signatures
---

## What happens

It records Avail headers and data roots when an SP1 proof shows that Avail's validators signed them with Ed25519. A quantum attacker with those keys and an approved relayer's key can record false roots, and Avail's bridge mints AVAIL on them. The guardian can let in a post-quantum relayer only.

## Evidence

- [commitHeaderRange](https://etherscan.io/address/0xc6217f1549cab6f22ac4ac56d42e6c248731a33d#code) records a header range when a proof of the pinned program verifies; [Avail's bridge](https://etherscan.io/address/0x737539737b44493f65c17eafe165197b6410d254#code) mints AVAIL against those roots.
- The [program](https://github.com/succinctlabs/sp1-vector/blob/d2c3bd57fc8ebb0d02e8f9cfd1f89794f1e0effb/primitives/src/justification.rs#L8-L13) verifies every GRANDPA precommit signature with Ed25519.
- The [guardian](https://etherscan.io/address/0x02993cdc11213985b9b13224f3af289f03bf298d#readProxyContract) is a Safe that names the relayers. The relayer check is on, and at least one approved relayer is a plain account.

## Reviewer notes

### Mechanism

commitHeaderRange (line 277) verifies an SP1 proof against vectorXProgramVkey and stores the header range's commitments. The program checks a GRANDPA justification: for each precommit it verifies the authority's Ed25519 signature (justification.rs lines 8-13, called at line 78). Avail's authority keys are public. With their private keys a forger signs a justification for headers of its choosing; the program accepts it, the proof is honest, and the contract stores the false data and state roots. A post-quantum proof system would not stop it. Avail's bridge contract 0x054fd961 names this contract as its source of roots (vectorx). But only an approved relayer can submit it: the relayer check is on (gate-on, gate-refuses), and relayer 0x61ab85ba is a plain account whose key can be forged too.

Rated LOW (exposure rubric, step 3; census on #5908, 2026-12-28, and the rule on #209 that a setting can name an account). The guardian Safe 0x7f2f87b0 can approve a post-quantum account and remove the present relayers (approve, remove). Forged votes then have no way in, and honest headers still arrive. No other function records a header without the guardian (entry-commit, entry-rotate, entry-range, entry-genesis), and only the guardian can switch the check off (gate-setter, gate-off-stranger). The same Safe holds the timelock role, which upgrades the proxy.

### Checks

- eth_getCode at block 26,588,000: 130 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xc6217f1549cab6f22ac4ac56d42e6c248731a33d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x02993cdc11213985b9b13224f3af289f03bf298d: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xc6217f1549cab6f22ac4ac56d42e6c248731a33d: verified, name SP1Vector
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- The program source is succinctlabs/sp1-vector at commit d2c3bd57 (its main branch); no release tag ties it to the pinned program key.
- Live: latestBlock is 3,828,992 at the block.

### History

- 2026-12-10: read for #1040 by skylenet: Avail's bridge (AvailBridgeV1, verified) checks every message proof against this contract's data root commitments (line 416), and receiveAVAIL mints the message's amount to its recipient (line 232); the AVAIL token (supply about 888 million) mints only for that bridge. receiveETH and receiveERC20 revert as unimplemented, so AVAIL minting and receiveMessage are what a forged root reaches. Confirmed at MEDIUM: the guardian Safe can freeze or switch the program, and a safe program needs Avail's validators on post-quantum keys. The team is left empty.
- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #266.
- 2026-12-28: MEDIUM to LOW (#5908), step 3: the relayer check, which the guardian can put behind a post-quantum account, had not been read.
