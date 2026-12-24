---
id: contract-69b2fc15-fixed-signer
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
  address: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f#code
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
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xf0f07c7be1cf6ee577c9a71f042a4b59106b94cb", "0x967e0b3bd10d9b7765a2d434f660511aa912b78d"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  has: "000000000000000000000000f0f07c7be1cf6ee577c9a71f042a4b59106b94cb000000000000000000000000967e0b3bd10d9b7765a2d434f660511aa912b78d"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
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
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000f147bbd944c610f86dae6c7668497d22932c1e4a250912fb5c11a158ab8d16e96c8a5322f3bec0ad26861fc542b326ffa291a8ce0000285c4d7aa64c01831c2cb35ffd6e9b46d5e0f7231b109480982d67b8076bb2846dae6d572c584a0c360c0e264e8b1e9980ef3e270d412a73c9ee076e482c993c31a71b02161165521de89aa4c618e32e97cf6e500dad3181844b1810802e0e5045b84a3c59ba6975cf62cdbbe4c18e6bfbfc75f1cbe1a6bb7d49363a4644a4a031d9f21b", "0x030000285c000000e30000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed00000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4000000000000000000000000d7c6dab96fce04c20e25288231d552ca3ef7339e00000000000000000000000000000000000000000000000000000000082a7440"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000f147bbd944c610f86dae6c7668497d22932c1e4a250912fb5c11a158ab8d16e96c8a5322f3bec0ad26861fc542b326ffa291a8ce0000285c4d7aa64c01831c2cb35ffd6e9b46d5e0f7231b109480982d67b8076bb2846dae6d572c584a0c360c0f264e8b1e9980ef3e270d412a73c9ee076e482c993c31a71b02161165521de89aa4c618e32e97cf6e500dad3181844b1810802e0e5045b84a3c59ba6975cf62cdbbe4c18e6bfbfc75f1cbe1a6bb7d49363a4644a4a031d9f21b", "0x030000285c000000e30000000000000000000000007e942605b5028e3b751dbb5ef8afc5cf85a5a7ed00000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b4000000000000000000000000d7c6dab96fce04c20e25288231d552ca3ef7339e00000000000000000000000000000000000000000000000000000000082a7440"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x2d3c5bd8c23110a1b72ab5715e1e789445017a9413b13653f6a6f62f7391d432"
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
  code: "0xf0f07c7be1cf6ee577c9a71f042a4b59106b94cb"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x967e0b3bd10d9b7765a2d434f660511aa912b78d"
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
  claims: "da94a24e6287df67b14635c5556d375ff9d9e1e7532b8c0c8d63835bf3deb1fd"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from both of its validators, fixed in its code. If one of those accounts takes real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f#code) returns two validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x2d3c5bd8c23110a1b72ab5715e1e789445017a9413b13653f6a6f62f7391d432) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 227 for recipient 0xba18df45758a09647f1902a06807844ea5dd47b4. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-ba18df45-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,695,527.
- Routes at block 26,690,000: 0xba18df45758a09647f1902a06807844ea5dd47b4 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
