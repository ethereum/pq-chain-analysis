---
id: contract-c81a3450-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc81a345004b8d3d681b271bf0f5b37a2ae99123e#code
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
- id: routing-safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  at: 26700000
  says: "Hyperlane's Safe acts on 6 of its owners' approvals"
  for: [notes]
- id: routing-safe-owners
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getOwners()(address[])
  is: ["0x67476b5f4f7a812b11d1b25d574376a24d3e9349", "0x3b548e88ba3259a6f45deea91449cdda5cf164b3", "0x861fc61a961f8afdf115b8de274101b9ecea2f26", "0x82950a6356316272df1928c72f5f0a44d9673c88", "0x8c9b09eb2312311bcabc4069ea2329c734e770cd", "0x29ff839f1e3322f8408a25ad29f5092d3a734779", "0x3247fc16763c340eefc1e60eda172ef9db7c96b6", "0x2f43ac3cd6a22e4ba20d3d18d116b1f9420ed84b", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"]
  at: 26700000
  says: "that Safe has 10 owners"
  for: [notes]
- id: routing-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  at: 26700000
  says: "Hyperlane's Safe owns the default routing, so it can name another module there"
  for: [notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc81a345004b8d3d681b271bf0f5b37a2ae99123e']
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003e701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003e701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000313230333b25ae66ad0299edff4b1487c5ee5267"
  at: 26700000
  says: "for a message from HyperEVM, 0x5777ee08 hands the check to 0x31323033"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x313230333b25ae66ad0299edff4b1487c5ee5267"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003e701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b132f197e02acf6f7654376856acdb680c4bc9b9000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e"
  at: 26700000
  says: "0x31323033 wants one of its two modules, 0xc81a3450 among them"
  for: [evidence-3, what, justification]
- id: money-holds-38d447-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"]
  is: "513485582361178691217"
  at: 26700000
  says: "the route 0x38d44769 holds 513.4856 ETH"
  for: [what, justification, notes]
- id: money-m-held
  call: "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"]
  is: "156312609508730"
  at: 26700000
  says: "M0's HubPortal holds 156,312,609.51 M"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc06000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e"
  from: "0x738bb9f27b5757797ba730390b4e43a9f4c2a011"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc06000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x04d949c615c9976f89595ddcb9008c92f8ba7278", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  has: "00000000000000000000000004d949c615c9976f89595ddcb9008c92f8ba72780000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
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
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000003862a9b1acd89245a59002c2a08658ec1d5690e3159842ed529a5d747afaa8e2a8cbd2fdae8871e8e072df6dfd5ae58f2f56e57f00006bc0b5f300c3c9b35e866db50e9dcc5a97c8d8e74f01c5b271ae27a14f15c51a148f18feaa1edb631f7e70d048b6cd85cbd1881d873aca762158e34b1207f40265c51bd5a5d178aba2df83d89de259c837dcbac96e7c3275c5e53f6a7785b4363f08686daaf69a0ebadd5fa4664a555f2a3f7e511bd6082708b6c1d38344e7f2760d361b", "0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000003862a9b1acd89245a59002c2a08658ec1d5690e3159842ed529a5d747afaa8e2a8cbd2fdae8871e8e072df6dfd5ae58f2f56e57f00006bc0b5f300c3c9b35e866db50e9dcc5a97c8d8e74f01c5b271ae27a14f15c51a148f18feaa1edb631f7e71d048b6cd85cbd1881d873aca762158e34b1207f40265c51bd5a5d178aba2df83d89de259c837dcbac96e7c3275c5e53f6a7785b4363f08686daaf69a0ebadd5fa4664a555f2a3f7e511bd6082708b6c1d38344e7f2760d361b", "0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x58d6f9179333bbb50f4e6b2fe1fc7026725a35b516533f73733d08ca285ca7ea"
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
  code: "0x04d949c615c9976f89595ddcb9008c92f8ba7278"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
  is: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  says: the routing module sends this origin to 0x313230333b25ae66ad0299edff4b1487c5ee5267
  for:
  - notes
- id: route-step-3
  call: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
  is:
  - - '0xb132f197e02acf6f7654376856acdb680c4bc9b9'
    - '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  - 1
  says: the module's tree includes 0xc81a345004b8d3d681b271bf0f5b37a2ae99123e for this origin
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "947316dd00fc1e9d2433835b0edb727d45b0946a4d865414293a0a765d7c316a"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 05 on #6034 (comment 8167293496), for claims c4332e4fd592; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 3/threshold 2, path checks, route switch by Safe 2/3 and Hyperlane Safe 6/10, money checks match."
  claims: "e870c03f39a8823bf79d046e0740256445bf44f0eab452a30bed4128940089ee"
---

## What happens

This Hyperlane module passes messages from HyperEVM only when two of its three fixed validators sign. 15 token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xc81a345004b8d3d681b271bf0f5b37a2ae99123e#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x58d6f9179333bbb50f4e6b2fe1fc7026725a35b516533f73733d08ca285ca7ea) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a#code) accepts no message from HyperEVM that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 999 for recipient 0xec08fb4647f3f50d1162a578d481266687c60fc5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-20cdc857-multisig-ism-validators`, `hypnative-38d44769-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 37 reach this module. 15 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 15 by a setting of the owner's. 21 more rely on it alone and are other kinds of contract, 9 of them provers that pay solvers back: 2 by a setting of the owner's, 1 by an upgrade, 18 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 1 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,671,954.


### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
