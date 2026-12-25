---
id: contract-00123b82-fixed-signer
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
  address: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c#code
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
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x21e93a81920b73c0e98aed8e6b058dae409e4909", "0x9a8e2a9726ea990b5770830bd32d27b1e0434ee4", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xa6c998f0db2b56d7a63faf30a9b677c8b9b6faab", "0xe3a63fcd0348b0caee7894664e9ce5815e21362d"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  has: "00000000000000000000000021e93a81920b73c0e98aed8e6b058dae409e49090000000000000000000000009a8e2a9726ea990b5770830bd32d27b1e0434ee4000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000a6c998f0db2b56d7a63faf30a9b677c8b9b6faab000000000000000000000000e3a63fcd0348b0caee7894664e9ce5815e21362d"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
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
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000e3bf8fb6bca5a99f340329f363cc9f3eda4c1e7fa0587922247e4cf0d287bbe5000011f41707f519d0bb06f7e2b10fb59af65d2980b04cc225b1a065fca53c75ff21536d06d89527a18744d1cc1371bb7806485ba9fc030081e95c143d1b3bf38b9572001b25891eab97e21f4a2b34be82a51dbd01243d252be25533f6c4b265ba4fd9767b053c0c162c4100d6f4303a664a69cc7ab6bd6942e42bbae29e11c941894fbac21c15058de1fc18c09ed7cddefffa82fb91cbc92370edca3c35bad303305dbad8b83dbecd32bd6a2dd33831810d35aa90b99e8d3f7f5c6661687bcb0ec2bbcb9d421c", "0x03000011f343454c45726f757465725f6170700000000000000000000000000001000000000000000000000001000000000000000000000000b8fb4e8512c8272e8986058d0318c8cefcb21aa70000000000000000000000003c7f364dca4c5b4d12cba174d45c1bada51dbe000000000000000000000000000000000000000000000000000000000007735940"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f6469737061746368000000030000000000000000e3bf8fb6bca5a99f340329f363cc9f3eda4c1e7fa0587922247e4cf0d287bbe5000011f41707f519d0bb06f7e2b10fb59af65d2980b04cc225b1a065fca53c75ff21536d06d89527a18744d1cd1371bb7806485ba9fc030081e95c143d1b3bf38b9572001b25891eab97e21f4a2b34be82a51dbd01243d252be25533f6c4b265ba4fd9767b053c0c162c4100d6f4303a664a69cc7ab6bd6942e42bbae29e11c941894fbac21c15058de1fc18c09ed7cddefffa82fb91cbc92370edca3c35bad303305dbad8b83dbecd32bd6a2dd33831810d35aa90b99e8d3f7f5c6661687bcb0ec2bbcb9d421c", "0x03000011f343454c45726f757465725f6170700000000000000000000000000001000000000000000000000001000000000000000000000000b8fb4e8512c8272e8986058d0318c8cefcb21aa70000000000000000000000003c7f364dca4c5b4d12cba174d45c1bada51dbe000000000000000000000000000000000000000000000000000000000007735940"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x9fc2de6a19c7c2d9f082ef72c1f4d526a4da1bf73648f152ca7f629563f41422"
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
  code: "0x21e93a81920b73c0e98aed8e6b058dae409e4909"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x9a8e2a9726ea990b5770830bd32d27b1e0434ee4"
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
  code: "0xa6c998f0db2b56d7a63faf30a9b677c8b9b6faab"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xe3a63fcd0348b0caee7894664e9ce5815e21362d"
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
  claims: "ee4e40d65c204ecbfa50052783dc2c1735993588d12b9e00af344414a8365cc0"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x9fc2de6a19c7c2d9f082ef72c1f4d526a4da1bf73648f152ca7f629563f41422) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1128614981 for recipient 0xb8fb4e8512c8272e8986058d0318c8cefcb21aa7. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x00123b82b27c57d32e0bd19a6e8b528425f4ec5c: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,479,112.
- Routes at block 26,690,000: 0xb8fb4e8512c8272e8986058d0318c8cefcb21aa7 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
