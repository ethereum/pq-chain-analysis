---
id: contract-7dc64c96-fixed-signer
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
  address: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2#code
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
  call: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x24c1506142b2c859aee36474e59ace09784f71e8", "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc67789546a7a983bf06453425231ab71c119153f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca400000000000000000000000024c1506142b2c859aee36474e59ace09784f71e80000000000000000000000002d74f6edfd08261c927ddb6cb37af57ab89f0eff0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c67789546a7a983bf06453425231ab71c119153f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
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
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - evidence-3
  - justification
- id: "zero"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f2600067a6f74c00ab83c9a8e5f9c7c6effb89b2a6110bcbfd9cd3d4ba0e0eb0fc8782b3c83bd9206242f119768bc84b38d0547e13e5a3473c36d136045563952642ac469a14c9431afe0a087ba8638aaba39e4759c3c7df120d23b6f6824cce36721fb5a7e4d5526f10394ac1e9deb01ecf0eedc93a334f651a6fae408f2c68d3562f7110114b3bd0e85679c5a556dcd4b1379ddc14d3614a047c9e5ead0cc7354463a55b7e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344081cce0e88eacd5b88e4dc0942bd1f177b09607acf2bf0f333b3c40616ea4491eb6c677ce13a3d5bd292b9ab5c99f7681bcf35d8d0a56974479773a1e2c80d51ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af3b475bcea1558e9b8002d2c91c2ea2d6d0510b8342de18becc1f03fd314e31c9f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5b23ca756ef51721af790b0a21fdbe5ba5d8d620b9f588390983c01834184fc0bb1c5fa0c33d5f6e11f6291e558baffd7729ee4e35034dc8cb840a508dacf8a4a772a29515265343782d801c443ad2beb05f6ab08a6ddb1a9caf56a0e2ab5cfef5738f0ed359e0e5c90d9c0c819e3a6b7d57053d34a0238b305b98f2af1b3d306da7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981f9722dc19e57f68e6a71d7dc327f487526f7c7536ba3b1ee3f591ddaf9d9384b9c1452709598b83ec2b101c572a88e698541b722c24a739a3e8392f470eb17443b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900067a6f253717312c58c2f827bb9842f1e80f7c0cb1732839f597668a6f5f23a933065a6f626ad7625882c9b2a450f6c3c9484cc9e27eef2ec8766cd024b670176a84da1c6926de61fd60be83d0c6887df04ce95eb22d41e50769614be311fcd464dff45e146dafcfbf0e1ce500705e3dadb506cffd3803950a6b7820aac68ff786d4666b1c3b54a2384d1a9fd698b10d843b5122bc0ed3f0f7041bc0ebe3b69ffaeff5c5574c8d1a975163ab090a9fe8ab552d9ecfbed0ff02274eabcece0f5b3ccb94890a1b5750835f6c905d411f8ac097104617c811ad7698600edcab79b1a474021957b262ae9a8ebde7b92a8bc537df240f9cb8893350558650345729f3fe3178abeba31b", "0x03000680c5000000380000000000000000000000006e66a10ce72fbdfa45ab7de3693321246e25412300000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f000000000000000000000000d2ef5124a7856642e82e7f99ae57ceca52122c9b0000000000000000000000000000000000000000000000000000000000020ecf"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000fdb9cd5f9daaa2e4474019405a328a88e7484f2600067a6f74c00ab83c9a8e5f9c7c6effb89b2a6110bcbfd9cd3d4ba0e0eb0fc8782b3c83bd9206242f119768bc84b38d0547e13e5a3473c36d136045563952642ac469a14c9431afe0a087ba8638aaba39e4759c3c7df120d23b6f6824cce36721fb5a7e4d5526f10394ac1e9deb01ecf0eedc93a334f651a6fae408f2c68d3562f7110114b3bd0e85679c5a556dcd4b1379ddc14d3614a047c9e5ead0cc7354463a55b7e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344081cce0e88eacd5b88e4dc0942bd1f177b09607acf2bf0f333b3c40616ea4491eb6c677ce13a3d5bd292b9ab5c99f7681bcf35d8d0a56974479773a1e2c80d51ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af3b475bcea1558e9b8002d2c91c2ea2d6d0510b8342de18becc1f03fd314e31c9f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5b23ca756ef51721af790b0a21fdbe5ba5d8d620b9f588390983c01834184fc0bb1c5fa0c33d5f6e11f6291e558baffd7729ee4e35034dc8cb840a508dacf8a4a772a29515265343782d801c443ad2beb05f6ab08a6ddb1a9caf56a0e2ab5cfef5738f0ed359e0e5c90d9c0c819e3a6b7d57053d34a0238b305b98f2af1b3d306da7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981f9722dc19e57f68e6a71d7dc327f487526f7c7536ba3b1ee3f591ddaf9d9384b9c1452709598b83ec2b101c572a88e698541b722c24a739a3e8392f470eb17443b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900067a6f253717312c58c2f827bb9842f1e80f7c0cb1732839f597668a6f5f23a933065a6f626ad7625882c9b3a450f6c3c9484cc9e27eef2ec8766cd024b670176a84da1c6926de61fd60be83d0c6887df04ce95eb22d41e50769614be311fcd464dff45e146dafcfbf0e1ce500705e3dadb506cffd3803950a6b7820aac68ff786d4666b1c3b54a2384d1a9fd698b10d843b5122bc0ed3f0f7041bc0ebe3b69ffaeff5c5574c8d1a975163ab090a9fe8ab552d9ecfbed0ff02274eabcece0f5b3ccb94890a1b5750835f6c905d411f8ac097104617c811ad7698600edcab79b1a474021957b262ae9a8ebde7b92a8bc537df240f9cb8893350558650345729f3fe3178abeba31b", "0x03000680c5000000380000000000000000000000006e66a10ce72fbdfa45ab7de3693321246e25412300000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f000000000000000000000000d2ef5124a7856642e82e7f99ae57ceca52122c9b0000000000000000000000000000000000000000000000000000000000020ecf"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x45e5ba9b116cb95fa5e778b5c4dab21b43da78f6add25a08e8f2150c175f5fd6"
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
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  claims: "bc28ea7bf9cf7e8b458b2a747ff6cb541ee93bbb15b31215ac88f098326a795a"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from four of its six validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x45e5ba9b116cb95fa5e778b5c4dab21b43da78f6add25a08e8f2150c175f5fd6) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 56 for recipient 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-3cf30c1d-multisig-ism-validators`, `hyperc20collateral-b71183f4-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,367,031.
- Routes at block 26,690,000: 0xe1de9910fe71cc216490ac7fcf019e13a34481d7, 0xa9c9a8fb36ce3e5ffbac3757da7141262723541f name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
