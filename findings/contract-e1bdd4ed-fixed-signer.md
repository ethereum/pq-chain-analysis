---
id: contract-e1bdd4ed-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe1bdd4ed2d2802a8e67977188b31491fb841771d#code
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
  args: ['0xe1bdd4ed2d2802a8e67977188b31491fb841771d']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xbd6b3d78416dba5d348ab35b6bb0341188edcc09'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x55ff32d12026aca7532ad13b1098bc1b2a89e221"
  data: "0xde523cf3"
  is: "0x000000000000000000000000841f358ab457488a468fe0456de37899f5d570e3"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x841f358ab457488a468fe0456de37899f5d570e3"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000164756e6701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000055ff32d12026aca7532ad13b1098bc1b2a89e22100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000001a410fca0002b4218d3db7445262898a43ee51a10000000000000000000000007d158f2788af187c87fc7029abb5f04964af24df000000000000000000000000e1bdd4ed2d2802a8e67977188b31491fb841771d"
  at: 26700000
  says: "0x841f358a wants three of its three modules, 0xe1bdd4ed among them"
  for: [evidence-3, what, justification]
- id: money-holds-55ff32-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x55ff32d12026aca7532ad13b1098bc1b2a89e221"]
  is: "104427930957897869"
  at: 26700000
  says: "the route 0x55ff32d1 holds 0.1044 ETH"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x55ff32d12026aca7532ad13b1098bc1b2a89e221"
  data: "0x0e72cc06000000000000000000000000e1bdd4ed2d2802a8e67977188b31491fb841771d"
  from: "0xbd6b3d78416dba5d348ab35b6bb0341188edcc09"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x55ff32d12026aca7532ad13b1098bc1b2a89e221"
  data: "0x0e72cc06000000000000000000000000e1bdd4ed2d2802a8e67977188b31491fb841771d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x18699aef9f22be06e5d5c4d924581e78a1935179", "0xa41ed5bc53873a441731bee7edb5a34a87c92037", "0xc99261f2d1aab4ef4ccc077063e777cc2bbcd9d2"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  has: "00000000000000000000000018699aef9f22be06e5d5c4d924581e78a1935179000000000000000000000000a41ed5bc53873a441731bee7edb5a34a87c92037000000000000000000000000c99261f2d1aab4ef4ccc077063e777cc2bbcd9d2"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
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
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc2faf853213216fb318cd0a8640e288081d01d03419d91107d5ed44334b385adc2aec53059f8ebff1864fe55c7f1fd1a78e73221ddac09807e1925c5ca3ce2f4000000483bd845bff513537e65684ac8b39d51c18be269d66da139cc0bb3010e2369dc88045821c7765226a1d97f077065e46cfdfa8fd169240273a9167cc4b2cd8ad2b21ceb7e8c476a2b005c1439064c3258181100c3f047d6b04c1a19a84c7b51fd6c1006bd201344c7e5f5c3ddaaf478f9903288887d9437d8e5eeddc29ad0c846a82f1b", "0x030000004864756e675cb0037ac700f772a1b4aaa451d12dfe189dfac452ec33c62c81f44d8415deab0000000100000000000000000000000055ff32d12026aca7532ad13b1098bc1b2a89e2210000000000000000000000008ca569600a8cd09177d255cbbc9c5202439be92b00000000000000000000000000000000000000000000000006d57688dce665e7"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xe1bdd4ed2d2802a8e67977188b31491fb841771d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc2faf853213216fb318cd0a8640e288081d01d03419d91107d5ed44334b385adc2aec53059f8ebff1864fe55c7f1fd1a78e73221ddac09807e1925c5ca3ce2f4000000483bd845bff513537e65684ac8b39d51c18be269d66da139cc0bb3010e2369dc88045821c7765226a1d87f077065e46cfdfa8fd169240273a9167cc4b2cd8ad2b21ceb7e8c476a2b005c1439064c3258181100c3f047d6b04c1a19a84c7b51fd6c1006bd201344c7e5f5c3ddaaf478f9903288887d9437d8e5eeddc29ad0c846a82f1b", "0x030000004864756e675cb0037ac700f772a1b4aaa451d12dfe189dfac452ec33c62c81f44d8415deab0000000100000000000000000000000055ff32d12026aca7532ad13b1098bc1b2a89e2210000000000000000000000008ca569600a8cd09177d255cbbc9c5202439be92b00000000000000000000000000000000000000000000000006d57688dce665e7"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xf93114c43c1705f69123ec6b6a0de632b8f960d5cfdf4109991785eb0388560b"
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
  code: "0x18699aef9f22be06e5d5c4d924581e78a1935179"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xa41ed5bc53873a441731bee7edb5a34a87c92037"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xc99261f2d1aab4ef4ccc077063e777cc2bbcd9d2"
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
  call: '0x55ff32d12026aca7532ad13b1098bc1b2a89e221'
  fn: interchainSecurityModule()(address)
  is: '0x841f358ab457488a468fe0456de37899f5d570e3'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x841f358ab457488a468fe0456de37899f5d570e3'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000004864756e675cb0037ac700f772a1b4aaa451d12dfe189dfac452ec33c62c81f44d8415deab0000000100000000000000000000000055ff32d12026aca7532ad13b1098bc1b2a89e2210000000000000000000000008ca569600a8cd09177d255cbbc9c5202439be92b00000000000000000000000000000000000000000000000006d57688dce665e7'
  is:
  - - '0x1a410fca0002b4218d3db7445262898a43ee51a1'
    - '0x7d158f2788af187c87fc7029abb5f04964af24df'
    - '0xe1bdd4ed2d2802a8e67977188b31491fb841771d'
  - 3
  says: the module's tree includes 0xe1bdd4ed2d2802a8e67977188b31491fb841771d for this origin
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
  claims: "26673b699f82be5b46196431b3dce61d3bb4d51157c13df20b6e6c623365cab1"
- who: "skylenet:T-01a2bf16-6628-7608-8329-4e03ceb26090, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 21 folder 01 on #6034 (comment 8169036985), for claims dc06d62f9550; the census (CPerezz:census-01a28342) ran the node part. The reader: 3 validators/2-of-3, route tree 3-of-3, owner switch and delivered-message replay all match the checks."
  claims: "5b3a3c0c79132ca318e2b365a7fc81f819fedc576fd1d40653c705ff974f95cd"
---

## What happens

This Hyperlane module passes messages from chain 1685417575 only when two of its three fixed validators sign. One token route relies on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xe1bdd4ed2d2802a8e67977188b31491fb841771d#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xf93114c43c1705f69123ec6b6a0de632b8f960d5cfdf4109991785eb0388560b) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x55ff32d12026aca7532ad13b1098bc1b2a89e221#code) accepts no message from chain 1685417575 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1685417575 for recipient 0x55ff32d12026aca7532ad13b1098bc1b2a89e221. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,407,858.

- Route check: Routes naming it at the block: HypNative 0x55ff32d12026aca7532ad13b1098bc1b2a89e221. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
