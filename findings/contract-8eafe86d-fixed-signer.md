---
id: contract-8eafe86d-fixed-signer
format: 2
title: "Hyperlane module refuses messages if two of four fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its four validators are fixed in its code; if two take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60#code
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
impact: liveness
unfixed: third-party
action: "Move the routes that use this module to a new one before its validators' accounts take real code."
evidence_level: source
checks:
- id: "vt"
  call: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d", "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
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
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - evidence-3
  - justification
- id: "zero"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a500062cf93661e780acdab11e4a5364011a57a886be88a8f9804420a08e2d8dbac64e291bf045d398b2496a2d710af7bd3784cc6a69de4ad404efc79b57387808abe05b6fad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d305775783b31be6c2d1f9d4a075df5f250bda3785d09031ea815b1ba6d4256d080f9b4e3c987693eccd52f39db188bbbd9deb570595736eb6f6053976a2cc36d18943ce78744dc0ccc5673a0004e082edf286e85f0ce26b657321cc90abf5115f9f7388bc1f0974eabdd32ccaa044e8d388830ef26716f3121611bfc453ddca133b5d9db1c9aa9238d7dd1bf69a0e0abb208b9896f2c2e444a8664f2cb3a2abb899867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e077766c1db6bd2abd45dcdbfbb0fb33c09bb9ee0ec49f31aabfd7731bc2b9ef5599b84bcd970c228ad52183a90e5a59a654e0df0293f245c7ae4bb5afcb820ac23490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99c32dd7a4b5386542f2766c8aade83a4eb62beb586d6129f5c1d6a2ff088ab54845c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981f8726fb73edb7b8c98985031bcde84da99bcf2e44c72f0dc2621a113ad62b6ce187844650e9442ccee2a4fa7ef570adcb79cd1764bb4a60f5971ea049dbd9bedfb46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900062cf965c1d030cb6ff2fe72031868821443e2fcb18f78e84f26b3d54db065e1e18f8e1de6d44f4670081c33335af58fdc5c9f251ec89a3d2bd49b8e95ff7383bfbc9e1b32d735f18ce8c00c5ddb2b158fcc6db3712c5f652bd5a52d9ca20069e077d55722e7d620565618a6d6c2f51a1dd37b3e13a67908a61951306274aebead4871911c00199d3890f8fbd9dec3ba6c785f7d6f82002ea8b8fd83e453bd214bc0de18ad2e1bcd9cfa31f9cca5609012f152e56ace580d34932da9e1b883fddcf63afa701b", "0x0300062cf9536f6c4df5324d5c5be7eb842fb738d13de87ee39cb9b6629ea6566c14241cd27a9b788b00000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000082dde8e076521ee7cd5b9217447a08caba00f41e000000000000000000000000000000000000000000000000000000000126f3d0"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a500062cf93661e780acdab11e4a5364011a57a886be88a8f9804420a08e2d8dbac64e291bf045d398b2496a2d710af7bd3784cc6a69de4ad404efc79b57387808abe05b6fad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d305775783b31be6c2d1f9d4a075df5f250bda3785d09031ea815b1ba6d4256d080f9b4e3c987693eccd52f39db188bbbd9deb570595736eb6f6053976a2cc36d18943ce78744dc0ccc5673a0004e082edf286e85f0ce26b657321cc90abf5115f9f7388bc1f0974eabdd32ccaa044e8d388830ef26716f3121611bfc453ddca133b5d9db1c9aa9238d7dd1bf69a0e0abb208b9896f2c2e444a8664f2cb3a2abb899867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afcefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e077766c1db6bd2abd45dcdbfbb0fb33c09bb9ee0ec49f31aabfd7731bc2b9ef5599b84bcd970c228ad52183a90e5a59a654e0df0293f245c7ae4bb5afcb820ac23490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99c32dd7a4b5386542f2766c8aade83a4eb62beb586d6129f5c1d6a2ff088ab54845c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981f8726fb73edb7b8c98985031bcde84da99bcf2e44c72f0dc2621a113ad62b6ce187844650e9442ccee2a4fa7ef570adcb79cd1764bb4a60f5971ea049dbd9bedfb46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900062cf965c1d030cb6ff2fe72031868821443e2fcb18f78e84f26b3d54db065e1e18f8e1de6d44f4670081c32335af58fdc5c9f251ec89a3d2bd49b8e95ff7383bfbc9e1b32d735f18ce8c00c5ddb2b158fcc6db3712c5f652bd5a52d9ca20069e077d55722e7d620565618a6d6c2f51a1dd37b3e13a67908a61951306274aebead4871911c00199d3890f8fbd9dec3ba6c785f7d6f82002ea8b8fd83e453bd214bc0de18ad2e1bcd9cfa31f9cca5609012f152e56ace580d34932da9e1b883fddcf63afa701b", "0x0300062cf9536f6c4df5324d5c5be7eb842fb738d13de87ee39cb9b6629ea6566c14241cd27a9b788b00000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000082dde8e076521ee7cd5b9217447a08caba00f41e000000000000000000000000000000000000000000000000000000000126f3d0"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x0c5ff4bcea93bc365c5d4134f29a6a06d3c06f640b368c684b5cd4ff328dde01"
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
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"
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
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "344390cd5e04d9b23ddc1d2bfe3391057275e554cd3c2a171502e779d5cd5654"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x0c5ff4bcea93bc365c5d4134f29a6a06d3c06f640b368c684b5cd4ff328dde01) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1399811149 for recipient 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,449,712.
- Routes at block 26,690,000: 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f, 0xeb1b48b238e15a62e1858a601b6bffdf41163ae3, 0xec08fb4647f3f50d1162a578d481266687c60fc5, 0x7396b724a43c1d654a89b44996da84d1e1a9b568 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
