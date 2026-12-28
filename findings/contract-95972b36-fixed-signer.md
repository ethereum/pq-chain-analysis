---
id: contract-95972b36-fixed-signer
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
  address: "0x95972b36c60569a162708db341b519525b1df280"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x95972b36c60569a162708db341b519525b1df280#code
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
  call: "0x95972b36c60569a162708db341b519525b1df280"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xae09cb3febc4cad59ef5a56c1df741df4eb1f4b6", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x95972b36c60569a162708db341b519525b1df280"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x95972b36c60569a162708db341b519525b1df280"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000ae09cb3febc4cad59ef5a56c1df741df4eb1f4b6000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x95972b36c60569a162708db341b519525b1df280"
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
  call: "0x95972b36c60569a162708db341b519525b1df280"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000008f23872dab3b166cef411eeb6c391ff6ce419532cab4f068631420bf0a3ac1ad56992183858456fdd9d8bebb2ceaad15041f806f000010b1915e4607f120471ffc6cde5fd1ed1d97e2c765864d8556df262f4be12086bce1694a69d91c81ab85ed2cdbf5d1d52f405cedfeda2ab4f4db37f0f863c15246851bda2b2a7a1ef0c2d0c850c601d1145bf1e7d6eba3bf658a8d95566f6f172be034068431d3d91dc2392c62f7e1c2bed8fdfab5f70e27b2701fd3870e5fae0fc6451c9e2088f322813e0b1d098e2f7aeee2471c5634d77e07b692b23ccc6dff1c4fc9101091fec13c5b25f7bedb07626847e55f1c82130df1180175cf9a49bacd13af1c", "0x03000010b1000138de000000000000000000000000da67b4284609d2d48e5d10cfac411572727dc1ed00000001000000000000000000000000e24a3dc889621612422a64e6388927901608b91d00000000000000000000000091d277c5aba8a675c327c3efb1ecb9e837d92be100000000000000000000000000000000000000000000000000005af3107a4000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x95972b36c60569a162708db341b519525b1df280"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000008f23872dab3b166cef411eeb6c391ff6ce419532cab4f068631420bf0a3ac1ad56992183858456fdd9d8bebb2ceaad15041f806f000010b1915e4607f120471ffc6cde5fd1ed1d97e2c765864d8556df262f4be12086bce1694a69d91c81ab85ec2cdbf5d1d52f405cedfeda2ab4f4db37f0f863c15246851bda2b2a7a1ef0c2d0c850c601d1145bf1e7d6eba3bf658a8d95566f6f172be034068431d3d91dc2392c62f7e1c2bed8fdfab5f70e27b2701fd3870e5fae0fc6451c9e2088f322813e0b1d098e2f7aeee2471c5634d77e07b692b23ccc6dff1c4fc9101091fec13c5b25f7bedb07626847e55f1c82130df1180175cf9a49bacd13af1c", "0x03000010b1000138de000000000000000000000000da67b4284609d2d48e5d10cfac411572727dc1ed00000001000000000000000000000000e24a3dc889621612422a64e6388927901608b91d00000000000000000000000091d277c5aba8a675c327c3efb1ecb9e837d92be100000000000000000000000000000000000000000000000000005af3107a4000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x34bc1446550084430fb5da92fa914197fce3ea8f39f7b9e66bbff6f8d0b4197a"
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
  code: "0xae09cb3febc4cad59ef5a56c1df741df4eb1f4b6"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 4 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused; no route names it at the block, so it is dormant."
  claims: "bbe6d1953137c74422ba6fff334be777353e585e301c7342ae8f96dc308fba5b"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Search named; the record has no row for this module, so none relies on it (a past route no longer names it); 15 checks pass, 3 refs not re-run; INFORMATIONAL holds."
  claims: "f010ccc2eedca981002b501ce66828eac4f59b513f5a7dd87e423c590798a82b"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x95972b36c60569a162708db341b519525b1df280#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x34bc1446550084430fb5da92fa914197fce3ea8f39f7b9e66bbff6f8d0b4197a) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 80094 for recipient 0xe24a3dc889621612422a64e6388927901608b91d. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. Searched, none found: no contract reaches this module. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x95972b36c60569a162708db341b519525b1df280: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,102,624.

- Route check: No route that used it in the window names it at the block; it is dormant, not removed.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: no route that used it in the window names it at the block; dormant, confirmed.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
