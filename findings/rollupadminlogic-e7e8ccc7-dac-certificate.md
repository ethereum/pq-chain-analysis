---
id: rollupadminlogic-e7e8ccc7-dac-certificate
format: 2
title: "Arbitrum Nova confirms a false state if its data committee keys are forged"
status: confirmed
severity: MEDIUM
justification: "Forged committee, poster and validator keys confirm a false state; the DAO or Security Council can upgrade."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  name: "RollupAdminLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe7e8ccc7c381809bdc4b213ce44016300707b7bd#code
  proxy_of: "0x7fc126ff51183a78c5e0437467f325f661d8df17"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3fffbadaf827559da092217e474760e2b2c3cedd"
value:
  usd: 5277721
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Unregister the committee's keysets or stop admitting committee batches, until the committee signs with post-quantum keys."
evidence_level: source
checks:
- id: "outbox"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "outbox()(address)"
  is: "0xd4b80c3d7240325d18e645b49e6535a3bf95cc58"
  says: "the rollup writes the states it confirms to this outbox"
  for: [what, notes]
- id: "bridge"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "bridge()(address)"
  is: "0xc1ebd02f738644983b6c4b2d440b8e77dde276bd"
  says: "the bridge that holds deposits and pays withdrawals"
  for: [what, notes]
- id: "bridge-eth"
  call: "0x0000000000000000000000000000000000000abc"
  data: "0x00000000"
  override: {"0x0000000000000000000000000000000000000abc": {"code": "0x73c1ebd02f738644983b6c4b2d440b8e77dde276bd3160005260206000f3"}}
  is: "0x0000000000000000000000000000000000000000000000b9d855d8d4748d12a1"
  says: "a probe reading the bridge's balance: 3,428.24 ETH"
  for: [what, evidence-3, notes]
- id: "eth-price"
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "latestAnswer()(int256)"
  is: 153948591804
  says: "the ETH price the value is counted at"
  for: [notes]
- id: "deposits"
  source: "0x7c058ad1d0ee415f7e7f30e62db1bcf568470a10"
  file: "src/bridge/Inbox.sol"
  line: 212
  has: "L1MessageType_ethDeposit, msg.sender, abi.encodePacked(dest, msg.value), msg.value"
  says: "the bridge's ETH comes in as users' deposits"
  for: [notes]
- id: "das-rule"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  line: 624
  has: "if (!dasKeySetInfo[dasKeysetHash].isValidKeyset) revert NoSuchKeyset(dasKeysetHash);"
  says: "a batch that points to committee data is admitted if its keyset is registered"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "poster-rule"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  line: 339
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "only a batch poster may post a batch"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "keyset"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xf8bb9a67839d1767e79afe52d21e97a04ee0bf5f816d5b52c10df60cccb7f822"]
  is: true
  says: "this committee keyset is registered"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "keyset-size"
  logs: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  topics: ["0xf8bb9a67839d1767e79afe52d21e97a04ee0bf5f816d5b52c10df60cccb7f822"]
  from: 16344725
  to: 16344725
  has: "00000000000000020000000000000008"
  says: "it has 8 members and assumes 2 honest, so a certificate takes 7 signatures"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "keyset-2"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0x01191accc7ad5a8020e6c6d122984540e9fc48d0457bda63e0a32c8c31994f4a"]
  is: true
  says: "a second keyset is registered too"
  for: [notes]
- id: "keyset-2-size"
  logs: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  topics: ["0x01191accc7ad5a8020e6c6d122984540e9fc48d0457bda63e0a32c8c31994f4a"]
  from: 18664325
  to: 18664325
  has: "00000000000000020000000000000006"
  says: "with 6 members and 2 assumed honest: 5 signatures"
  for: [notes]
- id: "replay-checks-cert"
  ref: "https://github.com/OffchainLabs/nitro/blob/b72783f5a8cccaf59884d78a1b1c1c0a073fa631/daprovider/anytrust/util/util.go#L260-L279"
  says: "Nitro's replay drops a batch with a bad certificate signature, but a valid one makes it fetch the data, with no fallback"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "replay-checks-cert-2023"
  ref: "https://github.com/OffchainLabs/nitro/blob/a05f768d774f60468a58a6a94fcc1be18e4d8fae/arbstate/inbox.go#L232-L248"
  says: "the same check and fetch in the 2023 code"
  for: [notes]
