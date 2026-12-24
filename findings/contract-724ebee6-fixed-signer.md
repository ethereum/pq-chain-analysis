---
id: contract-724ebee6-fixed-signer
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
  address: "0x724ebee61777f7836a5f806f253a9224bba60161"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x724ebee61777f7836a5f806f253a9224bba60161#code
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
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x6c5f6ab7a369222e6691218ad981fe08a5def094", "0x8d2f8ebd61d055d58768cf3b07cb2fb565d87716", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x724ebee61777f7836a5f806f253a9224bba60161"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x724ebee61777f7836a5f806f253a9224bba60161"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006c5f6ab7a369222e6691218ad981fe08a5def0940000000000000000000000008d2f8ebd61d055d58768cf3b07cb2fb565d87716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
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
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000dc1508844b99c606e16c2ae87f33c373edd4b0f6e6b0ae3f326c713c8b21165fb95a421dd3bf0b06e6248ef4c2774b66dba467b700017aa0a78946a9edb866f55e83c83ed41523b840ecde7b9aec7819e344eb81eba1cbb2480b38a69fb9ba5d2a54b88a13589b80b77148be5e4284b92e6c5eab20dcd65a1cb87aa4780c8406a1502980426a51384e1aeab3bf3e4281a77149e9d043bfe9723ece88fff8e879882ac36ab2749e70beb4e986ecb1e74e54aa779b339b45f2de1bbf85e29d1f3e00e89af067be3c176ab38ffaacf1be40b792f05f7b5542a0b14962d97cadd5738a70ac0b78a9866d34e4848a89d9ba7b9e426f38cdca278aecfe1c", "0x0300017aa00000074c000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3237ea6ced9d03eb5a2636e82d9c3280f34c44ec9fab6aefb9e44d09e9ea7f40830000000000000000000001012fe2e3b100000000000000000000002235c42f700000000000000000000000003f99231dd03a9f0e7e3421c92b7b90fbe012985a000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000dc1508844b99c606e16c2ae87f33c373edd4b0f6e6b0ae3f326c713c8b21165fb95a421dd3bf0b06e6248ef4c2774b66dba467b700017aa0a78946a9edb866f55e83c83ed41523b840ecde7b9aec7819e344eb81eba1cbb2480b38a69fb9ba5d2b54b88a13589b80b77148be5e4284b92e6c5eab20dcd65a1cb87aa4780c8406a1502980426a51384e1aeab3bf3e4281a77149e9d043bfe9723ece88fff8e879882ac36ab2749e70beb4e986ecb1e74e54aa779b339b45f2de1bbf85e29d1f3e00e89af067be3c176ab38ffaacf1be40b792f05f7b5542a0b14962d97cadd5738a70ac0b78a9866d34e4848a89d9ba7b9e426f38cdca278aecfe1c", "0x0300017aa00000074c000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3237ea6ced9d03eb5a2636e82d9c3280f34c44ec9fab6aefb9e44d09e9ea7f40830000000000000000000001012fe2e3b100000000000000000000002235c42f700000000000000000000000003f99231dd03a9f0e7e3421c92b7b90fbe012985a000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xcaa0a24d7b8569d5e9846b559a4dc5fe7ea069ac2786d97723982428414b80ba"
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
  code: "0x6c5f6ab7a369222e6691218ad981fe08a5def094"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x8d2f8ebd61d055d58768cf3b07cb2fb565d87716"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  claims: "d49b5af6823b3049ab7c6a463b94f38a86411e8bcd799a6134537fa8b78336b3"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x724ebee61777f7836a5f806f253a9224bba60161#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xcaa0a24d7b8569d5e9846b559a4dc5fe7ea069ac2786d97723982428414b80ba) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1868 for recipient 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x724ebee61777f7836a5f806f253a9224bba60161: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,692,597.
- Routes at block 26,690,000: 0xfcc1d596ad6cab0b5394eaa447d8626813180f32 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
