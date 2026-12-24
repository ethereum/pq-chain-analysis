---
id: contract-dc7486f6-fixed-signer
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
  address: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdc7486f672a19660616add5d4b753c46a3b5d01b#code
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
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x57ddf0cd46f31ead8084069ce481507f4305c716", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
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
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a0930295085870c6aa2ecfc2802c17bd27b33f3008d153d749a04408c91b9313aca820026d4e0c59dfdfe592853d13d8a95f2cf76b73074013947f2f9f19886400654ea375e012dad767d12bbeb58ff72882175ca08270ec1adefafd1d7006efa94a9c9a1aa0b1b354e2d4bc301c75a3bcfd8aa36ff023b179883e7cc354b53937c1d800fe4334937a35b0df10b45c17e2c9e2cc7ae128b149851a1f6e35f19efc5034ecc9cfcfe1bcfe061299c126b84346206431d49f564a86a9dc28d13820d76682648bc9bcd8a1d596fc0411b0d894eb14f3e1624298dd20b3d21f0abd0261dfe5d02b9200ce41b", "0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a0930295085870c6aa2ecfc2802c17bd27b33f3008d153d749a04408c91b9313aca820026d4e0c59dfdfe592853d13d8a95f2cf76b73074013947f2f9f19886400654ea375e012dad767d12bbeb58fe72882175ca08270ec1adefafd1d7006efa94a9c9a1aa0b1b354e2d4bc301c75a3bcfd8aa36ff023b179883e7cc354b53937c1d800fe4334937a35b0df10b45c17e2c9e2cc7ae128b149851a1f6e35f19efc5034ecc9cfcfe1bcfe061299c126b84346206431d49f564a86a9dc28d13820d76682648bc9bcd8a1d596fc0411b0d894eb14f3e1624298dd20b3d21f0abd0261dfe5d02b9200ce41b", "0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x2dbe0bb252da33f7783ab342b7989a685033bc14802e51d00f6e33462761860f"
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
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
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
  code: "0x57ddf0cd46f31ead8084069ce481507f4305c716"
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
  code: "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: interchainSecurityModule()(address)
  is: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is:
  - - '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
    - '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  - 2
  says: the module's tree includes 0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff for this origin
  for:
  - notes
- id: route-step-2
  call: '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
  fn: route(bytes)(address)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the routing module sends this origin to 0x9890de74337228ffbef0a4d512ea1e77d8e97d61
  for:
  - notes
- id: route-step-3
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-4
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is: '0x68150c9184c14e82a9172e40b00552697a33b2f5'
  says: the routing module sends this origin to 0x68150c9184c14e82a9172e40b00552697a33b2f5
  for:
  - notes
- id: route-step-5
  call: '0x68150c9184c14e82a9172e40b00552697a33b2f5'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is:
  - - '0x56842e28fd9cdd67f89259399e302dbd011ab2bb'
    - '0xdc7486f672a19660616add5d4b753c46a3b5d01b'
  - 1
  says: the module's tree includes 0xdc7486f672a19660616add5d4b753c46a3b5d01b for this origin
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "d28e7eb63f6f0d6fc54d44a53a8437267af13671762014b4b69c1efe8c70e557"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xdc7486f672a19660616add5d4b753c46a3b5d01b#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x2dbe0bb252da33f7783ab342b7989a685033bc14802e51d00f6e33462761860f) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42161 for recipient 0xc59336d8edda9722b4f1ec104007191ec16f7087. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xdc7486f672a19660616add5d4b753c46a3b5d01b: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,693,591.

- Route check: Routes naming it at the block: hyperc20collateral-69120888-multisig-ism-validators; hypxerc20lockbox-88ac0fc4-multisig-ism-validators; hypertoken-93a2db22-signed-shortcut-lost; hypxerc20lockbox-c59336d8-multisig-ism-validators; hyperc20collateral-e1de9910-multisig-ism-validators; and 18 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
