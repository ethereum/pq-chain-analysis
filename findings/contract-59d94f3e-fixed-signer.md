---
id: contract-59d94f3e-fixed-signer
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
  address: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x59d94f3e44dacf6d62977838d1db93383dbfd455#code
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
  args: ['0x59d94f3e44dacf6d62977838d1db93383dbfd455']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  call: '0x1f6327208f6b682deb1de14b2faf52804ed69692'
  fn: getData(bytes32)(bytes)
  args: ['0x4b80742de2bf82acb3630000a3f6b9c3c1d2b2d49e8fa8abca49c4286150b525']
  is: '0x00000000000000000000000000000000000000000000000000000000007f3f06'
  at: 26700000
  says: "the route's owner is a Universal Profile that lets the Safe 0xa3f6b9c3 make any call in its name (the permission bits 0x400 and 0x800)"
  for: [justification, action, notes]
- id: actor-threshold
  call: '0xa3f6b9c3c1d2b2d49e8fa8abca49c4286150b525'
  fn: getThreshold()(uint256)
  is: '1'
  at: 26700000
  says: "that Safe acts on one owner's approval"
  for: [justification, action, notes]
- id: actor-owners
  call: "0xa3f6b9c3c1d2b2d49e8fa8abca49c4286150b525"
  fn: "getOwners()(address[])"
  is: ["0x0dfed68613a8a99ae14e3550c2f8c34311079584"]
  at: 26700000
  says: "the Safe has 1 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0c2e4f894d4cd33626e33b24582559f3156e1ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0c2e4f894d4cd33626e33b24582559f3156e1ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007192d55c88f1b5b0e00fe9189db721981bbde37b"
  at: 26700000
  says: "for a message from LUKSO, 0x5777ee08 hands the check to 0x7192d55c"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x7192d55c88f1b5b0e00fe9189db721981bbde37b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0c2e4f894d4cd33626e33b24582559f3156e1ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005016fe59fa8d2d96687eb9b4a552e09fbd0d9c9100000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd455"
  at: 26700000
  says: "0x7192d55c wants one of its two modules, 0x59d94f3e among them"
  for: [evidence-3, what, justification]
- id: money-holds-e0c2e4-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"]
  is: "20929259864"
  at: 26700000
  says: "the route 0xe0c2e4f8 holds 20,929.2599 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"
  data: "0x0e72cc0600000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd455"
  from: "0x1f6327208f6b682deb1de14b2faf52804ed69692"
  is: "0x"
  at: 26700000
  says: "the owner of the route 0xe0c2e4f8 names another module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xe0c2e4f894d4cd33626e33b24582559f3156e1ab"
  data: "0x0e72cc0600000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd455"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x101ce77261245140a0871f9407d6233c8230ec47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  has: "000000000000000000000000101ce77261245140a0871f9407d6233c8230ec47000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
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
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000062200d92df6bb7ba89ce4d6800110450f94784e2cdb7a85e9c5a624ea4a4eab5374a8c4e7d70821c658886284b0940520f805e500000a3841ea359f2788dad18548d8c0430d16ec02f597a5c119e6b05890225b5ae88af6440886469bc101d8d5a17bb4b1812ff6b5dab2860e019454bd660ab171cba3111c1d1d793595574f46fb4220097ccbec18a30d46e945f5077a88c9a07ef55a2d137113e8bcc0bfb69cd0953d0911e3f1be2fd2344e35d835d6ccc42658a7c8a7a31c", "0x0300000a390000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab0598000000000000000000000000ddddd970e8f3fe621c2b8ad25a9ed15fd7988f7b0000000000000000000000000000000000000000000000135ce09ca1a2e8f7a0"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000062200d92df6bb7ba89ce4d6800110450f94784e2cdb7a85e9c5a624ea4a4eab5374a8c4e7d70821c658886284b0940520f805e500000a3841ea359f2788dad18548d8c0430d16ec02f597a5c119e6b05890225b5ae88af6440886469bc101d8d4a17bb4b1812ff6b5dab2860e019454bd660ab171cba3111c1d1d793595574f46fb4220097ccbec18a30d46e945f5077a88c9a07ef55a2d137113e8bcc0bfb69cd0953d0911e3f1be2fd2344e35d835d6ccc42658a7c8a7a31c", "0x0300000a390000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab0598000000000000000000000000ddddd970e8f3fe621c2b8ad25a9ed15fd7988f7b0000000000000000000000000000000000000000000000135ce09ca1a2e8f7a0"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x1528e6cacd897fb318b185156d816e6e036e112c78b9dfe990ea946ef5986c79"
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
  code: "0x101ce77261245140a0871f9407d6233c8230ec47"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  claims: "e7416c28b201eb7d34199e624c4cd99e7ec00dae7087b14fc729a5cbc2c1b357"
- who: "skylenet:T-01a2bf16-6628-7608-8329-4e03ceb26090, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 21 folder 02 on #6034 (comment 8169036985), for claims d6330b0089fb; the census (CPerezz:census-01a28342) ran the node part. The reader: 3 validators/2-of-3, route tree 2-of-2 then 1-of-2, UP/Safe threshold and owners read, 20,929.26 USDC."
  claims: "709f917c793db78b3c9935433f952ad76135fcc1e36b3f0f9643a9f5d2d81623"
---

## What happens

This Hyperlane module passes messages from LUKSO only when two of its three fixed validators sign. Seven token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x59d94f3e44dacf6d62977838d1db93383dbfd455#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x1528e6cacd897fb318b185156d816e6e036e112c78b9dfe990ea946ef5986c79) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xe0c2e4f894d4cd33626e33b24582559f3156e1ab#code) accepts no message from LUKSO that this module's validators have not signed; a live owner can point the check at another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42 for recipient 0xc210b2cb65ed3484892167f5e05f7ab496ab0598. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 8 reach this module. 7 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 7 by a setting of the owner's. 1 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds nothing itself.

### Checks

- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,971.
- Routes at block 26,690,000: 0xc210b2cb65ed3484892167f5e05f7ab496ab0598, 0xbadd47da87b2c3d78d073301a2c365975b04c15a, 0xe0c2e4f894d4cd33626e33b24582559f3156e1ab name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: the switching Safe's owner read (#6034).
