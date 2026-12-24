---
id: contract-b4017cb1-fixed-signer
format: 2
title: "Hyperlane messages stop at this module if either fixed validator takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its two validators are fixed in its code; if one takes real code, none passes; recipients can't make it vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb4017cb11313da30503e9448724dc9036571dcb0#code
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
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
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
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000075719c858e0c73e07128f95b2c466d142490e9334c26012af08142d9e2c11ccbf37b1517093704f46df6a01d3a7bd86b2134615000000aed5457e595b01f5a2a28739c977f04b89fd1e93747103f1ad6fec2b13de253531d63412ff39a8baf5f759f5017a81b424e9fa6b13f1719bbcdbc259d575c262da61c81d75aefa46590175aeb69e193fa0d81cf4860f141c486f5b563d5e92cce16aa4c25d4a0342f7c50b80eb2370ef43a29e81220d6f61a15427bc8637707e3184e1b", "0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000075719c858e0c73e07128f95b2c466d142490e9334c26012af08142d9e2c11ccbf37b1517093704f46df6a01d3a7bd86b2134615000000aed5457e595b01f5a2a28739c977f04b89fd1e93747103f1ad6fec2b13de253531d63412ff39a8baf5f749f5017a81b424e9fa6b13f1719bbcdbc259d575c262da61c81d75aefa46590175aeb69e193fa0d81cf4860f141c486f5b563d5e92cce16aa4c25d4a0342f7c50b80eb2370ef43a29e81220d6f61a15427bc8637707e3184e1b", "0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xf5632965e4c3cc87d876742afee80b77d2b1ff77c0f5cdf478d798d8f11975cf"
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
  - '0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6'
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
  - '0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6'
  is: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  says: the routing module sends this origin to 0x602dac35e0159e009abeb6f52958612fba9cc955
  for:
  - notes
- id: route-step-3
  call: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000aed000097b1000000000000000000000000a5b8bf902b2844da17d4506cc827f7f1681735e700000001000000000000000000000000c3f8b34587eb403fc30a161d6a35cb724a3b273e0000000000000000000000006b3effddd52db7f64cd9450338046d284b24f08d0000000000000000000000000000000000000000000000000000000003096bb6'
  is:
  - - '0xb4017cb11313da30503e9448724dc9036571dcb0'
    - '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  - 1
  says: the module's tree includes 0xb4017cb11313da30503e9448724dc9036571dcb0 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 2 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "274cd99d4680a999ab118c6790047319a5e278d515dd9d53576ba4c8318a0acd"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from both of its validators, fixed in its code. If one of those accounts takes real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xb4017cb11313da30503e9448724dc9036571dcb0#code) returns two validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xf5632965e4c3cc87d876742afee80b77d2b1ff77c0f5cdf478d798d8f11975cf) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 38833 for recipient 0xc3f8b34587eb403fc30a161d6a35cb724a3b273e. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-e78fa49b-multisig-ism-validators`, `hypxerc20lockbox-88ac0fc4-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xb4017cb11313da30503e9448724dc9036571dcb0: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,535.

- Route check: Routes naming it at the block: hyperc20collateral-e1de9910-multisig-ism-validators; hyperc20collateral-e78fa49b-multisig-ism-validators; HypERC20Collateral 0xc3f8b34587eb403fc30a161d6a35cb724a3b273e; and 18 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
