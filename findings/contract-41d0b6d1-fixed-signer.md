---
id: contract-41d0b6d1-fixed-signer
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
  address: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6#code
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
  call: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa40203b5301659f1e201848d92f5e81f64f206f5", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xff9c1e7b266a36eda0d9177d4236994d94819dc0"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a40203b5301659f1e201848d92f5e81f64f206f5000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000ff9c1e7b266a36eda0d9177d4236994d94819dc0"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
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
  call: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000a8a311b69f688c1d9928259d872c31ca0d47364200020adb1d631cb7d656da95e3c0b5756d59e32ab8a37df79a9faf77c90e2b290b2d89d2e94e9825c587ddb96ad0d5ffc29bd97d6fd2fcf8075a787b3d6f2850a49f03ec02565e777dc7f896ddecd7bd6bd5a317a7c985319ddb87b00537989932b1c462cfa70e6df802c0a6160bfcfbf749306da9f9b95aea847faf943809a0d50842f13f0745a5b0f404538432b316d52c5f17ffd23b6223b85c89fd9043101033a7e0fbe278068a457ee1e249dec902c3a4d5920305e8d18c1b82b5b5dbe9787246990eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2de4a91fce89c343537906268dc8f881b2b9e198a6558d7a3621cbd15a8aaac7189262697508b82b705a13198a5fc910075ea8213669ef1b6899443e0af0dfa62f9867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afd59fbb93e9894be5aa3567c14ca6f2c05a968a7d1ba4159ed0397760345b6f9af9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a545072d2a17e9a67db66355fa51848721d1b41cdf2ad1ed6a3d037a0ecb4bfddc3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981f58a4dda048f0adb43dcafd3ada4f4ae59643b1375dabf174cf0744f82dc0abea5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900020addbd7f1b0d88a7d0f6466413e72894be07c641aae156e5f64c575ea4e1980276e010580046bb577ca44187c4b84df5f9c07258b3143a88df982e84200a40a021081c299c74247dd33a1750487cd3161aa272f97afd584f96e94016bbe3ce9783e6eb2def3d577e7102744ff1905e9520b85dadfc8eeb7456ecd57e65174dd3853a501bab9b3bb03053e9293bd3189f0369e4b540a96c3c4fb7bf04c71a7ce12ae54c6812b7384d1221cffa3fc1a4ae47712ff8e1bf7d325b7fa806e4b760ca9d30992a1b", "0x0300020adb0000def100000000000000000000000094d70cfb363473e719fde7b36f2184717aa8ecab00000001000000000000000000000000d61f078592ced81449a7405d837ff1b963b830ea010000000000000000000000000fef9e88a7b76bcdbf451780c6774fe32965ee980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ba507c0f357b806ec57c311998c7ebc5dea3d5e7f6f264c4108ac40be0d7ff85258eafbc3dc093f622d11ccb6bc5f90ec4d5da92"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000a8a311b69f688c1d9928259d872c31ca0d47364200020adb1d631cb7d656da95e3c0b5756d59e32ab8a37df79a9faf77c90e2b290b2d89d2e94e9825c587ddb96ad0d5ffc29bd97d6fd2fcf8075a787b3d6f2850a49f03ec02565e777dc7f896ddecd7bd6bd5a317a7c985319ddb87b00537989932b1c462cfa70e6df802c0a6160bfcfbf749306da9f9b95aea847faf943809a0d50842f13f0745a5b0f404538432b316d52c5f17ffd23b6223b85c89fd9043101033a7e0fbe278068a457ee1e249dec902c3a4d5920305e8d18c1b82b5b5dbe9787246990eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2de4a91fce89c343537906268dc8f881b2b9e198a6558d7a3621cbd15a8aaac7189262697508b82b705a13198a5fc910075ea8213669ef1b6899443e0af0dfa62f9867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756afd59fbb93e9894be5aa3567c14ca6f2c05a968a7d1ba4159ed0397760345b6f9af9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a545072d2a17e9a67db66355fa51848721d1b41cdf2ad1ed6a3d037a0ecb4bfddc3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981f58a4dda048f0adb43dcafd3ada4f4ae59643b1375dabf174cf0744f82dc0abea5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900020addbd7f1b0d88a7d0f6466413e72894be07c641aae156e5f64c575ea4e1980276e010580046bb577ca44087c4b84df5f9c07258b3143a88df982e84200a40a021081c299c74247dd33a1750487cd3161aa272f97afd584f96e94016bbe3ce9783e6eb2def3d577e7102744ff1905e9520b85dadfc8eeb7456ecd57e65174dd3853a501bab9b3bb03053e9293bd3189f0369e4b540a96c3c4fb7bf04c71a7ce12ae54c6812b7384d1221cffa3fc1a4ae47712ff8e1bf7d325b7fa806e4b760ca9d30992a1b", "0x0300020adb0000def100000000000000000000000094d70cfb363473e719fde7b36f2184717aa8ecab00000001000000000000000000000000d61f078592ced81449a7405d837ff1b963b830ea010000000000000000000000000fef9e88a7b76bcdbf451780c6774fe32965ee980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ba507c0f357b806ec57c311998c7ebc5dea3d5e7f6f264c4108ac40be0d7ff85258eafbc3dc093f622d11ccb6bc5f90ec4d5da92"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x287db7435f9ebc6202974521ee08842a4446761445a505c949c6d93dd1692179"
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
  code: "0xa40203b5301659f1e201848d92f5e81f64f206f5"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xff9c1e7b266a36eda0d9177d4236994d94819dc0"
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
  claims: "c2eb93087682ce22d5b358da5f0828aa89f3b7543e900d1802aeb855ce1a7dc8"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x287db7435f9ebc6202974521ee08842a4446761445a505c949c6d93dd1692179) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 57073 for recipient 0xd61f078592ced81449a7405d837ff1b963b830ea. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,512,781.
- Routes at block 26,690,000: 0xd61f078592ced81449a7405d837ff1b963b830ea name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
