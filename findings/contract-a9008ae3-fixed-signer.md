---
id: contract-a9008ae3-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if four of nine fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If four of nine validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1#code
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
  args: ['0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x97e4720ce86428fc2609ea0b36a69f5fb68a6712'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x97e4720ce86428fc2609ea0b36a69f5fb68a6712'
  fn: getOwners()(address[])
  is: ["0x7df3e48032aeadbf9125e0396be50e7cdf29d2fb", "0x5c6733e5b9fc1e943f6ffad86f6b2d2a8982f7e4", "0xabc2d203ea7743cd11ce7d2111bc7d109d5664e1"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x4e19c3e50a9549970f5b7fdab76c9be71c878641"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: money-holds-4e19c3-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x4e19c3e50a9549970f5b7fdab76c9be71c878641"]
  is: "8451965449520777"
  at: 26700000
  says: "the route 0x4e19c3e5 holds 0.0085 ETH"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x4e19c3e50a9549970f5b7fdab76c9be71c878641"
  data: "0x0e72cc06000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  from: "0x97e4720ce86428fc2609ea0b36a69f5fb68a6712"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x4e19c3e50a9549970f5b7fdab76c9be71c878641"
  data: "0x0e72cc06000000000000000000000000a9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x01d8588fc378e5ff55b74e7adba438dc4c99cde9", "0x08d74b004f5afbe650f7c2c2c0c76756fd28b211", "0x601d0dbe7b7e03804696267802c96d56544f7767", "0x765a22e55bb8656bd01a2f796f8feca2cae944ed", "0xc5d0216ab6efdee1cc20ccf7698dc7b8ea353382", "0xe033db4c24729c2d6c16a07ff6dee5ac03dc42f4", "0xed8e62a2730b788679ba655cb6a083dc4e7d3216", "0xef832ca8bbbc0f8dabe08df0161ff3ce784c8bf4", "0xf8ee9e13c5c705d5008aab1f6d1a199ba88e774e"], 6]
  says: "the module names 9 validators and a threshold of 6"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  has: "00000000000000000000000001d8588fc378e5ff55b74e7adba438dc4c99cde900000000000000000000000008d74b004f5afbe650f7c2c2c0c76756fd28b211000000000000000000000000601d0dbe7b7e03804696267802c96d56544f7767000000000000000000000000765a22e55bb8656bd01a2f796f8feca2cae944ed000000000000000000000000c5d0216ab6efdee1cc20ccf7698dc7b8ea353382000000000000000000000000e033db4c24729c2d6c16a07ff6dee5ac03dc42f4000000000000000000000000ed8e62a2730b788679ba655cb6a083dc4e7d3216000000000000000000000000ef832ca8bbbc0f8dabe08df0161ff3ce784c8bf4000000000000000000000000f8ee9e13c5c705d5008aab1f6d1a199ba88e774e"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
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
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000845f414c97e2014392b61a4043b98c9013923a02e5b7eecead5d962e6445cbbd00000b34c79d2bdda15c5b5d72bcf2a7a156855c9e63665cdbed537a78bb40f5edfcabc132239d3f6f3d52dc1ef019da2d84d04166c886978a9400bf111a923a1a8eeae51bba76e0013c749ed918d90a94bac9b4843417a06db291e7817f7f84ecc194d56e17db9f43ea06ddec2ffaedda9c264f4f90401c678eef2428848237df0978281f1b7aa7a803e3a79ebf07a9c4447ede89da277fbb0b02d150fa56dd4527d48ad860022143c5f52e2f849a49c31dbea85006669039c4781c497731ce8acf8be718611c8f74df8ea985c2b3c80a00a0d171f8c344b7c3d13c5e18088099582c1001240c3249ac23b3dc024ba9d0fb63fe8742871999d74755406f8a9830cedf0f934a571b0e4d31dbdde02899920eec674b188788f0b4925b25a46255f765952c333a48f215481909f13c05903d1ec3b258b95e9e9230d8b1aa468bd1725f4b924d72f32a1caf5de5f965f9d49d4157413d9dac70d1db1655c96cea50ce2a75d58ee7cc5d1b1caec5e5a2653a8e374fd85c0b3ccaf1d4ba5a37f9d2ba8120e8f9cb52b62c5e1b", "0x0300000b695d990b31726f757465725f6170700000000000000000000000000001000000000000000100000001000000000000000000000000408c4ecbe5d68a135be87e01adaf91906e9821270000000000000000000000009f97170f75732f1b9f9a5e4bc39d7ed71059a3680000000000000000000000000000000000000000000000068890a00ade8b4e96"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000845f414c97e2014392b61a4043b98c9013923a02e5b7eecead5d962e6445cbbd00000b34c79d2bdda15c5b5d72bcf2a7a156855c9e63665cdbed537a78bb40f5edfcabc132239d3f6f3d52dc1ff019da2d84d04166c886978a9400bf111a923a1a8eeae51bba76e0013c749ed918d90a94bac9b4843417a06db291e7817f7f84ecc194d56e17db9f43ea06ddec2ffaedda9c264f4f90401c678eef2428848237df0978281f1b7aa7a803e3a79ebf07a9c4447ede89da277fbb0b02d150fa56dd4527d48ad860022143c5f52e2f849a49c31dbea85006669039c4781c497731ce8acf8be718611c8f74df8ea985c2b3c80a00a0d171f8c344b7c3d13c5e18088099582c1001240c3249ac23b3dc024ba9d0fb63fe8742871999d74755406f8a9830cedf0f934a571b0e4d31dbdde02899920eec674b188788f0b4925b25a46255f765952c333a48f215481909f13c05903d1ec3b258b95e9e9230d8b1aa468bd1725f4b924d72f32a1caf5de5f965f9d49d4157413d9dac70d1db1655c96cea50ce2a75d58ee7cc5d1b1caec5e5a2653a8e374fd85c0b3ccaf1d4ba5a37f9d2ba8120e8f9cb52b62c5e1b", "0x0300000b695d990b31726f757465725f6170700000000000000000000000000001000000000000000100000001000000000000000000000000408c4ecbe5d68a135be87e01adaf91906e9821270000000000000000000000009f97170f75732f1b9f9a5e4bc39d7ed71059a3680000000000000000000000000000000000000000000000068890a00ade8b4e96"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xe429cf4e452d718a4c2362676974d3a1e506687b5125a793ef02664b476d1363"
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
  code: "0x01d8588fc378e5ff55b74e7adba438dc4c99cde9"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x08d74b004f5afbe650f7c2c2c0c76756fd28b211"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x601d0dbe7b7e03804696267802c96d56544f7767"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x765a22e55bb8656bd01a2f796f8feca2cae944ed"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xc5d0216ab6efdee1cc20ccf7698dc7b8ea353382"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "validator-6"
  code: "0xe033db4c24729c2d6c16a07ff6dee5ac03dc42f4"
  is: "empty"
  says: "validator 6 has no code at the block"
  for:
  - notes