- id: "preimage"
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 146
  has: "require(keccak256(preimage) == leafContents, \"BAD_PREIMAGE\");"
  says: "a dispute's last step over a data read needs the data's bytes"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "poster"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  fn: "isBatchPoster(address)(bool)"
  args: ["0x0c5911d57b24fcf1dc8b2608efbae57c7098e32d"]
  is: true
  says: "the batch poster"
  for: [what, justification, notes]
- id: "poster-key"
  code: "0x0c5911d57b24fcf1dc8b2608efbae57c7098e32d"
  is: "empty"
  says: "a plain ECDSA key"
  for: [what, justification, notes]
- id: "poster-sent"
  nonce: "0x0c5911d57b24fcf1dc8b2608efbae57c7098e32d"
  min: 381121
  says: "it has sent over 381,000 transactions, so its public key is on chain"
  for: [notes]
- id: "whitelist-on"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "only listed validators post states and open disputes"
  for: [what, justification, notes]
- id: "validator"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "isValidator(address)(bool)"
  args: ["0xdfb23dfe9de7dcc974467195c8b7d5cd21c9d7cb"]
  is: true
  says: "0xdfb23dfe is a listed validator"
  for: [what, justification, notes]
- id: "validator-key"
  code: "0xdfb23dfe9de7dcc974467195c8b7d5cd21c9d7cb"
  is: "empty"
  says: "a plain ECDSA key"
  for: [what, justification, notes]
- id: "validator-sent"
  nonce: "0xdfb23dfe9de7dcc974467195c8b7d5cd21c9d7cb"
  is: 1
  says: "it has signed one transaction, so its public key is on chain"
  for: [notes]
- id: "unsigned-1"
  nonce: "0x54c0d3d6c101580db3be8763a2ae2c6bb9dc840c"
  is: 0
  says: "a listed validator key that has never signed a transaction"
  for: [notes]
- id: "unsigned-2"
  nonce: "0xb51eddfc9a945e2b909905e4f242c4796ac0c61d"
  is: 0
  says: "a listed validator key that has never signed a transaction"
  for: [notes]
- id: "unsigned-3"
  nonce: "0x0ff813f6bd577c3d1cdbe435bac0621be6ae34b4"
  is: 0
  says: "a listed validator key that has never signed a transaction"
  for: [notes]
- id: "confirm"
  source: "0x6490ba0a60cc7d3a59c9eee135d9eed24553a60d"
  file: "src/rollup/RollupUserLogic.sol"
  line: 82
  has: ") external onlyValidator(msg.sender) whenNotPaused {"
  says: "a listed validator confirms a state; no other approval is asked"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "not-paused"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "paused()(bool)"
  is: false
  says: "the rollup is not paused"
  for: [notes]
- id: "send-root"
  source: "0x6490ba0a60cc7d3a59c9eee135d9eed24553a60d"
  file: "src/rollup/RollupCore.sol"
  line: 297
  has: "outbox.updateSendRoot(sendRoot, blockHash);"
  says: "confirming a state writes its withdrawals' root to the outbox"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: "confirm-period"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "confirmPeriodBlocks()(uint64)"
  is: 45818
  says: "a posted state waits 45,818 blocks, about 6.4 days"
  for: [notes]
- id: "owner"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "owner()(address)"
  is: "0x3fffbadaf827559da092217e474760e2b2c3cedd"
  says: "the rollup's owner, Arbitrum's upgrade executor"
  for: [justification, action, notes]
- id: "council"
  call: "0x3fffbadaf827559da092217e474760e2b2c3cedd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xf06e95ef589d9c38af242a8aaee8375f14023f85"]
  is: true
  says: "the Security Council may act through it at once"
  for: [justification, action, notes]
- id: "council-threshold"
  call: "0xf06e95ef589d9c38af242a8aaee8375f14023f85"
  fn: "getThreshold()(uint256)"
  is: 9
  says: "on 9 signatures"
  for: [notes]
- id: "dao-timelock"
  call: "0x3fffbadaf827559da092217e474760e2b2c3cedd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xe6841d92b0c345144506576ec13ecf5103ac7f49"]
  is: true
  says: "and the DAO's L1 timelock"
  for: [notes]
- id: "invalidate"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  data: "0x84420860f8bb9a67839d1767e79afe52d21e97a04ee0bf5f816d5b52c10df60cccb7f822"
  from: "0x3fffbadaf827559da092217e474760e2b2c3cedd"
  is: "0x"
  says: "the rollup's owner can unregister the committee's keyset"
  for: [justification, action, notes]
