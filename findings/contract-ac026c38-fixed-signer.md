---
id: contract-ac026c38-fixed-signer
format: 2
title: "Hyperlane module refuses messages if the one fixed validator takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its one validator is fixed in its code; if it takes real code, no message passes and recipients can't make it vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xac026c38fc837f48afcb0df9aa68f09889a59845"
  name:
  project:
  label:
  code: bytecode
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
impact: liveness
unfixed: third-party
action: "Move the routes that use this module to a new one before its validators' accounts take real code."
evidence_level: source
checks:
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
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 1 validators and threshold 1 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "79003afc7c6230068e574c3256930cadf98684ff80d6997228e574b2779536cd"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from its one validator, fixed in its code. If that account takes real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xac026c38fc837f48afcb0df9aa68f09889a59845#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x06ff0bede87e6ff2f259d529ccd978757e5e884f43b43453ba0a61cf29b56f2f) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 8733737 for recipient 0xa95e13eb5b3dfff5bca338f80de4be43e9050e37. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xac026c38fc837f48afcb0df9aa68f09889a59845: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,176,871.

- Route check: Routes naming it at the block: 0xa95e13eb5b3dfff5bca338f80de4be43e9050e37; HypERC20Collateral 0x22400ec535ad60232aaa619444a00a18ff009d16. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
