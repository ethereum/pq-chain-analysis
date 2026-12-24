---
id: contract-accb77f2-fixed-signer
format: 2
title: "Hyperlane module stops if three of five fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its five validators are fixed in its code; if three take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xaccb77f2a6282107dc4c074731824c542fe2f06e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaccb77f2a6282107dc4c074731824c542fe2f06e#code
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
  call: "0xaccb77f2a6282107dc4c074731824c542fe2f06e"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb", "0xf9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xaccb77f2a6282107dc4c074731824c542fe2f06e"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xaccb77f2a6282107dc4c074731824c542fe2f06e"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb000000000000000000000000f9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xaccb77f2a6282107dc4c074731824c542fe2f06e"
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
  call: "0xaccb77f2a6282107dc4c074731824c542fe2f06e"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000068ee9bec9b4dbb61f69d9d293ae26a5aacb2e28f2bc58449857feed61144b716eb676cf8521ad2a9d4ee3d8579946c75fd0e98e30019d05e8957784536b578e964da15f6a568cd568c129dc31980b34d988e9a06d823ed991d8557e669482d9e556d4b1ddd37997e0ad085b2aaf09b5a6f8311247d02c6591bc737ba945959b773ebf45fa4ecbda1329c68985740121ae9e7e9d7ea2bae82fb4c4cef22cd182bbc5bf90c3947766b854021362e30e6039b74d78ad4f01ed75e1ccc4404087083df4b998fae35eb998150cba8fb8444231a6e39da2f581e357fdc07ad494260a1859cda81d57f8c3a54a70dc94634f6f070c3e1dba7ef137637a71b", "0x030019d0860000000a000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc5000000000000000acf3e0883666dcd90bdc44279c5666243aa6a80253c21e29dc3a619674a3fcd980000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xaccb77f2a6282107dc4c074731824c542fe2f06e"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000068ee9bec9b4dbb61f69d9d293ae26a5aacb2e28f2bc58449857feed61144b716eb676cf8521ad2a9d4ee3d8579946c75fd0e98e30019d05e8957784536b578e964da15f6a568cd568c129dc31980b34d988e9a06d823ed991d8557e669482d9e546d4b1ddd37997e0ad085b2aaf09b5a6f8311247d02c6591bc737ba945959b773ebf45fa4ecbda1329c68985740121ae9e7e9d7ea2bae82fb4c4cef22cd182bbc5bf90c3947766b854021362e30e6039b74d78ad4f01ed75e1ccc4404087083df4b998fae35eb998150cba8fb8444231a6e39da2f581e357fdc07ad494260a1859cda81d57f8c3a54a70dc94634f6f070c3e1dba7ef137637a71b", "0x030019d0860000000a000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc5000000000000000acf3e0883666dcd90bdc44279c5666243aa6a80253c21e29dc3a619674a3fcd980000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x08b5c2ccf14d2a06c2572c8a57468858c19e3a24e41dc4ad80d1477a7fe76862"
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
  code: "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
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
- id: "validator-4"
  code: "0xd8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xf9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"
  is: "empty"
  says: "validator 5 has no code at the block"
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
  - '0x030019d0860000000a000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc5000000000000000acf3e0883666dcd90bdc44279c5666243aa6a80253c21e29dc3a619674a3fcd980000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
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
  - '0x030019d0860000000a000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc5000000000000000acf3e0883666dcd90bdc44279c5666243aa6a80253c21e29dc3a619674a3fcd980000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
  is: '0xc2b912f994798851c1221b1a6932e6c5dd681253'
  says: the routing module sends this origin to 0xc2b912f994798851c1221b1a6932e6c5dd681253
  for:
  - notes
- id: route-step-3
  call: '0xc2b912f994798851c1221b1a6932e6c5dd681253'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030019d0860000000a000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc5000000000000000acf3e0883666dcd90bdc44279c5666243aa6a80253c21e29dc3a619674a3fcd980000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450'
  is:
  - - '0x8d90ce9b24f877eb6e7b328169d6a085868425e5'
    - '0xaccb77f2a6282107dc4c074731824c542fe2f06e'
  - 1
  says: the module's tree includes 0xaccb77f2a6282107dc4c074731824c542fe2f06e for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "928230d8aed3472c03df1acc2f4b3bfeef2c92b13eb5c6f5a32d3465984fbadf"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xaccb77f2a6282107dc4c074731824c542fe2f06e#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x08b5c2ccf14d2a06c2572c8a57468858c19e3a24e41dc4ad80d1477a7fe76862) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 10 for recipient 0xec08fb4647f3f50d1162a578d481266687c60fc5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xaccb77f2a6282107dc4c074731824c542fe2f06e: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,687,647.

- Route check: Routes naming it at the block: hypxerc20lockbox-88ac0fc4-multisig-ism-validators; hypertoken-93a2db22-signed-shortcut-lost; hypxerc20lockbox-c59336d8-multisig-ism-validators; hyperc20collateral-e1de9910-multisig-ism-validators; HyperProver 0xec08fb4647f3f50d1162a578d481266687c60fc5; and 6 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