- id: "invalidate-other"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  data: "0x84420860f8bb9a67839d1767e79afe52d21e97a04ee0bf5f816d5b52c10df60cccb7f822"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x23295f0e00000000000000000000000011111111111111111111111111111111111111110000000000000000000000003fffbadaf827559da092217e474760e2b2c3cedd"
  says: "anyone else is refused"
  for: [notes]
- id: "blob-batch"
  tx: "0x7c975f07113efdfb58c35412f1fe9d73cca3fb5fc8ce907c83e1d8b0e062d7ca"
  to: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  ok: true
  says: "the batch poster posted a batch as blobs at block 26,739,886"
  for: [notes]
- id: "calldata-batch"
  selector: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  fn: "addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)"
  says: "the inbox still takes a batch poster's batch as calldata, where a committee batch goes"
  for: [notes]
- id: "challenge-manager"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "challengeManager()(address)"
  is: "0xfe66b18ef1b943f8594a2710376af4b01acfa688"
  says: "disputes are settled here"
  for: [notes]
- id: "proof-entry"
  call: "0xfe66b18ef1b943f8594a2710376af4b01acfa688"
  fn: "oneStepProofEntry()(address)"
  is: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  says: "a dispute's last step is judged here"
  for: [notes]
- id: "prover"
  call: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  fn: "proverHostIo()(address)"
  is: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  says: "which reads data through this prover"
  for: [evidence-2, notes]
- id: "dispute-gate"
  source: "0x058e1cbb62096189bc7cc1fe08a0859905d969ea"
  file: "src/challengeV2/EdgeChallengeManager.sol"
  line: 204
  has: "if (whitelistEnabled && !assertionChain.isValidator(msg.sender)) {"
  says: "only a listed validator may open a dispute"
  for: [notes]
