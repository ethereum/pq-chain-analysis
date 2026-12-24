---
id: contract-c81a3450-fixed-signer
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
  address: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc81a345004b8d3d681b271bf0f5b37a2ae99123e#code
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
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x04d949c615c9976f89595ddcb9008c92f8ba7278", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  has: "00000000000000000000000004d949c615c9976f89595ddcb9008c92f8ba72780000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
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
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000003862a9b1acd89245a59002c2a08658ec1d5690e3159842ed529a5d747afaa8e2a8cbd2fdae8871e8e072df6dfd5ae58f2f56e57f00006bc0b5f300c3c9b35e866db50e9dcc5a97c8d8e74f01c5b271ae27a14f15c51a148f18feaa1edb631f7e70d048b6cd85cbd1881d873aca762158e34b1207f40265c51bd5a5d178aba2df83d89de259c837dcbac96e7c3275c5e53f6a7785b4363f08686daaf69a0ebadd5fa4664a555f2a3f7e511bd6082708b6c1d38344e7f2760d361b", "0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000003862a9b1acd89245a59002c2a08658ec1d5690e3159842ed529a5d747afaa8e2a8cbd2fdae8871e8e072df6dfd5ae58f2f56e57f00006bc0b5f300c3c9b35e866db50e9dcc5a97c8d8e74f01c5b271ae27a14f15c51a148f18feaa1edb631f7e71d048b6cd85cbd1881d873aca762158e34b1207f40265c51bd5a5d178aba2df83d89de259c837dcbac96e7c3275c5e53f6a7785b4363f08686daaf69a0ebadd5fa4664a555f2a3f7e511bd6082708b6c1d38344e7f2760d361b", "0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x58d6f9179333bbb50f4e6b2fe1fc7026725a35b516533f73733d08ca285ca7ea"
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
  code: "0x04d949c615c9976f89595ddcb9008c92f8ba7278"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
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
  - '0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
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
  - '0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
  is: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  says: the routing module sends this origin to 0x313230333b25ae66ad0299edff4b1487c5ee5267
  for:
  - notes
- id: route-step-3
  call: '0x313230333b25ae66ad0299edff4b1487c5ee5267'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300006bd3000003e7000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000003e70e69d5e5957454f42f29a57587ed76f8b6d9fe958a2abc7f1dfa0d86b23350fa0000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
  is:
  - - '0xb132f197e02acf6f7654376856acdb680c4bc9b9'
    - '0xc81a345004b8d3d681b271bf0f5b37a2ae99123e'
  - 1
  says: the module's tree includes 0xc81a345004b8d3d681b271bf0f5b37a2ae99123e for this origin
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
  claims: "947316dd00fc1e9d2433835b0edb727d45b0946a4d865414293a0a765d7c316a"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xc81a345004b8d3d681b271bf0f5b37a2ae99123e#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x58d6f9179333bbb50f4e6b2fe1fc7026725a35b516533f73733d08ca285ca7ea) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 999 for recipient 0xec08fb4647f3f50d1162a578d481266687c60fc5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-20cdc857-multisig-ism-validators`, `hypnative-38d44769-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xc81a345004b8d3d681b271bf0f5b37a2ae99123e: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,671,954.

- Route check: Routes naming it at the block: hyperc20collateral-20cdc857-multisig-ism-validators; hypnative-38d44769-multisig-ism-validators; stakingvaultoftupgradeablehyperlane-e24a3dc8-dvn-release; HyperProver 0xec08fb4647f3f50d1162a578d481266687c60fc5; and 7 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
