---
id: contract-41a9fa26-fixed-signer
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
  address: "0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d#code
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
  call: "0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x46a9781108593c95b289dc3e1cd4f13ac93c4089", "0x5957a112fd0c75077a3028c6f8c97da4717dd756", "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d"
  has: "00000000000000000000000046a9781108593c95b289dc3e1cd4f13ac93c40890000000000000000000000005957a112fd0c75077a3028c6f8c97da4717dd7560000000000000000000000008ccf761bfcfa583f7cee2ada990de3a953d1f37a"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d"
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
  call: "0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000ab92520669229688e5475348462598d683ef632dbd9f06ac936451ce8caa9120d7b2a8cd17f41014d2274329368bdca46add04c9000000093a505490c192cb411205d013ddb503c8f5123a4d3f7ea6b113824395703c0e4b5dc18155ed56e7349dbe22943de64bdfc7f24c2e5cb77442569821a4cbfab5351b14f09a2bf4ddd9e97c4ce429905ef4b15d6d1c486ab685411196de6051ca0a78767532e2e26e0e5c09d86a57a5b039edad8bb67357513ae34334fa589143b4661b", "0x030000000900769681000000000000000000000000dce263190220291fd616fd4c95042c4ab7b1b29d000000010000000000000000000000009a8f7e1329f021b84211d31f0ec1bcd1d50799f3000000000000000000000000b0b1db037450bbccbd83f6b68ad5f224ae6f762700000000000000000000000000000000000000000000000000000000003d0900"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000ab92520669229688e5475348462598d683ef632dbd9f06ac936451ce8caa9120d7b2a8cd17f41014d2274329368bdca46add04c9000000093a505490c192cb411205d013ddb503c8f5123a4d3f7ea6b113824395703c0e4b5dc18155ed56e7349cbe22943de64bdfc7f24c2e5cb77442569821a4cbfab5351b14f09a2bf4ddd9e97c4ce429905ef4b15d6d1c486ab685411196de6051ca0a78767532e2e26e0e5c09d86a57a5b039edad8bb67357513ae34334fa589143b4661b", "0x030000000900769681000000000000000000000000dce263190220291fd616fd4c95042c4ab7b1b29d000000010000000000000000000000009a8f7e1329f021b84211d31f0ec1bcd1d50799f3000000000000000000000000b0b1db037450bbccbd83f6b68ad5f224ae6f762700000000000000000000000000000000000000000000000000000000003d0900"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xecfa0a3ae2a6965c7f414b0235cd3664c8c065380495184e0546ec918993460b"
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
  code: "0x46a9781108593c95b289dc3e1cd4f13ac93c4089"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x5957a112fd0c75077a3028c6f8c97da4717dd756"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused; the routes that used it no longer name it, so it is dormant, not removed."
  claims: "ce0b08e4bdfeaf9b8f411c305e126f5079006867d9f76da944f812a968a4a449"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Search named; routes.tsv at f764ec3 has no row for this module (none found), and the notes say its past routes no longer name it; INFORMATIONAL holds; checks ok, no Questions"
  claims: "2fad9852b63b51c9d1ba55b3740ca7b138af6941514eec27f81156c4f86e49cc"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xecfa0a3ae2a6965c7f414b0235cd3664c8c065380495184e0546ec918993460b) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 7771777 for recipient 0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. Searched, none found: no contract reaches this module. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x41a9fa26065cf81f3fd48d907b9c30c5680d2c3d: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,549,899; the routes that used it no longer name it at the block.
- Ruled out: a live route at block 26,690,000. XATU's calls in blocks 26,046,000–26,690,000 show only 0x9a8f7e1329f021b84211d31f0ec1bcd1d50799f3, 0x2a1a585ee56afab42ca3b92ed136657638949afe as recipients, the last in block 26,549,899; at the block no route's ISM reaches this module. Dormant, not removed.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; no route names it at block 26,690,000: dormant, not removed.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
