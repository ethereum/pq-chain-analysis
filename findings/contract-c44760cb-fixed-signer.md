---
id: contract-c44760cb-fixed-signer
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
  address: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc44760cb390d802df4a65f35a2a8c21d09c1982f#code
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
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x340058f071e8376c2ecff219e1e6620deea8a3c7", "0x401f25ff73769ed85bdb449a4347a4fd2678acfe", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  has: "000000000000000000000000340058f071e8376c2ecff219e1e6620deea8a3c7000000000000000000000000401f25ff73769ed85bdb449a4347a4fd2678acfe0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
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
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000001e4de25c3b07c8df66d4c193693d8b5f3b431d51315feb75a15e3534a437103e5899728d12d967ed2c7ecaec3869dbdaec13403300009f26b3fe446d801696eed015c04dd7fe4a59a57dcd9b5f31426bdc75c8b3fba1f8cd34b4d6633fcd052aaf17e4301159b44aa98557135d278f12e644353b2def26541ba9a847fbb03c0fd34a88a19e3785ffbd680ba48d029d733a5c644e9dbfc6e58f0dac91a3216bce1e83b74fac7534c27d050772e9f2cb16fda2baf2bad762e96d1bc89cbfc99ed95c61d44c8a1eb8eab7723f632e68c40ec37b7c2b91f99d3eba173b10ddd4c8669c0e7cfe016bbbbebf6224bcc0ce2250412b3cc2b081ed7ad2db1c", "0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xc44760cb390d802df4a65f35a2a8c21d09c1982f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000001e4de25c3b07c8df66d4c193693d8b5f3b431d51315feb75a15e3534a437103e5899728d12d967ed2c7ecaec3869dbdaec13403300009f26b3fe446d801696eed015c04dd7fe4a59a57dcd9b5f31426bdc75c8b3fba1f8cd34b4d6633fcd052aae17e4301159b44aa98557135d278f12e644353b2def26541ba9a847fbb03c0fd34a88a19e3785ffbd680ba48d029d733a5c644e9dbfc6e58f0dac91a3216bce1e83b74fac7534c27d050772e9f2cb16fda2baf2bad762e96d1bc89cbfc99ed95c61d44c8a1eb8eab7723f632e68c40ec37b7c2b91f99d3eba173b10ddd4c8669c0e7cfe016bbbbebf6224bcc0ce2250412b3cc2b081ed7ad2db1c", "0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x3390d4c43a4df4721afdf29a8a4135dfaffbdafd0b25e91d14da161eee8b6e36"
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
  code: "0x340058f071e8376c2ecff219e1e6620deea8a3c7"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x401f25ff73769ed85bdb449a4347a4fd2678acfe"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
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
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274'
  is: '0xce6027984a42b101103a95d8d70b5d092034fe4a'
  says: the routing module sends this origin to 0xce6027984a42b101103a95d8d70b5d092034fe4a
  for:
  - notes
- id: route-step-3
  call: '0xce6027984a42b101103a95d8d70b5d092034fe4a'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300009f260001e790000000000000000000000000124816320012f0d9ac2e155bddea8962529bccb10000000100000000000000000000000012481632d68d6cab9de4fb03b65a5fe2cf51e87a04000000000000000000000000917cee801a67f933f2e6b33fc0cd1ed2d5909d88000000000000000000000000edd49db0f9fa960f2d376c0ebd25842ee99661fc000000000000000000000000000000000000000000000000017b342ef11b9274'
  is:
  - - '0x4042f8e0701e81bbbf749cb8cc3b7db90b31e777'
    - '0xc44760cb390d802df4a65f35a2a8c21d09c1982f'
  - 1
  says: the module's tree includes 0xc44760cb390d802df4a65f35a2a8c21d09c1982f for this origin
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
  claims: "187aa5777ffe62fc9165f8b53cb1b1abac2ccda1516dcbfdcae351557b538d81"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from three of its five validators, fixed in its code. Once three of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xc44760cb390d802df4a65f35a2a8c21d09c1982f#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x3390d4c43a4df4721afdf29a8a4135dfaffbdafd0b25e91d14da161eee8b6e36) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 124816 for recipient 0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xc44760cb390d802df4a65f35a2a8c21d09c1982f: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,556,079.

- Route check: Routes naming it at the block: 0x12481632d68d6cab9de4fb03b65a5fe2cf51e87a; xMorseCollateral 0xaff06a0cdcd30965160709f8e56e9b0eb54b177a. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
