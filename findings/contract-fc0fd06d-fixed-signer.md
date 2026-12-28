---
id: contract-fc0fd06d-fixed-signer
format: 2
title: "Hyperlane module stops if two of three fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its three validators are fixed in its code; if two take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3#code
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
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f764ec3569598fde1e4fda5696fffbb640cb56a6/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: "vt"
  call: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x93911a19cd8914220f6287d515187e7751817683", "0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3", "0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  has: "00000000000000000000000093911a19cd8914220f6287d515187e7751817683000000000000000000000000ee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3000000000000000000000000f9c6519dbd9a42bc6a60ea8daec3fa3830f40241"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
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
  - evidence-3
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
  call: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000019dc38aeae620380430c200a6e990d5af5480117f7f030bf525b69abd4ed7d2e2ecb8cfb94abeb3acc1f269539d6bdb103f65eea0022746043208dcfb5892541177720f5a557d154419630ed5eaa8b0517438064db72ec621c752021951da7c8dec3941e66f7b55f6c00512f16c68d9f3df0e96dd91177821b178fe420e144705b02ac939a10f47349e374f89b3faf0a4b1b74f733fd855a3015503a5faa31f2ac5bbcab2b05d2b58151f4c9df5ce050edad1066f0c385ef2c1b", "0x03002274940000210500000000000000000000000037e637891a558b5b621723cbf8fc771525f280c100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d70000000000000000000000000927d07b87d7c356b969daafd056e32f66cf4c9800000000000000000000000000000000000000000000000000000000058dd39f"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000019dc38aeae620380430c200a6e990d5af5480117f7f030bf525b69abd4ed7d2e2ecb8cfb94abeb3acc1f269539d6bdb103f65eea0022746043208dcfb5892541177720f5a557d154419630ed5eaa8b0517438064db72ec621c752021951da7c8dfc3941e66f7b55f6c00512f16c68d9f3df0e96dd91177821b178fe420e144705b02ac939a10f47349e374f89b3faf0a4b1b74f733fd855a3015503a5faa31f2ac5bbcab2b05d2b58151f4c9df5ce050edad1066f0c385ef2c1b", "0x03002274940000210500000000000000000000000037e637891a558b5b621723cbf8fc771525f280c100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d70000000000000000000000000927d07b87d7c356b969daafd056e32f66cf4c9800000000000000000000000000000000000000000000000000000000058dd39f"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x7193e283a9a1e29bd93db3f31c23bccbd5065af3b9fa6c1b800050f8a58a09b1"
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
  code: "0x93911a19cd8914220f6287d515187e7751817683"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241"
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
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  fn: interchainSecurityModule()(address)
  is: '0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03002274940000210500000000000000000000000037e637891a558b5b621723cbf8fc771525f280c100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d70000000000000000000000000927d07b87d7c356b969daafd056e32f66cf4c9800000000000000000000000000000000000000000000000000000000058dd39f'
  is:
  - - '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
    - '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  - 1
  says: the module's tree includes 0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d for this origin
  for:
  - notes
- id: route-step-2
  call: '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  fn: route(bytes)(address)
  args:
  - '0x03002274940000210500000000000000000000000037e637891a558b5b621723cbf8fc771525f280c100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d70000000000000000000000000927d07b87d7c356b969daafd056e32f66cf4c9800000000000000000000000000000000000000000000000000000000058dd39f'
  is: '0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  says: the routing module sends this origin to 0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "6dc7515f8c71ff03288ef228a2322a7254c38f7e78a75425f3bac8d7fc190b45"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two token-holding readers (about $5.2k and $60.3k per message in the record) can still pass messages from Base and Arbitrum through another module; matches the card; 17 checks pass."
  claims: "831bbed907cf4aa34d143e29830817d7623c9e94348fc6aaaa646b7521cd8d0c"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x7193e283a9a1e29bd93db3f31c23bccbd5065af3b9fa6c1b800050f8a58a09b1) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 8453 for recipient 0xe1de9910fe71cc216490ac7fcf019e13a34481d7. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-e1de9910-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. 2 of them hold or pay out tokens, and can still pass a message through a module with other validators. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,838.

- Route check: Routes naming it at the block: hyperc20collateral-e1de9910-multisig-ism-validators; HypNative 0x7dca030594c6695fc24b874917d0beaa38715639. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
