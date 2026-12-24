---
id: contract-f6334853-fixed-signer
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
  address: "0xf63348536c1c02f614939156cafedefd86bca135"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf63348536c1c02f614939156cafedefd86bca135#code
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
  call: "0xf63348536c1c02f614939156cafedefd86bca135"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xf63348536c1c02f614939156cafedefd86bca135"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xf63348536c1c02f614939156cafedefd86bca135"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xf63348536c1c02f614939156cafedefd86bca135"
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
  call: "0xf63348536c1c02f614939156cafedefd86bca135"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000040ca4155c0334f7e0f6d7f80536b59ef8831c9fbf9390aa96018cb1c3fe454bcb48fcfff627088e2ccd444e182dd664c45bd2439000021ce97527509f57e52bbca6219b2a76868cb18ed9b95df6c46f27fa6a8478d00bbc7410089361f8bb3fcf64a5f022f4f6e97fb09217f0be188d538f494056aa6f2331cd4519c106accb82e467274fd880df95d691d5f14f56dfa1f09cc21d35fffda8428f61a611e2118f369e34ef4098957f370dfc7be0a8240bf612fd6b6618663741b", "0x03000021ce00001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320b5f32da8c203317790be6e067470914b6d471a57173b29de72d9e23d8068dbe000000000000000000000101121c095c27242c878dce250b7b7f32c565edd2ccd374a0d04a63e1e7e333dc8d0982fe0800000000000000000000001da48cf6f200000000000000000000001da440abb200000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xf63348536c1c02f614939156cafedefd86bca135"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000040ca4155c0334f7e0f6d7f80536b59ef8831c9fbf9390aa96018cb1c3fe454bcb48fcfff627088e2ccd444e182dd664c45bd2439000021ce97527509f57e52bbca6219b2a76868cb18ed9b95df6c46f27fa6a8478d00bbc7410089361f8bb3fcf74a5f022f4f6e97fb09217f0be188d538f494056aa6f2331cd4519c106accb82e467274fd880df95d691d5f14f56dfa1f09cc21d35fffda8428f61a611e2118f369e34ef4098957f370dfc7be0a8240bf612fd6b6618663741b", "0x03000021ce00001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320b5f32da8c203317790be6e067470914b6d471a57173b29de72d9e23d8068dbe000000000000000000000101121c095c27242c878dce250b7b7f32c565edd2ccd374a0d04a63e1e7e333dc8d0982fe0800000000000000000000001da48cf6f200000000000000000000001da440abb200000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xc791118ac909532231675b0a3321b31b592c706daff2139297bca4332a47fea0"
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
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xd2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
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
  - '0x03000021ce00001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320b5f32da8c203317790be6e067470914b6d471a57173b29de72d9e23d8068dbe000000000000000000000101121c095c27242c878dce250b7b7f32c565edd2ccd374a0d04a63e1e7e333dc8d0982fe0800000000000000000000001da48cf6f200000000000000000000001da440abb200000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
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
  - '0x03000021ce00001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320b5f32da8c203317790be6e067470914b6d471a57173b29de72d9e23d8068dbe000000000000000000000101121c095c27242c878dce250b7b7f32c565edd2ccd374a0d04a63e1e7e333dc8d0982fe0800000000000000000000001da48cf6f200000000000000000000001da440abb200000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x2a481c78331332c557a1b579e4d9ada50b906ca1'
  says: the routing module sends this origin to 0x2a481c78331332c557a1b579e4d9ada50b906ca1
  for:
  - notes
- id: route-step-3
  call: '0x2a481c78331332c557a1b579e4d9ada50b906ca1'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000021ce00001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320b5f32da8c203317790be6e067470914b6d471a57173b29de72d9e23d8068dbe000000000000000000000101121c095c27242c878dce250b7b7f32c565edd2ccd374a0d04a63e1e7e333dc8d0982fe0800000000000000000000001da48cf6f200000000000000000000001da440abb200000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - - '0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5'
    - '0xf63348536c1c02f614939156cafedefd86bca135'
  - 1
  says: the module's tree includes 0xf63348536c1c02f614939156cafedefd86bca135 for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 validators and threshold 2 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "c4947a5b6132a9452514ebb4551df8a2c19a6928d09d8259c59889744b108887"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xf63348536c1c02f614939156cafedefd86bca135#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xc791118ac909532231675b0a3321b31b592c706daff2139297bca4332a47fea0) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 4114 for recipient 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xf63348536c1c02f614939156cafedefd86bca135: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,656,915.

- Route check: Routes naming it at the block: HyperlaneBridgeAdapter 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