- id: "first-proof-wins"
  source: "0x058e1cbb62096189bc7cc1fe08a0859905d969ea"
  file: "src/challengeV2/libraries/EdgeChallengeManagerLib.sol"
  line: 632
  has: "revert RivalEdgeConfirmed(edgeId, confirmedRivalId);"
  says: "once one side of a step is confirmed, the other cannot be"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/013382995846ddafaa50be403ac5e8f6a95dbbb4/nova-outbox/run-1.txt"
  says: "the run on a fork: under a confirmed false root the bridge pays out all its ETH; with no root, nothing"
  for: [what, evidence-3, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/013382995846ddafaa50be403ac5e8f6a95dbbb4/nova-outbox/NovaMinters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "keyset-owner"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  line: 103
  has: "if (msg.sender != rollup.owner()) revert NotOwner(msg.sender, rollup.owner());"
  says: "the keyset setters check the caller against rollup.owner()"
  for: [justification, action, notes]
- id: "set-keyset"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  lines: [798, 800]
  has: ") external onlyRollupOwner {"
  says: "setValidKeyset, which registers a committee, is onlyRollupOwner"
  for: [notes]
- id: "invalidate-keyset"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  lines: [817, 819]
  has: ") external onlyRollupOwner {"
  says: "invalidateKeysetHash, which unregisters one, is onlyRollupOwner"
  for: [justification, action, notes]
- id: "batch-poster-setter"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  lines: [107, 112]
  has: "if (msg.sender != rollup.owner() && msg.sender != batchPosterManager) {"
  says: "setIsBatchPoster and setIsSequencer allow the rollup owner or the batch poster manager"
  for: [notes]
- id: "batch-poster-manager"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  fn: "batchPosterManager()(address)"
  is: "0xd0fda6925f502a3a94986dfe7c92fe19ebbd679b"
  says: "the batch poster manager is a Safe, 0xd0fda692"
  for: [notes]
- id: "batch-poster-manager-safe"
  call: "0xd0fda6925f502a3a94986dfe7c92fe19ebbd679b"
  fn: "masterCopy()(address)"
  is: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "it is a Gnosis Safe"
  for: [notes]
- id: "batch-poster-manager-threshold"
  call: "0xd0fda6925f502a3a94986dfe7c92fe19ebbd679b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it needs four of its six owners to change batch posters"
  for: [notes]
- id: "admin-routing"
  source: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  file: "src/libraries/AdminFallbackProxy.sol"
  lines: [141, 143]
  has: "address target = _getAdmin() != msg.sender"
  says: "only the proxy admin's calls reach the admin logic; all others reach the user logic"
  for: [notes]
- id: "admin-only"
  source: "0x7fc126ff51183a78c5e0437467f325f661d8df17"
  file: "src/rollup/RollupAdminLogic.sol"
  lines: [116, 120]
  has: "Functions are only to reach this logic contract if the caller is the owner"
  says: "the admin logic relies on the proxy routing: only the owner's calls reach it"
  for: [notes]
- id: "validator-setter"
  source: "0x7fc126ff51183a78c5e0437467f325f661d8df17"
  file: "src/rollup/RollupAdminLogic.sol"
  line: 200
  has: "function setValidator(address[] calldata _validator, bool[] calldata _val) external override {"
  says: "setValidator, which adds or removes validators, is an admin-logic setter"
  for: [notes]
- id: "whitelist-setter"
  source: "0x7fc126ff51183a78c5e0437467f325f661d8df17"
  file: "src/rollup/RollupAdminLogic.sol"
  line: 383
  has: "function setValidatorWhitelistDisabled("
  says: "the admin alone can turn the validator whitelist off or on"
  for: [notes]
- id: "whitelist-removal"
  source: "0x6490ba0a60cc7d3a59c9eee135d9eed24553a60d"
  file: "src/rollup/RollupUserLogic.sol"
  lines: [64, 68]
  has: 'require(_validatorIsAfk(), "VALIDATOR_NOT_AFK");'
  says: "removeWhitelistAfterValidatorAfk opens the validator whitelist once no assertion has been confirmed for 201,600 blocks"
  for: [notes]
- id: "fast-confirmer"
  source: "0x6490ba0a60cc7d3a59c9eee135d9eed24553a60d"
  file: "src/rollup/RollupUserLogic.sol"
  line: 293
  has: 'require(msg.sender == anyTrustFastConfirmer, "NOT_FAST_CONFIRMER");'
  says: "only the fast confirmer may confirm at once, skipping the wait"
  for: [notes]
- id: "fast-confirmer-zero"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "anyTrustFastConfirmer()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no fast confirmer is set (anyTrustFastConfirmer is the zero address)"
  for: [notes]
- id: "validator-afk"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "validatorAfkBlocks()(uint64)"
  is: 201600
  says: "a validator is called absent after 201,600 blocks, about 28 days"
  for: [notes]
- id: "challenge-grace"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "challengeGracePeriodBlocks()(uint64)"
  is: 14400
  says: "after a challenge winner is confirmed, 14,400 more blocks pass"
  for: [notes]
- id: "user-impl"
  storage: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  slot: "0x2b1dbce74324248c222f0ec2d5ed7bd323cfc425b336f0253c5ccfda7265546d"
  is: "0x0000000000000000000000006490ba0a60cc7d3a59c9eee135d9eed24553a60d"
  says: "non-admin calls run the user logic 0x6490ba0a, where confirm and the whitelist removals live"
  for: [notes]
- id: "proxy-admin-owner"
  call: "0x71d78dc7ccc0e037e12de1e50f5470903ce37148"
  fn: "owner()(address)"
  is: "0x3fffbadaf827559da092217e474760e2b2c3cedd"
  says: "the ProxyAdmin of the inbox, sequencer inbox, outbox and bridge is owned by the upgrade executor"
  for: [justification, action, notes]
- id: "outbox-admin"
  call: "0x71d78dc7ccc0e037e12de1e50f5470903ce37148"
  fn: "getProxyAdmin(address)(address)"
  args: ["0xd4b80c3d7240325d18e645b49e6535a3bf95cc58"]
  is: "0x71d78dc7ccc0e037e12de1e50f5470903ce37148"
  says: "this ProxyAdmin administers the outbox"
  for: [notes]
- id: "inbox-admin"
  call: "0x71d78dc7ccc0e037e12de1e50f5470903ce37148"
  fn: "getProxyAdmin(address)(address)"
  args: ["0xc4448b71118c9071bcb9734a0eac55d18a153949"]
  is: "0x71d78dc7ccc0e037e12de1e50f5470903ce37148"
  says: "this ProxyAdmin administers the inbox"
  for: [notes]
- id: "seqinbox-admin"
  call: "0x71d78dc7ccc0e037e12de1e50f5470903ce37148"
  fn: "getProxyAdmin(address)(address)"
  args: ["0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"]
  is: "0x71d78dc7ccc0e037e12de1e50f5470903ce37148"
  says: "this ProxyAdmin administers the sequencer inbox"
  for: [notes]
- id: "council-owners"
  call: "0xf06e95ef589d9c38af242a8aaee8375f14023f85"
  fn: "getOwners()(address[])"
  is: ["0xeeffd9041f8c4411c3ad90310e61add65e0b7c1e", "0xeeb8886c48490355d6473901e2c1ea03f9cc8398", "0x09bdaf6be43cd6ff378e9cc785cd7a667b64668d", "0x913af9a61d1a59aa5d21ce9bbf7fd44ed61db4ce", "0x875573b973f7e9ca54eb34a59180c70ee1128208", "0x0cd9e52891a0a48d45b0c61a31086be8361ef157", "0xbbd2e01efb88ce00f8f5b6b9a696966070089392", "0xe2e9d5b97d8c0457b1cf80bc93802bce4df03e33", "0x33ddb82e68940f0e4c1050885bce8faf5ddd1b93", "0x882c6fcb3d358b9d70b97c6999159cea64168b6f", "0x0275b3d54a5ddbf8205a75984796efe8b7357bae", "0x475816ca2a31d601b4e336f5c2418a67978abf09"]
  says: "the Security Council Safe has twelve owners"
  for: [notes]
- id: "timelock-delay"
  call: "0xe6841d92b0c345144506576ec13ecf5103ac7f49"
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: "the DAO's L1 timelock makes a proposal wait 259,200 seconds, three days"
  for: [notes]
- id: "timelock-proposer"
  call: "0xe6841d92b0c345144506576ec13ecf5103ac7f49"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a"]
  is: true
  says: "only Arbitrum One's bridge, carrying proposals from the DAO's L2 timelock, proposes"
  for: [notes]
- id: "timelock-executor"
  call: "0xe6841d92b0c345144506576ec13ecf5103ac7f49"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: "EXECUTOR_ROLE is granted to the zero address, so a queued proposal executes after the delay"
  for: [notes]
- id: "timelock-l2"
  call: "0xe6841d92b0c345144506576ec13ecf5103ac7f49"
  fn: "l2Timelock()(address)"
  is: "0x34d45e99f7d8c45ed05b5ca72d54bbd1fb3f98f0"
  says: "proposals come from the DAO's L2 timelock"
  for: [notes]
- id: "invalidate-2"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  data: "0x8442086001191accc7ad5a8020e6c6d122984540e9fc48d0457bda63e0a32c8c31994f4a"
  from: "0x3fffbadaf827559da092217e474760e2b2c3cedd"
  is: "0x"
  says: "the owner can unregister the second committee keyset too"
  for: [justification, action, notes]
- id: "validator-unsigned-1"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "isValidator(address)(bool)"
  args: ["0x54c0d3d6c101580db3be8763a2ae2c6bb9dc840c"]
  is: true
  says: "0x54c0d3d6 is a listed validator that has never signed"
  for: [notes]
- id: "validator-unsigned-2"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "isValidator(address)(bool)"
  args: ["0xb51eddfc9a945e2b909905e4f242c4796ac0c61d"]
  is: true
  says: "0xb51eddfc is a listed validator that has never signed"
  for: [notes]
- id: "validator-unsigned-3"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "isValidator(address)(bool)"
  args: ["0x0ff813f6bd577c3d1cdbe435bac0621be6ae34b4"]
  is: true
  says: "0x0ff813f6 is a listed validator that has never signed"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d520-71d4-76e0-8a35-948bbfd0084c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000: both BLS keysets (7/8, 5/6), poster and validator keys, whitelist, 45,818-block wait, and the UpgradeExecutor's Council and DAO timelock setters hold."
  claims: "1fe60f27119e4591c3f0da9f68ae7f62b025cf0270da0568d5062220969168a0"
- who: "skylenet:T-01a2d520-71d4-76e0-8a35-948bbfd0084c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000: keysets 8/7 and 6/5, poster, validators, whitelist and the Security Council and DAO timelock roles hold; the reworded whitelist and fast-confirmer claims match their checks."
  claims: "bb43e6ef7f41640a57acc2193d0894cc82258202709ac69256758fbdf2386ec4"
related: ["contract-65d3eb6a-dac-certificate"]
---

## What happens

Arbitrum Nova takes batches whose data only its committee vouches for, with BLS signatures. With 7 of the 8 committee keys, the batch poster's key and one validator's key, an attacker posts a batch nobody else can read and a false state nobody can refute, then takes the bridge's 3,428 ETH.

## Evidence

- [The inbox](https://etherscan.io/address/0x98a58adab0f8a66a1bf4544d804bc0475dff32c7#code) admits a batch a registered committee keyset vouches for; [Nitro's replay](https://github.com/OffchainLabs/nitro/blob/b72783f5a8cccaf59884d78a1b1c1c0a073fa631/daprovider/anytrust/util/util.go#L260-L279) checks the BLS certificate, then needs the data itself.
- A dispute's last step over that data needs its bytes, [the prover](https://etherscan.io/address/0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf#code) says, and only the forger has them.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/013382995846ddafaa50be403ac5e8f6a95dbbb4/nova-outbox/run-1.txt), a confirmed false state pays out all 3,428 ETH [the bridge](https://etherscan.io/address/0xc1ebd02f738644983b6c4b2d440b8e77dde276bd) holds; with no confirmed state, nothing.

## Reviewer notes

### Mechanism

PQ-6: a BLS12-381 aggregate certificate checked with a pairing (Nitro blsSignatures.go); PQ-5 sends pairing-curve committees to PQ-6. The inbox admits a poster's batch (339) with committee data under a registered keyset (624): 8 keys, 2 assumed honest, 7 signatures; a second has 6, 5. Nitro checks the certificate, then fetches the data by hash, no fallback. With the committee keys, poster key 0x0c5911d5 and validator key 0xdfb23dfe, an attacker posts a batch only it can read and a false state; a dispute's last step needs its bytes (OneStepProverHostIo 146). A listed validator confirms after 45,818 blocks (RollupUserLogic 82; not paused); the root reaches the outbox (RollupCore 297); withdrawals drain the bridge and mint on gateways like MOON's.

Guards: setValidKeyset (798) and invalidateKeysetHash (817) are onlyRollupOwner (UpgradeExecutor 0x3fffbada); setIsBatchPoster and setIsSequencer allow the owner or batchPosterManager Safe 0xd0fda692 (4 of 6). Whitelist on (10 validators: 6 contracts, 4 plain, 3 unsigned); confirmAssertion and stakeOnNewAssertion are onlyValidator; setValidator (RollupAdminLogic 200), setValidatorWhitelistDisabled (383) and pause are admin-only (AdminFallbackProxy 141). removeWhitelistAfterValidatorAfk (64) opens the validator whitelist once no assertion has been confirmed for 201,600 blocks. fastConfirmAssertion needs anyTrustFastConfirmer (293), the zero address: no fast confirmer is set. Only the admin upgrades the rollup; the sequencer inbox, inbox, outbox and bridge proxies share ProxyAdmin 0x71d78dc7, owned by the UpgradeExecutor. Its execute/executeCall are onlyRole(EXECUTOR_ROLE): Security Council Safe 0xf06e95ef (9 of 12) and the DAO's L1 timelock 0xe6841d92 (3-day delay). No wait or veto stops it: the 45,818-block wait passes; disputes need a listed validator and the data.

Rating: fixable without a protocol change by governance (Security Council at once, or the DAO's 3-day timelock): MEDIUM.

### Checks

- Sourcify: 0xe7e8ccc7 RollupProxy; 0x7fc126ff RollupAdminLogic; user logic 0x6490ba0a.
- value at the block: 0.00 ETH + 1 priced token = $1,539 (the rollup's 1 WETH stake).
- `value.usd`: the bridge's 3,428.24 ETH (users' deposits) at the feed's price, escrow; token gateways not counted; MOON mints none.
- Keysets 8/7 and 6/5, both valid; hashes recomputed from SetValidKeyset; BLS12-381 keys.
- Poster 0x0c5911d5: 381,121 transactions; validators: 0xdfb23dfe nonce 1; three plain ones nonce 0.
- Nova posts blobs today; the inbox still takes a poster's calldata batch. Its KZG blob path is onestepproverhostio-a07cd154-fault-proof-blob-opening (PQ-8).
- The run writes a confirmed root into the outbox for a false state.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed for #6611 on the census's ruling, beside the rollup's card.
- 2027-01-02: confirmed for #7484; guards, setters, administration and validators read; PQ-6 kept.
