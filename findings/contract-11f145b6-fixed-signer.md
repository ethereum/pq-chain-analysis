---
id: contract-11f145b6-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of four fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of four validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x11f145b615f8f7854bdbe08727b7e90fcdf55bec#code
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
  args: ['0x11f145b615f8f7854bdbe08727b7e90fcdf55bec']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  fn: getOwners()(address[])
  is: ["0x48eb956fb314382db8d5a697dadfea3d13ec23a6", "0x773f76da6009922be1115d9fc4083cbedfca2869", "0xe3a6cbd386532cba94ab6422303d3cf7188241b6"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b357df70cc6ece91d012b9c028a5dafbc767fa71"
  at: 26700000
  says: "for a message from Aleo, 0x5777ee08 hands the check to 0xb357df70"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xb357df70cc6ece91d012b9c028a5dafbc767fa71"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000011f145b615f8f7854bdbe08727b7e90fcdf55bec0000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  at: 26700000
  says: "0xb357df70 wants one of its two modules, 0x11f145b6 among them"
  for: [evidence-3, what, justification]
- id: money-holds-38d447-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"]
  is: "513485582361178691217"
  at: 26700000
  says: "the route 0x38d44769 holds 513.4856 ETH"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc0600000000000000000000000011f145b615f8f7854bdbe08727b7e90fcdf55bec"
  from: "0x738bb9f27b5757797ba730390b4e43a9f4c2a011"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc0600000000000000000000000011f145b615f8f7854bdbe08727b7e90fcdf55bec"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x98ea4149045841d5d0423198bc3ad754227e8185", "0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000098ea4149045841d5d0423198bc3ad754227e81850000000000000000000000009a400971b5ae35bafb9d0bfaba49b45cdac6e8ef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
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
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x21b2cb9408366f995752f33990fdd2c052d4efea6cb31c92bcb0ad3379c2ec1019b562b309d886bc9d00cda58c1836744dd5a4b92f06bc2212630dac85d6c2ed00000b870f015f671a7220bb883715bca14e75d7e8ec3d6d94a7b36c8f1eaca5b8f542cd5c26049dbbcadc7ce6b9f06eb444c0fa1dcf630f30c5f074cbf985d46f3fcea71b04965774560a38d310f295a3cc804ddab1c0d86300aaafaec65fefdb1e3225e615797aa646ee49a2bb08f2d867c01f9bc318d7f8e0fa76dd2fc46df8c265c6971b6b229da2ae5c3570a98a08c1b02b4c215a441fd90c57618b39008346ff8214597aac1c47a53271072caa80591cac64cc0abbeaa0c8cb49d2cd1b3674706fee481b", "0x0300000b87616c656f9ead2dff315bc231ba480bb07f088bec3726e78da0c6ee73aeb53d931e801d1200000001000000000000000000000000516e156e987175d74614cc2bc960f148a610f0b3000000000000000000000000203f6c61440dc84876060598b0e9cf86a48282ee0000000000000000000000000000000000000000000001019d03a2a426552d36000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x21b2cb9408366f995752f33990fdd2c052d4efea6cb31c92bcb0ad3379c2ec1019b562b309d886bc9d00cda58c1836744dd5a4b92f06bc2212630dac85d6c2ed00000b870f015f671a7220bb883715bca14e75d7e8ec3d6d94a7b36c8f1eaca5b8f542cd5c26049dbbcadc7ce7b9f06eb444c0fa1dcf630f30c5f074cbf985d46f3fcea71b04965774560a38d310f295a3cc804ddab1c0d86300aaafaec65fefdb1e3225e615797aa646ee49a2bb08f2d867c01f9bc318d7f8e0fa76dd2fc46df8c265c6971b6b229da2ae5c3570a98a08c1b02b4c215a441fd90c57618b39008346ff8214597aac1c47a53271072caa80591cac64cc0abbeaa0c8cb49d2cd1b3674706fee481b", "0x0300000b87616c656f9ead2dff315bc231ba480bb07f088bec3726e78da0c6ee73aeb53d931e801d1200000001000000000000000000000000516e156e987175d74614cc2bc960f148a610f0b3000000000000000000000000203f6c61440dc84876060598b0e9cf86a48282ee0000000000000000000000000000000000000000000001019d03a2a426552d36000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x834e2bb38258d1b7001c601387021e2c6c693bcd9eeda1f1715a38f438edc52f"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x98ea4149045841d5d0423198bc3ad754227e8185"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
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
  claims: "1d901344b6a238da46b1b11d4f7068ee9b4aec13194c41ddf1549c1d7821252f"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 08 on #6034 (comment 8167293496), for claims bf8be4f0b994; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 4/threshold 3, path checks, route switch by Safe 2/3, and the 513.4856 ETH check match."
  claims: "62637f7b4a63e7f1a9ef27690f20aa09f58f3a21ef5cf7fdb237085757e906c5"
---

## What happens

This Hyperlane module passes messages from Aleo only when three of its four fixed validators sign. Ten token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x11f145b615f8f7854bdbe08727b7e90fcdf55bec#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x834e2bb38258d1b7001c601387021e2c6c693bcd9eeda1f1715a38f438edc52f) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a#code) accepts no message from Aleo that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1634493807 for recipient 0x516e156e987175d74614cc2bc960f148a610f0b3. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-20cdc857-multisig-ism-validators`, `hypnative-38d44769-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 12 reach this module. 10 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 10 by a setting of the owner's. 2 more rely on it alone and are other kinds of contract: 2 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
