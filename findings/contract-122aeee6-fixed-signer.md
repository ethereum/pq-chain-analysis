---
id: contract-122aeee6-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of six fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of six validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x122aeee6f2118bebdb1f862b9b7eaaf72444f016#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x122aeee6f2118bebdb1f862b9b7eaaf72444f016']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-proposer
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b']
  is: 'true'
  at: 26700000
  says: "a Safe may schedule the change in the timelock that owns the route"
  for: [justification, action, notes]
- id: actor-executor
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63', '0x0000000000000000000000000000000000000000']
  is: 'true'
  at: 26700000
  says: "anyone may execute it after the delay"
  for: [justification, action, notes]
- id: actor-delay
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: getMinDelay()(uint256)
  is: '86400'
  at: 26700000
  says: "the timelock's delay, 24 hours"
  for: [justification, action, notes]
- id: actor-safe-threshold
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the proposer is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-safe-owners
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getOwners()(address[])
  is: ["0x6c3c260e03f12cf3996f511cdc6f6871c429c613", "0xe8ee742a454a5ea53c19b3e68790ee602be2e17b", "0xe94af0a0c085d40a2a2e7e928ebdd5600181495c"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000003801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  at: 26700000
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000003801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000f02aa0f41fbdbfef1bc6fc668ef8cd187eba4eb8"
  at: 26700000
  says: "for a message from Binance Smart Chain, 0xcb0407ec hands the check to 0xf02aa0f4"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xf02aa0f41fbdbfef1bc6fc668ef8cd187eba4eb8"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000003801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000122aeee6f2118bebdb1f862b9b7eaaf72444f016000000000000000000000000d40819044ccc8e70b1631bfd7e587c966c7cb49d"
  at: 26700000
  says: "0xf02aa0f4 wants one of its two modules, 0x122aeee6 among them"
  for: [evidence-3, what, justification]
- id: money-holds-25c147
  call: "0xfc82bb4ba86045af6f327323a46e80412b91b27d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"]
  is: "13050260693049253952"
  at: 26700000
  says: "the route 0x25c147bd holds 13.05 PROM"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"
  data: "0x0e72cc06000000000000000000000000122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"
  data: "0x0e72cc06000000000000000000000000122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x24c1506142b2c859aee36474e59ace09784f71e8", "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x570af9b7b36568c8877eebba6c6727aa9dab7268", "0xc67789546a7a983bf06453425231ab71c119153f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca400000000000000000000000024c1506142b2c859aee36474e59ace09784f71e80000000000000000000000002d74f6edfd08261c927ddb6cb37af57ab89f0eff0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000570af9b7b36568c8877eebba6c6727aa9dab7268000000000000000000000000c67789546a7a983bf06453425231ab71c119153f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f2600462c85591e866527371fa333ae7c346d093ee3d9bff7487c9416f762e9f745000694edd7e0d6113e93e1652c73a844b7fc112d381265490fafe1330cc41af453a6d8c30dd5272d95c08fd0f0b7d8e7e89a19a9c07a016334a1ec27cb28eb7f863941dd1c6f835173ed3c00e2cee9de15fe32b95c309c215ea7fb4cd256a6b18bb03ec7836237b33904a7bfd35a28fcfdf1def11fa8ae3df52883d796893d610c30ec23841c60e2863575cd731d831a2f754bce32a4193e0ee851da5dc72730662e5a6269416ba1688fd9edc8b6097f09fa54d252baae261c1ccb558b4c0eb9cfae6cdaca361b13556fa29d223382b5a2c5a8c403c8b24f4c99feba8659325a0e5bcdba35ad5743b07699336c1b5439ac64c09d32a52dd1f3269f31a02e09072aada5daa12fad1b", "0x0300069be800000038000000000000000000000000a83e1e21e82038e425e7a47ad7c2e059d7f1cae60000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f8000000000000000000000000199737907e02dda6970677eec41fedaddec3c5390000000000000000000000000000000000000000000000004e83f8e25176d505"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f2600462c85591e866527371fa333ae7c346d093ee3d9bff7487c9416f762e9f745000694edd7e0d6113e93e1652c73a844b7fc112d381265490fafe1330cc41af453a6d8c30dd5272d95c08fd0f1b7d8e7e89a19a9c07a016334a1ec27cb28eb7f863941dd1c6f835173ed3c00e2cee9de15fe32b95c309c215ea7fb4cd256a6b18bb03ec7836237b33904a7bfd35a28fcfdf1def11fa8ae3df52883d796893d610c30ec23841c60e2863575cd731d831a2f754bce32a4193e0ee851da5dc72730662e5a6269416ba1688fd9edc8b6097f09fa54d252baae261c1ccb558b4c0eb9cfae6cdaca361b13556fa29d223382b5a2c5a8c403c8b24f4c99feba8659325a0e5bcdba35ad5743b07699336c1b5439ac64c09d32a52dd1f3269f31a02e09072aada5daa12fad1b", "0x0300069be800000038000000000000000000000000a83e1e21e82038e425e7a47ad7c2e059d7f1cae60000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f8000000000000000000000000199737907e02dda6970677eec41fedaddec3c5390000000000000000000000000000000000000000000000004e83f8e25176d505"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xfd2a23b332106ce41955828d77d6f7107a8b7bc1553a788360bc58566d6df856"
  to: "0x199737907e02dda6970677eec41fedaddec3c539"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "validator-1"
  code: "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x24c1506142b2c859aee36474e59ace09784f71e8"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0x570af9b7b36568c8877eebba6c6727aa9dab7268"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "validator-6"
  code: "0xc67789546a7a983bf06453425231ab71c119153f"
  is: "empty"
  says: "validator 6 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: delivered-log
  logs: "0xc005dc82818d67af737725bd4bf75435d065d239"
  topic: "0x1cae38cdd3d3919489272725a5ae62a4f48b2989b0dae843d3c279fee18073a9"
  topics: ["0x19bf7423c5bd2fe873bb4c03ca032b6f192f3c2e6b7301998a0aa1c285dc96a6"]
  from: 26670434
  to: 26670434
  count: 1
  says: "in that transaction's block the Mailbox logged this message, by its id, as processed; the call came through another contract"
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "8f1a7c7033f8218f8048f963f37735f05340368896bd576bee57508c5e97a075"
- who: "skylenet:T-01a2bf91-a1bd-751a-b94e-e060b4bf555c, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 29 folder 02 on #6034 (comment 8171952011), for claims 58dc11a83213; the census (CPerezz:census-01a28342) ran the node part. The reader: Six validators, threshold four; no owner or setter; the delivered message verifies, an altered one fails; route and owner switch checked"
  claims: "dc774e38b409ae858529911b3acc1bc842434c783870665ec40d6dc800eab421"
---

## What happens

This Hyperlane module passes messages from BNB Chain only when four of its six fixed validators sign. Four token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x122aeee6f2118bebdb1f862b9b7eaaf72444f016#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xfd2a23b332106ce41955828d77d6f7107a8b7bc1553a788360bc58566d6df856) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8#code) accepts no message from BNB Chain that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: verify is a view that any contract or account can call; a relayer delivers the messages; the recipient is who loses. The message re-run here came from domain 56 for recipient 0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 4 reach this module. 4 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 4 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- Sourcify and Routescan for 0x122aeee6f2118bebdb1f862b9b7eaaf72444f016: not verified
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,670,434.
- Routes at block 26,690,000: 0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: the Mailbox's own log of the delivery is now a check (#6034).
