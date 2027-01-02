---
id: contract-65d3eb6a-dac-certificate
format: 2
title: "MOON's Nova gateway mints on states a forged data committee can confirm"
status: confirmed
severity: CRITICAL
justification: "Forged keys mint MOON and redeem 23.49M escrowed on Nova; neither the gateway nor MOON has an owner to stop it."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x65d3eb6a9b654ac7290de059b612dc78bf0adb50"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x65d3eb6a9b654ac7290de059b612dc78bf0adb50#code
  proxy_of: "0xe0a3bd75d7f33e627364c84c6aac026e718050b5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x74811f8ea18e5a18ed91a914aa9bd4f8993f07ab"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask Arbitrum's DAO to unregister Nova's committee keysets or change its rollup; nothing of MOON's can change."
evidence_level: executed
checks:
- id: "finalize"
  selector: "0xe0a3bd75d7f33e627364c84c6aac026e718050b5"
  fn: "finalizeInboundTransfer(address,address,address,uint256,bytes)"
  says: "the gateway's code finalizes withdrawals from Nova"
  for: [what]
- id: "bridge-mint"
  bytecode: "0xe0a3bd75d7f33e627364c84c6aac026e718050b5"
  has: "8c2a993e"
  says: "and calls the token's bridgeMint selector"
  for: [what, notes]
- id: "counterpart"
  call: "0x65d3eb6a9b654ac7290de059b612dc78bf0adb50"
  fn: "counterpartGateway()(address)"
  is: "0xa430a792c14d3e49d9d00fd7b4ba343f516fbb81"
  says: "the L2 gateway whose messages it trusts"
  for: [what, notes]
- id: "nova-reads"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/114093739cd396d8f217681bd5bb03d0ef00140d/nova-moon-reads/nova-reads.md"
  says: "at Nova block 85,299,924, the L2 gateway holds 23.49 million MOON and no admin or owner can stop it"
  for: [what, evidence-3, justification, action, notes, whose]
- id: "inbox"
  call: "0x65d3eb6a9b654ac7290de059b612dc78bf0adb50"
  fn: "inbox()(address)"
  is: "0xc4448b71118c9071bcb9734a0eac55d18a153949"
  says: "Nova's inbox"
  for: [what, notes]
- id: "inbox-bridge"
  call: "0xc4448b71118c9071bcb9734a0eac55d18a153949"
  fn: "bridge()(address)"
  is: "0xc1ebd02f738644983b6c4b2d440b8e77dde276bd"
  says: "whose bridge delivers Nova's withdrawals"
  for: [notes]
- id: "rollup-outbox"
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: "outbox()(address)"
  is: "0xd4b80c3d7240325d18e645b49e6535a3bf95cc58"
  says: "the outbox the rollup confirms states to"
  for: [notes]
- id: "moon-supply"
  call: "0xb2490e357980ce57bf5745e181e537a64eb367b1"
  fn: "totalSupply()(uint256)"
  is: 22955752953305492027196593
  says: "the MOON supply on Ethereum"
  for: [evidence-1, notes]
- id: "no-owner"
  call: "0x65d3eb6a9b654ac7290de059b612dc78bf0adb50"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the gateway has no owner"
  for: [justification, notes]
- id: "admin"
  storage: "0x65d3eb6a9b654ac7290de059b612dc78bf0adb50"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000074811f8ea18e5a18ed91a914aa9bd4f8993f07ab"
  says: "its proxy admin"
  for: [justification, evidence-3, notes]
- id: "admin-renounced"
  call: "0x74811f8ea18e5a18ed91a914aa9bd4f8993f07ab"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "whose ownership is renounced: nobody can upgrade the gateway"
  for: [justification, evidence-3, notes]
- id: "token-trusts-gateway"
  call: "0xb2490e357980ce57bf5745e181e537a64eb367b1"
  fn: "gateway()(address)"
  is: "0x65d3eb6a9b654ac7290de059b612dc78bf0adb50"
  says: "the MOON token mints for this gateway"
  for: [justification, action, notes]
- id: "token-no-owner"
  call: "0xb2490e357980ce57bf5745e181e537a64eb367b1"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the token has no owner"
  for: [justification, action, notes]
- id: "token-beacon"
  storage: "0xb2490e357980ce57bf5745e181e537a64eb367b1"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x000000000000000000000000bc0904ff1745b2af0ebdb3d5d2ec2f53fb95bc5b"
  says: "its code comes from beacon 0xbc0904ff"
  for: [justification, action, notes]
