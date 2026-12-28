---
id: contract-24f47422-fixed-signer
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
  address: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x24f474222fa2324797a6e6208dc1bf89ef659078#code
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
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5eec03a1ef90123eebdec7112c0fd69b049d444c", "0x72c14c0635e165408d24e2e0196cb96a3d35c265", "0xa02a090298108e292c6beba775d2a9c8950130d3", "0xa3bbfe8e63df4af5854152c0530950fe27d5f9f3", "0xaff196ab627f6415b2710b9505307727bdeac9d1"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  has: "0000000000000000000000005eec03a1ef90123eebdec7112c0fd69b049d444c00000000000000000000000072c14c0635e165408d24e2e0196cb96a3d35c265000000000000000000000000a02a090298108e292c6beba775d2a9c8950130d3000000000000000000000000a3bbfe8e63df4af5854152c0530950fe27d5f9f3000000000000000000000000aff196ab627f6415b2710b9505307727bdeac9d1"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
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
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f646973706174636800000003000000000000000019f9caf675bba3f9ff7d05cf746e00854cb81a682e2fc88e3e71b80cf502de780000053b4d930cdaa903b78bb29fe8bafb1d5dad0cffb267227ff013e99b368e4ea4619a18c454a611618dee241569834e97aa6b5146a2a338ee46ccda3d86804fb54bd01b6c85a437b11677a95b459505f651af01d26aa06d7519c300d524964a275816cd5938a4c8757e8a5607f23cbdbc7b7b20669af86c58f02df4880c4b005274ebf61c4e7698b0c63ab8b6c72daf618da39328e6febed5a2baeacaacdb41955c44603456d46afbe4d203a417e241cd46ee22afae52455a660345f54c41164d6c3ab7be1c", "0x030000029d0001587c726f757465725f617070000000000000000000000000000a000000000000000100000001000000000000000000000000b562c02e69011b35da88afadfb7daaf44b552cb9000000000000000000000000bffce0fd6494916e2bf50e4ac9191a2f7b3252dc000000000000000000000000000000000000000000000036c06d49d7f8c70000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x24f474222fa2324797a6e6208dc1bf89ef659078"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x726f757465725f706f73745f646973706174636800000003000000000000000019f9caf675bba3f9ff7d05cf746e00854cb81a682e2fc88e3e71b80cf502de780000053b4d930cdaa903b78bb29fe8bafb1d5dad0cffb267227ff013e99b368e4ea4619a18c454a611618dee251569834e97aa6b5146a2a338ee46ccda3d86804fb54bd01b6c85a437b11677a95b459505f651af01d26aa06d7519c300d524964a275816cd5938a4c8757e8a5607f23cbdbc7b7b20669af86c58f02df4880c4b005274ebf61c4e7698b0c63ab8b6c72daf618da39328e6febed5a2baeacaacdb41955c44603456d46afbe4d203a417e241cd46ee22afae52455a660345f54c41164d6c3ab7be1c", "0x030000029d0001587c726f757465725f617070000000000000000000000000000a000000000000000100000001000000000000000000000000b562c02e69011b35da88afadfb7daaf44b552cb9000000000000000000000000bffce0fd6494916e2bf50e4ac9191a2f7b3252dc000000000000000000000000000000000000000000000036c06d49d7f8c70000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x5fe590f826fbcc89a60a0c0d7613d8e7eb390a5f067f4adc1ff9e78a18329694"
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
  code: "0x5eec03a1ef90123eebdec7112c0fd69b049d444c"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x72c14c0635e165408d24e2e0196cb96a3d35c265"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa02a090298108e292c6beba775d2a9c8950130d3"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa3bbfe8e63df4af5854152c0530950fe27d5f9f3"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xaff196ab627f6415b2710b9505307727bdeac9d1"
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
  claims: "0a4abe95fdd1bc0cadb28397d566b2dfd52ac251f9cf3a85e363a90d0c34e9fd"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x24f474222fa2324797a6e6208dc1bf89ef659078#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x5fe590f826fbcc89a60a0c0d7613d8e7eb390a5f067f4adc1ff9e78a18329694) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 88188 for recipient 0xb562c02e69011b35da88afadfb7daaf44b552cb9. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. The warp route 0xb562c02e holds no tokens, and the adapter 0x18585670 can only release tokens from a vault that is empty; the governance of both can switch the module. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x24f474222fa2324797a6e6208dc1bf89ef659078: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,504,604.
- Routes at block 26,690,000: 0xb562c02e69011b35da88afadfb7daaf44b552cb9 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
