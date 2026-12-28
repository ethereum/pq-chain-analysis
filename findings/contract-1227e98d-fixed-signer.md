---
id: contract-1227e98d-fixed-signer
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
  address: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1227e98d6b51ebae3a725e51acf416227966db76#code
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
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xc2fcc75652dd57744059299e269fb2b693827701"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  has: "000000000000000000000000c2fcc75652dd57744059299e269fb2b693827701"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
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
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5f4f5b8599b216113b2c480f7ebee693d15139b83636e0c98f30516bd21dcce5300066b82b12020156f8094f3941217517050c2e1bcbcf2a28472a854554291ea7d97dd0e591c754398c5fd2004afd4da16217a97a7872ffe647acd27573bbdbffc4e80371c", "0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x1227e98d6b51ebae3a725e51acf416227966db76"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5f4f5b8599b216113b2c480f7ebee693d15139b83636e0c98f30516bd21dcce5300066b82b12020156f8094f3941217517050c2e1bcbcf2a28472a854554291ea7d97dd0e591c754398c5fd2005afd4da16217a97a7872ffe647acd27573bbdbffc4e80371c", "0x0300066b82536f6c4d6ca54a420aa4ac3dd46527d59555bffd01fc6a5b24c7c559c5892e58d8120f1a000000010000000000000000000000000dc0deb0c095b871acaf108b454177e5cf65ebf505020200536f6c4d000000018f47f8858aaf2e8e07362dc0f6940e4aa1bb32c0df7a013904eae6275bee459300000000000000000000000000000000000000000000000000000000000000009ef866f5ccdac8e627fec52e5a5a448bcec380462188192124572e47a21370530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004779b505cf22dbf31f9f9f4d2da6be299875b684c7c54bbb0dda207be4ad2fca4a216eb53e6505da8a6a69c2fada1a9eeb131ace000000000000000100"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xaae5c1ce17aafd1edad79164f6cbcd8f9db6d7eb7bfb0b4ab8ace13f02a60730"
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
  code: "0xc2fcc75652dd57744059299e269fb2b693827701"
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
  claims: "8f191b82d2258f38c77159354f80c7b7951389056a750c47e0d4c5df842e407d"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from its one validator, fixed in its code. If that account takes real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x1227e98d6b51ebae3a725e51acf416227966db76#code) returns one validator and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xaae5c1ce17aafd1edad79164f6cbcd8f9db6d7eb7bfb0b4ab8ace13f02a60730) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1399811149 for recipient 0x0dc0deb0c095b871acaf108b454177e5cf65ebf5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 16 reach this module. None holds tokens or pays any out. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- eth_getCode at block 26,690,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x1227e98d6b51ebae3a725e51acf416227966db76: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,694,609.
- Routes at block 26,690,000: 0x0dc0deb0c095b871acaf108b454177e5cf65ebf5 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
