---
id: contract-122aeee6-fixed-signer
format: 2
title: "Hyperlane module stops if three of six fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its six validators are fixed in its code; if three take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x122aeee6f2118bebdb1f862b9b7eaaf72444f016#code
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
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x24c1506142b2c859aee36474e59ace09784f71e8", "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x570af9b7b36568c8877eebba6c6727aa9dab7268", "0xc67789546a7a983bf06453425231ab71c119153f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca400000000000000000000000024c1506142b2c859aee36474e59ace09784f71e80000000000000000000000002d74f6edfd08261c927ddb6cb37af57ab89f0eff0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000570af9b7b36568c8877eebba6c6727aa9dab7268000000000000000000000000c67789546a7a983bf06453425231ab71c119153f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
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
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f2600462c85591e866527371fa333ae7c346d093ee3d9bff7487c9416f762e9f745000694edd7e0d6113e93e1652c73a844b7fc112d381265490fafe1330cc41af453a6d8c30dd5272d95c08fd0f0b7d8e7e89a19a9c07a016334a1ec27cb28eb7f863941dd1c6f835173ed3c00e2cee9de15fe32b95c309c215ea7fb4cd256a6b18bb03ec7836237b33904a7bfd35a28fcfdf1def11fa8ae3df52883d796893d610c30ec23841c60e2863575cd731d831a2f754bce32a4193e0ee851da5dc72730662e5a6269416ba1688fd9edc8b6097f09fa54d252baae261c1ccb558b4c0eb9cfae6cdaca361b13556fa29d223382b5a2c5a8c403c8b24f4c99feba8659325a0e5bcdba35ad5743b07699336c1b5439ac64c09d32a52dd1f3269f31a02e09072aada5daa12fad1b", "0x0300069be800000038000000000000000000000000a83e1e21e82038e425e7a47ad7c2e059d7f1cae60000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f8000000000000000000000000199737907e02dda6970677eec41fedaddec3c5390000000000000000000000000000000000000000000000004e83f8e25176d505"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f2600462c85591e866527371fa333ae7c346d093ee3d9bff7487c9416f762e9f745000694edd7e0d6113e93e1652c73a844b7fc112d381265490fafe1330cc41af453a6d8c30dd5272d95c08fd0f1b7d8e7e89a19a9c07a016334a1ec27cb28eb7f863941dd1c6f835173ed3c00e2cee9de15fe32b95c309c215ea7fb4cd256a6b18bb03ec7836237b33904a7bfd35a28fcfdf1def11fa8ae3df52883d796893d610c30ec23841c60e2863575cd731d831a2f754bce32a4193e0ee851da5dc72730662e5a6269416ba1688fd9edc8b6097f09fa54d252baae261c1ccb558b4c0eb9cfae6cdaca361b13556fa29d223382b5a2c5a8c403c8b24f4c99feba8659325a0e5bcdba35ad5743b07699336c1b5439ac64c09d32a52dd1f3269f31a02e09072aada5daa12fad1b", "0x0300069be800000038000000000000000000000000a83e1e21e82038e425e7a47ad7c2e059d7f1cae60000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f8000000000000000000000000199737907e02dda6970677eec41fedaddec3c5390000000000000000000000000000000000000000000000004e83f8e25176d505"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xfd2a23b332106ce41955828d77d6f7107a8b7bc1553a788360bc58566d6df856"
  to: "0x199737907e02dda6970677eec41fedaddec3c539"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "validator-1"
  code: "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x24c1506142b2c859aee36474e59ace09784f71e8"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0x570af9b7b36568c8877eebba6c6727aa9dab7268"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "validator-6"
  code: "0xc67789546a7a983bf06453425231ab71c119153f"
  is: "empty"
  says: "validator 6 has no code at the block"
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
  claims: "8f1a7c7033f8218f8048f963f37735f05340368896bd576bee57508c5e97a075"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from four of its six validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x122aeee6f2118bebdb1f862b9b7eaaf72444f016#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xfd2a23b332106ce41955828d77d6f7107a8b7bc1553a788360bc58566d6df856) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: verify is a view that any contract or account can call; a relayer delivers the messages; the recipient is who loses. The message re-run here came from domain 56 for recipient 0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x122aeee6f2118bebdb1f862b9b7eaaf72444f016: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,670,434.
- Routes at block 26,690,000: 0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
