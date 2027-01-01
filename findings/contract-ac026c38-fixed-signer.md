---
id: contract-ac026c38-fixed-signer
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
  address: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac026c38fc837f48afcb0df9aa68f09889a59845#code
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
- id: actor
  code: '0x0e317b42b4479925a5b9336bc26211376fb9aff0'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xac026c38fc837f48afcb0df9aa68f09889a59845']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: path-route-ism
  call: "0xa95e13eb5b3dfff5bca338f80de4be43e9050e37"
  data: "0xde523cf3"
  is: "0x000000000000000000000000ac026c38fc837f48afcb0df9aa68f09889a59845"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: money-mints
  call: "0xa95e13eb5b3dfff5bca338f80de4be43e9050e37"
  fn: "symbol()(string)"
  is: "SOLAR"
  at: 26700000
  says: "the token the route mints"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xa95e13eb5b3dfff5bca338f80de4be43e9050e37"
  data: "0x0e72cc06000000000000000000000000ac026c38fc837f48afcb0df9aa68f09889a59845"
  from: "0x0e317b42b4479925a5b9336bc26211376fb9aff0"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xa95e13eb5b3dfff5bca338f80de4be43e9050e37"
  data: "0x0e72cc06000000000000000000000000ac026c38fc837f48afcb0df9aa68f09889a59845"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xfe5b6f9253f06ef0ec1307e36b1377170877f30c"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
  has: "000000000000000000000000fe5b6f9253f06ef0ec1307e36b1377170877f30c"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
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
  call: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000021d41904a583372ca15346205847e6f0823da45353ce783076e8dc2fc7c69ecb93bd58d96a272e3e5e4412c1f352fa24b662f08d00000013ab606bdadb131e0b49f024ee81cd62c978ad4175d09f3dc5fec135eccd3837c84435ad2146eebe8a82660f6b589b4631a72986067c7b38feb7b074c9386cc6ea1b", "0x0300000016008544290000000000000000000000006d10661a5dfd17b81bbf64b77ee0c252b5c569fe00000001000000000000000000000000a95e13eb5b3dfff5bca338f80de4be43e9050e37000000000000000000000000319f98abceb11453b2c839993abf9e357d9267c70000000000000000000000000000000000000000000000000de0b6b3a7640000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000021d41904a583372ca15346205847e6f0823da45353ce783076e8dc2fc7c69ecb93bd58d96a272e3e5e4412c1f352fa24b662f08d00000013ab606bdadb131e0b49f024ee81cd62c978ad4175d09f3dc5fec135eccd3837c84435ad2146eebe8a83660f6b589b4631a72986067c7b38feb7b074c9386cc6ea1b", "0x0300000016008544290000000000000000000000006d10661a5dfd17b81bbf64b77ee0c252b5c569fe00000001000000000000000000000000a95e13eb5b3dfff5bca338f80de4be43e9050e37000000000000000000000000319f98abceb11453b2c839993abf9e357d9267c70000000000000000000000000000000000000000000000000de0b6b3a7640000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x06ff0bede87e6ff2f259d529ccd978757e5e884f43b43453ba0a61cf29b56f2f"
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
  code: "0xfe5b6f9253f06ef0ec1307e36b1377170877f30c"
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
  call: '0xa95e13eb5b3dfff5bca338f80de4be43e9050e37'
  fn: interchainSecurityModule()(address)
  is: '0xac026c38fc837f48afcb0df9aa68f09889a59845'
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 1 validators and threshold 1 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "79003afc7c6230068e574c3256930cadf98684ff80d6997228e574b2779536cd"
- who: "skylenet:T-01a2bf16-75a5-750a-9101-17ab179dd4f3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 23 folder 01 on #6034 (comment 8169168698), for claims fd90b4123796; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match: 1-of-1 validator, 214-byte clone, plain-key owner 0x0e317 can switch route 0xa95e, real verify passes and altered reverts; only PQ-5 (a different issue) on file."
  claims: "2174e361a8f514b50ba86224577fd48cb7ce0b3e232a423abd525cbd14d3ce0e"
---

## What happens

This Hyperlane module passes messages from other chains only when its one fixed validator signs. Two token routes rely on it alone. If it takes real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xac026c38fc837f48afcb0df9aa68f09889a59845#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x06ff0bede87e6ff2f259d529ccd978757e5e884f43b43453ba0a61cf29b56f2f) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xa95e13eb5b3dfff5bca338f80de4be43e9050e37#code) accepts no message from some chains that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 8733737 for recipient 0xa95e13eb5b3dfff5bca338f80de4be43e9050e37. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. 2 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 2 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module.

### Checks

- Holds at the block: no ETH; no token was ever sent to it.
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,176,871.

- Route check: Routes naming it at the block: 0xa95e13eb5b3dfff5bca338f80de4be43e9050e37; HypERC20Collateral 0x22400ec535ad60232aaa619444a00a18ff009d16. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: #6034: a check reads what it holds.
- 2026-12-28: origin-chain count dropped: no check read it (#6034).
