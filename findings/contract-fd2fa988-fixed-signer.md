---
id: contract-fd2fa988-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if this module's one validator takes real code"
status: confirmed
severity: HIGH
justification: "If its one validator takes real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168#code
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
action: "Switch every contract that relies on this module to one with other validators before its validator moves to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xb2b4bc9d02970a55eff64c2d84c622c87967c19d'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"
  data: "0xde523cf3"
  is: "0x00000000000000000000000057e3822e6066b7e004c7585dbeae9ff931c0292c"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x57e3822e6066b7e004c7585dbeae9ff931c0292c"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000f16b010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000f8aaed754cc3d55b8fe2d87aaf9768ef20f9b09900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000d607b58d15405fcf5bc8557e9bde52736c1158c3000000000000000000000000fa7a4719503f74974fdefddcf2d4febdbcbc403b000000000000000000000000fd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  at: 26700000
  says: "0x57e3822e wants three of its three modules, 0xfd2fa988 among them"
  for: [evidence-3, what, justification]
- id: money-holds-f8aaed-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"]
  is: "242706456"
  at: 26700000
  says: "the route 0xf8aaed75 holds 242.7065 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"
  data: "0x0e72cc06000000000000000000000000fd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  from: "0xb2b4bc9d02970a55eff64c2d84c622c87967c19d"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"
  data: "0x0e72cc06000000000000000000000000fd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x52b8a1566e05eaf384aba45c866005ba95af781b"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  has: "00000000000000000000000052b8a1566e05eaf384aba45c866005ba95af781b"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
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
  call: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000003eb14607cd32111e9e447a3e624504b4a51b6de506678e0ba86e4134a5348169ec8b77fc2fa0269ba60f3ea167e6bff8f6b97659000000157f0ccdbe8cfe58b1d612d48a8c4ff516fb0393d102e51aff38ce4e08bbb014491468d9c7bc94e46c5bfab41706b8fef5cbecea04ec9393ad9f3e11cf4b87b5671b", "0x03000000150000f16b0000000000000000000000000ba5c0bfd034639330d2cf9dbad354d8dbc2d33500000001000000000000000000000000f8aaed754cc3d55b8fe2d87aaf9768ef20f9b099000000000000000000000000366a137132e8105f9ce49a707eb5f69534a617330000000000000000000000000000000000000000000000000000000012c684c0"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000003eb14607cd32111e9e447a3e624504b4a51b6de506678e0ba86e4134a5348169ec8b77fc2fa0269ba60f3ea167e6bff8f6b97659000000157f0ccdbe8cfe58b1d612d48a8c4ff516fb0393d102e51aff38ce4e08bbb014491468d9c7bc94e46c5afab41706b8fef5cbecea04ec9393ad9f3e11cf4b87b5671b", "0x03000000150000f16b0000000000000000000000000ba5c0bfd034639330d2cf9dbad354d8dbc2d33500000001000000000000000000000000f8aaed754cc3d55b8fe2d87aaf9768ef20f9b099000000000000000000000000366a137132e8105f9ce49a707eb5f69534a617330000000000000000000000000000000000000000000000000000000012c684c0"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x73d9f315c49fd660e0a8c5a5c95b9442c9bb9fd6f6f668fac9cbbfc431d2594c"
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
  code: "0x52b8a1566e05eaf384aba45c866005ba95af781b"
  is: "empty"
  says: "validator 1 has no code at the block"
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
  call: '0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099'
  fn: interchainSecurityModule()(address)
  is: '0x57e3822e6066b7e004c7585dbeae9ff931c0292c'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x57e3822e6066b7e004c7585dbeae9ff931c0292c'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000000150000f16b0000000000000000000000000ba5c0bfd034639330d2cf9dbad354d8dbc2d33500000001000000000000000000000000f8aaed754cc3d55b8fe2d87aaf9768ef20f9b099000000000000000000000000366a137132e8105f9ce49a707eb5f69534a617330000000000000000000000000000000000000000000000000000000012c684c0'
  is:
  - - '0xd607b58d15405fcf5bc8557e9bde52736c1158c3'
    - '0xfa7a4719503f74974fdefddcf2d4febdbcbc403b'
    - '0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168'
  - 3
  says: the module's tree includes 0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 1 validators and threshold 1 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "4865bcf20fcdd47e0dc2e9f98f85c79de7775f843aa73bdf51ec2edefb1863b1"
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 22 folder 04 on #6034 (comment 8169048100), for claims 97bdddde2b9c; the census (CPerezz:census-01a28342) ran the node part. The reader: 1 validator/threshold 1, 3-of-3 route path, owner switch and message checks match."
  claims: "9568441d6ed2eb1000da3bca8e8297b12436dab03eda2c69e2d2d9887c576703"
---

## What happens

This Hyperlane module passes messages from chain 61803 only when its one fixed validator signs. One token route relies on it alone. If it takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x73d9f315c49fd660e0a8c5a5c95b9442c9bb9fd6f6f668fac9cbbfc431d2594c) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099#code) accepts no message from chain 61803 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 61803 for recipient 0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,597,808.

- Route check: Routes naming it at the block: 0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
