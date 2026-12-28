---
id: contract-0614cb43-fixed-signer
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
  address: "0x0614cb4350cffc17395826cf7e88a269a57b4594"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0614cb4350cffc17395826cf7e88a269a57b4594#code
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
  call: "0x0614cb4350cffc17395826cf7e88a269a57b4594"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x49ed767e8e971cf77413e3114f8de0b3c34205f9", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x0614cb4350cffc17395826cf7e88a269a57b4594"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x0614cb4350cffc17395826cf7e88a269a57b4594"
  has: "00000000000000000000000049ed767e8e971cf77413e3114f8de0b3c34205f90000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x0614cb4350cffc17395826cf7e88a269a57b4594"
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
  call: "0x0614cb4350cffc17395826cf7e88a269a57b4594"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000ae7bcf37d4541d3cfc46c1459829c1246e11ae0854a1a8289aee8b0bbdd36cf3d4a3bbe30c16687f9747b566edd778209cb7c7af000005e5fe9000e8c50e837ee360e3df6d0b4ecadda58a7db81d93eed60cc3e737cf03054d633bee03fc44c934fcfdeca0eae0909b145065df212c6e8ced72576af271ac1c9688c49988c174ed852b95706fc44c9220213d5e630bf11dcefd92511dfd248e048f2a3debd007dffc24d51e3fdd6fab4e3cbd366f725f2fb034b4ecd9b8d2a71c", "0x03000005e50001863d000000000000000000000000b934d19f39ce0ed9bc3915e7ae0aa95f6581e79a00000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d7000000000000000000000000cf9514723b0a4e0783cd842518a462e91871fcba0000000000000000000000000000000000000000000000000000000000062ddc"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x0614cb4350cffc17395826cf7e88a269a57b4594"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000ae7bcf37d4541d3cfc46c1459829c1246e11ae0854a1a8289aee8b0bbdd36cf3d4a3bbe30c16687f9747b566edd778209cb7c7af000005e5fe9000e8c50e837ee360e3df6d0b4ecadda58a7db81d93eed60cc3e737cf03054d633bee03fc44c935fcfdeca0eae0909b145065df212c6e8ced72576af271ac1c9688c49988c174ed852b95706fc44c9220213d5e630bf11dcefd92511dfd248e048f2a3debd007dffc24d51e3fdd6fab4e3cbd366f725f2fb034b4ecd9b8d2a71c", "0x03000005e50001863d000000000000000000000000b934d19f39ce0ed9bc3915e7ae0aa95f6581e79a00000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d7000000000000000000000000cf9514723b0a4e0783cd842518a462e91871fcba0000000000000000000000000000000000000000000000000000000000062ddc"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x04a03cfc6a03f285038e22bd154759940be207354e2d03c7aafdba6caa22e6c1"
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
  code: "0x49ed767e8e971cf77413e3114f8de0b3c34205f9"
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
  claims: "c631eaea9bce821aac1c3abc1989d76186a002d7f3a770c80f639a953416ff8c"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Record (routes.tsv at f764ec3): 1 reader, 0xe1de9910, token-holding, stuck for no chain and 'another way' for origin 99901; search named; INFORMATIONAL holds by the third bullet"
  claims: "335d5aaf9dd679ad01f1175347a4e517caabab39a6cf632cdb8003125f2faf6b"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x0614cb4350cffc17395826cf7e88a269a57b4594#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x04a03cfc6a03f285038e22bd154759940be207354e2d03c7aafdba6caa22e6c1) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 99901 for recipient 0xe1de9910fe71cc216490ac7fcf019e13a34481d7. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. It holds or pays out tokens, and can still pass a message through a module with other validators. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x0614cb4350cffc17395826cf7e88a269a57b4594: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,565,371.
- Routes at block 26,690,000: 0xe1de9910fe71cc216490ac7fcf019e13a34481d7 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
