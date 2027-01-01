---
id: contract-062e4f7e-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if one of three fixed validators takes real code"
status: confirmed
severity: HIGH
justification: "If one of three validators takes real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717#code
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
action: "Upgrade every contract that relies on this module to use one with other validators before one moves to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x48670b46380fe1645f0e3e821a25162db2589d19'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x48670b46380fe1645f0e3e821a25162db2589d19'
  fn: getOwners()(address[])
  is: ["0x9ae9f1e2eb39604e77fc60b54646ab12b66b7fbb", "0xa00baef9adb918bf57a124ec0ca469b68362ee3a", "0xa10f81bcaa44135fd15f15446b4e7531b753e698", "0xcf4d90c0ce49e0db337b3bd8042916145d5387be", "0x9ced0724b8b93c2c7ce6c6c314d21cbf88d93687"]
  at: 26700000
  says: "the Safe has 5 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100006313010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100006313010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009c3ad71fdc00c359f95dad734e390384785281a0"
  at: 26700000
  says: "for a message from Fluent, 0x5777ee08 hands the check to 0x9c3ad71f"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9c3ad71fdc00c359f95dad734e390384785281a0"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100006313010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e071700000000000000000000000008d3c8c05e16e0f88b02d043768fd80056e654d2"
  at: 26700000
  says: "0x9c3ad71f wants one of its two modules, 0x062e4f7e among them"
  for: [evidence-3, what, justification]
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
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x4f1ef28600000000000000000000000023b7fd5ad5e4fdce30796e887086bcc749da421a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  is: "0x"
  at: 26700000
  says: "the admin of the route 0xfcc1d596 can upgrade it"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x4f1ef28600000000000000000000000023b7fd5ad5e4fdce30796e887086bcc749da421a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x6a07e3406536d3a117f41850e69c70961d002efe", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 3 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000006a07e3406536d3a117f41850e69c70961d002efe000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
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
  call: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000000dc95af5156fb0cc34a8c9bd646b748b9989a956eae7a52ecea3fcf248094ed45410cf6fbf3a821c7bf912d8508e83ad34c0f38e0000165d84adcb137e502b83d7bd525b8b3e8f592789a72827214b2fcb2d4513589be82608c47561658eb56da48a5c0a34abacbe7ce7c165c143ebe3d47f069a431313fe1c1babfd8292005728934bf56d99d2712ff8f38f028d075b11dcec56c660269b317c1ecee28b3cd3871e33a20d41b91e114444ed8df2cd8c62cfc9df3543f4f5901b4069c4b73d27f325c61a8912f8e6b540c5bd7f611399dd102f6045495d30e7927b8dd0c506f86a5dda259293c8567fb001e833111ec71595283da0c73f61d7641b", "0x030000165d00006313000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32b842d7e3b0750cfbcdaa30b04fd5f7b98cad9a691a48516d7ee713bea8b98ca80000000000000000000001013163538b06bd0abfb53ef58f78747fd32ae0b91656504dd03f1ab19ab93591ddbaeb99a100000000000000000000000011dd0f2000000000000000000000000011cdcce000000000000000000000000012e9b6c507ed27eae9cc55910b862de26925827b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000000dc95af5156fb0cc34a8c9bd646b748b9989a956eae7a52ecea3fcf248094ed45410cf6fbf3a821c7bf912d8508e83ad34c0f38e0000165d84adcb137e502b83d7bd525b8b3e8f592789a72827214b2fcb2d4513589be82608c47561658eb56da58a5c0a34abacbe7ce7c165c143ebe3d47f069a431313fe1c1babfd8292005728934bf56d99d2712ff8f38f028d075b11dcec56c660269b317c1ecee28b3cd3871e33a20d41b91e114444ed8df2cd8c62cfc9df3543f4f5901b4069c4b73d27f325c61a8912f8e6b540c5bd7f611399dd102f6045495d30e7927b8dd0c506f86a5dda259293c8567fb001e833111ec71595283da0c73f61d7641b", "0x030000165d00006313000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32b842d7e3b0750cfbcdaa30b04fd5f7b98cad9a691a48516d7ee713bea8b98ca80000000000000000000001013163538b06bd0abfb53ef58f78747fd32ae0b91656504dd03f1ab19ab93591ddbaeb99a100000000000000000000000011dd0f2000000000000000000000000011cdcce000000000000000000000000012e9b6c507ed27eae9cc55910b862de26925827b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xf3abe8b01e5e4fb63a87247ab9886a98439793f64241be41e0daa27e177c266d"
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
  code: "0x6a07e3406536d3a117f41850e69c70961d002efe"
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
  claims: "fe74081536fc0e21ec9d8f7cd4d077c7559294ca5dfdcce2ce9b0b5cd7fab6d0"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 13 on #6034 (comment 8167293496), for claims 27e263efcdcc; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 3/threshold 3, path checks, upgrade of 0xfcc1d596 by Safe 3/5, and the 156.3M M check match."
  claims: "e088e9ea5d425ce71aa35169111d3f26c1e8d6e513fc8c8a94ba87ba4008ec1c"
---

## What happens

This Hyperlane module passes messages from Fluent only when all three of its fixed validators sign. One contract holding or paying out users' tokens relies on it. If one takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live admin can upgrade it.

## Evidence

- [The module](https://etherscan.io/address/0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717#code) returns three validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xf3abe8b01e5e4fb63a87247ab9886a98439793f64241be41e0daa27e177c266d) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xfcc1d596ad6cab0b5394eaa447d8626813180f32#code) accepts no message from Fluent that this module's validators have not signed; its admin can upgrade it.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 25363 for recipient 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. One of them holds or pays out tokens and can't pass a message once these validators are gone. It can change its module (by an upgrade). The last one holds no tokens and has no switch of its own. Rated HIGH by most of them (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,694,520.
- Routes at block 26,690,000: 0xfcc1d596ad6cab0b5394eaa447d8626813180f32 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