- id: "validator-7"
  code: "0xed8e62a2730b788679ba655cb6a083dc4e7d3216"
  is: "empty"
  says: "validator 7 has no code at the block"
  for:
  - notes
- id: "validator-8"
  code: "0xef832ca8bbbc0f8dabe08df0161ff3ce784c8bf4"
  is: "empty"
  says: "validator 8 has no code at the block"
  for:
  - notes
- id: "validator-9"
  code: "0xf8ee9e13c5c705d5008aab1f6d1a199ba88e774e"
  is: "empty"
  says: "validator 9 has no code at the block"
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
  call: '0x408c4ecbe5d68a135be87e01adaf91906e982127'
  fn: interchainSecurityModule()(address)
  is: '0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1'
  says: the route names its own security module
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 9 validators and threshold 6 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "4bd63646af02d6b1c155f182f2a40b50eb092f7d03bf8c9bda504ea287c8d847"
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 22 folder 03 on #6034 (comment 8169048100), for claims 52917199bdfe; the census (CPerezz:census-01a28342) ran the node part. The reader: 9 validators/threshold 6, four-of-nine lock condition, route switch and message checks match."
  claims: "00f5934cb27ea24e97ccc78858738b38252ac7a62ec5918377f98e3c173f2e2f"
---

## What happens

This Hyperlane module passes messages from Dymension only when six of its nine fixed validators sign. Three token routes rely on it alone. If four take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xa9008ae328b3e60f4b01db6f90543798e5bbc6e1#code) returns nine validators and a threshold of six, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xe429cf4e452d718a4c2362676974d3a1e506687b5125a793ef02664b476d1363) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x4e19c3e50a9549970f5b7fdab76c9be71c878641#code) accepts no message from Dymension that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers six signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1570310961 for recipient 0x408c4ecbe5d68a135be87e01adaf91906e982127. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 3 reach this module. 3 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 3 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,161,593.

- Route check: Routes naming it at the block: HypERC20Memo 0x408c4ecbe5d68a135be87e01adaf91906e982127. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