- id: "beacon-no-owner"
  call: "0xbc0904ff1745b2af0ebdb3d5d2ec2f53fb95bc5b"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "and that beacon has no owner: nobody can change the token's code"
  for: [justification, action, notes]
- id: "das-rule"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  line: 624
  has: "if (!dasKeySetInfo[dasKeysetHash].isValidKeyset) revert NoSuchKeyset(dasKeysetHash);"
  says: "a batch that points to committee data is admitted if its keyset is registered"
  for: [what, evidence-2, justification, notes]
- id: "poster-rule"
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: "src/bridge/SequencerInbox.sol"
  line: 339
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "only a batch poster may post a batch"
  for: [what, evidence-2, justification, notes]
- id: "keyset"
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xf8bb9a67839d1767e79afe52d21e97a04ee0bf5f816d5b52c10df60cccb7f822"]
  is: true
  says: "this committee keyset is registered"
  for: [what, evidence-2, justification, notes]
- id: "keyset-size"
  logs: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  topics: ["0xf8bb9a67839d1767e79afe52d21e97a04ee0bf5f816d5b52c10df60cccb7f822"]
  from: 16344725
  to: 16344725
  has: "00000000000000020000000000000008"
  says: "it has 8 members and assumes 2 honest, so a certificate takes 7 signatures"
  for: [what, evidence-2, justification, notes]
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
  for: [what, evidence-2, justification, notes]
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
  for: [what, evidence-2, justification, notes]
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
  for: [what, evidence-2, justification, notes]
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
  for: [what, evidence-2, justification, notes]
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
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/013382995846ddafaa50be403ac5e8f6a95dbbb4/nova-outbox/run-1.txt"
  says: "the run on a fork: under a confirmed false root a withdrawal mints the L1 supply again; with no root, nothing"
  for: [what, evidence-1, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/013382995846ddafaa50be403ac5e8f6a95dbbb4/nova-outbox/NovaMinters.t.sol"
  says: "the test that made it"
  for: [evidence-1, notes]
- id: "bridge-mint-gate"
  call: "0xb2490e357980ce57bf5745e181e537a64eb367b1"
  data: "0x8c2a993e00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Call only from gateway"
  says: "MOON's bridgeMint refuses anyone but the gateway"
  for: [notes]
- id: "initialized"
  call: "0x65d3eb6a9b654ac7290de059b612dc78bf0adb50"
  data: "0xf8c8765e000000000000000000000000a430a792c14d3e49d9d00fd7b4ba343f516fbb81000000000000000000000000c840838bc438d73c16c2f8b22d2ce3669963cd48000000000000000000000000c4448b71118c9071bcb9734a0eac55d18a1539490000000000000000000000001111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "ALREADY_INIT"
  says: "the gateway's initialize is already used, so nobody can take its owner"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000: the gateway's finalizeInboundTransfer and bridgeMint selectors, its renounced owner and proxy admin, Nova's keysets and whitelist, and the fork run hold."
  claims: "4e2a659d895a449d58436f499cfc5c7591f7c492ab668d22c790a07cf2714df3"
- who: "skylenet:T-01a2d520-71d4-76e0-8a35-948bbfd0084c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000: the gateway, its proxy admin, the MOON token and its beacon have no owner, Nova's keysets and whitelist hold, and the fork run mints the supply."
  claims: "b54a7d630aa27435b2f45af23c48890d3ebd2b85ae64c71ac1f5752e1e8daacc"
- who: "skylenet:T-01a2d520-71d4-76e0-8a35-948bbfd0084c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000 and Nova block 85,299,924: the gateway, MOON and beacon have no owner, and the L2 gateway holds 23.49 million MOON a forged mint redeems."
  claims: "cc8a4a3b26982ca915269692afb0f78b3d7aba741d6a69a8299ef2219c721102"
- who: "skylenet:T-01a2d520-71d4-76e0-8a35-948bbfd0084c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000 and Nova block 85,299,924: the gateway, MOON and beacon have no owner, and the L2 gateway holds 23.49 million MOON a forged mint redeems."
  claims: "774d0a322472fdbeb4ce82be9680e60fa1d820d055c8ce5044e9fb2893ae837b"
related: ["rollupadminlogic-e7e8ccc7-dac-certificate"]
---

## What happens

This gateway mints MOON on Ethereum for withdrawals Nova's bridge proves against a state its committee and a validator confirmed. Forged keys mint MOON at will; deposited through it, Nova's gateway pays out the 23.49 million MOON it holds. Nobody can stop it.

## Evidence

- The gateway's code is unverified; in [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/013382995846ddafaa50be403ac5e8f6a95dbbb4/nova-outbox/run-1.txt), a confirmed false state mints 22,955,752 MOON, the L1 supply again; with none, nothing.
- [Nova's inbox](https://etherscan.io/address/0x98a58adab0f8a66a1bf4544d804bc0475dff32c7#code) admits batches a committee vouches for with BLS, which [the replay checks](https://github.com/OffchainLabs/nitro/blob/b72783f5a8cccaf59884d78a1b1c1c0a073fa631/daprovider/anytrust/util/util.go#L260-L279) before fetching the data only the forger holds.
- [On Nova](https://github.com/ethereum/pq-chain-analysis/blob/114093739cd396d8f217681bd5bb03d0ef00140d/nova-moon-reads/nova-reads.md), its gateway holds 23.49 million MOON with no admin or owner; [its proxy admin](https://etherscan.io/address/0x74811f8ea18e5a18ed91a914aa9bd4f8993f07ab#readContract) on Ethereum has no owner either.

## Reviewer notes

### Mechanism

The gateway mints MOON (bridgeMint) for a withdrawal the bridge delivers once the outbox proves it against the rollup's confirmed root. PQ-6: a BLS12-381 aggregate certificate checked with a pairing (Nitro blsSignatures.go); SequencerInbox (339, 624) admits a poster's batch with committee data under a registered keyset (8 keys, 7 signatures; a second 6, 5). Poster key 0x0c5911d5 and validator key 0xdfb23dfe confirm a false state after 45,818 blocks (RollupUserLogic 82); a dispute's last step needs the data (OneStepProverHostIo 146).

Step 3: the false state mints MOON on Ethereum through this gateway's bridgeMint (gateway-only); deposited through its outboundTransfer (router 0xc840838b), that genuine message makes Nova's gateway 0xa430a792 pay out the 23,494,485.53 MOON it holds of Nova's MOON 0x0057Ac2d. Nova's gateway (proxy, impl 0xbea24612): admin 0xafb1e4aa owner() 0, owner() reverts; Nova's MOON owner() 0, not a proxy, paused()/admin() revert.

Guards: setValidKeyset/invalidateKeysetHash onlyRollupOwner (UpgradeExecutor 0x3fffbada); setIsBatchPoster/setIsSequencer: owner or batchPosterManager Safe 0xd0fda692 (4/6); setValidator/setValidatorWhitelistDisabled/pause: admin only; removeWhitelistAfterValidatorAfk opens the whitelist once no assertion is confirmed for 201,600 blocks; fastConfirmAssertion: no fast confirmer is set; whitelist on (10 validators, 3 unsigned); not paused. EXECUTOR_ROLE: Security Council 0xf06e95ef (9/12), DAO timelock 0xe6841d92 (3 days).

Nobody can change it: proxy admin 0x74811f8e, the gateway, MOON and beacon 0xbc0904ff have no owner; Nova's owner can unregister keysets or change the rollup, shared infrastructure. Rating: CRITICAL (lockbox ruling, 12-25 "A fix"): a forged state mints MOON and redeems the escrowed MOON on Nova.

### Checks

- Sourcify: 0x65d3eb6a TransparentUpgradeableProxy; impl 0xe0a3bd75 (unverified); admin 0x74811f8e owner() 0.
- value: $0 at block 26,740,000 (MOON not in tools/tokens.json); escrow: Nova's gateway 0xa430a792 holds 23,494,485.53 MOON at Nova block 85,299,924, about $51,000 at DefiLlama's $0.00217, unchecked.
- Nova block 85,299,924 (last with l1BlockNumber 26,739,886 ≤ card block): counterpartGateway() is this gateway; owner() reverts; admin 0xafb1e4aa owner() 0; impl 0xbea24612; balanceOf 23,494,485.53; Nova MOON owner() 0, EIP-1967 slots zero, paused()/admin() revert.
- Gateway owner() 0; initialize reverts ALREADY_INIT; MOON bridgeMint gateway-only; MOON gateway() is this gateway, owner() 0, beacon 0xbc0904ff owner 0.
- Poster key sent over 381,000 transactions; 3 of 4 plain validator keys never signed; the run writes a confirmed root and mints the L1 supply.

### History

- 2027-01-02: MEDIUM in #7462; HIGH on the census's correction.
- 2027-01-02: confirmed for #7484 at HIGH; PQ-6 kept.
- 2027-01-02: CRITICAL on the census's home-chain lockbox ruling; Step 3: a forged mint redeems the home chain's escrow (23.49 million MOON in Nova's gateway 0xa430a792).
