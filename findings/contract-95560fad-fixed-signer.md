---
id: contract-95560fad-fixed-signer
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
  address: "0x95560fad0945adf1f09551580c92d274f8538dac"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x95560fad0945adf1f09551580c92d274f8538dac#code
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
  call: "0x95560fad0945adf1f09551580c92d274f8538dac"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xb3ac35d3988bca8c2ffd195b1c6bee18536b317b"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x95560fad0945adf1f09551580c92d274f8538dac"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x95560fad0945adf1f09551580c92d274f8538dac"
  has: "0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000b3ac35d3988bca8c2ffd195b1c6bee18536b317b"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x95560fad0945adf1f09551580c92d274f8538dac"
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
  call: "0x95560fad0945adf1f09551580c92d274f8538dac"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x03ef761dcfda2295d2f5e7b698df51d380162cbe1cfa5b1f48fba963808f51f1f2829133221f369575509044675302cd61e52c6274d79f289ce3725340980dc7000021fd36837f04886957ff6666e53ef828ed21fcd551c2be0d208eac74a539a413194451567c5378eebb31da8b8455bbcc3ec59030b38bc96038a7415b2968dc4da89f1cdc881281b80bcc8a09c15b4e694f942e5ae2dd818b1f8887e7e71750fc7e8dd81f612a875f1038f9ce2beca4c0fccdc9810999db36b0ccb4f5557a4d5ac8545b1b", "0x03000021fb1565841e02411565ef1a14decfbe83d2e987cced918cd752508a3d9c55deb67148d14d1700000001000000000000000000000000e24a3dc889621612422a64e6388927901608b91d000000000000000000000000e6baa323545bd92a5db289f5368a5edeec059b52000000000000000000000000000000000000000000000878678326eac9000000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x95560fad0945adf1f09551580c92d274f8538dac"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x03ef761dcfda2295d2f5e7b698df51d380162cbe1cfa5b1f48fba963808f51f1f2829133221f369575509044675302cd61e52c6274d79f289ce3725340980dc7000021fd36837f04886957ff6666e53ef828ed21fcd551c2be0d208eac74a539a413194451567c5378eebb31db8b8455bbcc3ec59030b38bc96038a7415b2968dc4da89f1cdc881281b80bcc8a09c15b4e694f942e5ae2dd818b1f8887e7e71750fc7e8dd81f612a875f1038f9ce2beca4c0fccdc9810999db36b0ccb4f5557a4d5ac8545b1b", "0x03000021fb1565841e02411565ef1a14decfbe83d2e987cced918cd752508a3d9c55deb67148d14d1700000001000000000000000000000000e24a3dc889621612422a64e6388927901608b91d000000000000000000000000e6baa323545bd92a5db289f5368a5edeec059b52000000000000000000000000000000000000000000000878678326eac9000000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x212995263c035c9522a82305c48ffe48cbfaba06c230b8c5a6ef30bcbb39f924"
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
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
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
  code: "0xb3ac35d3988bca8c2ffd195b1c6bee18536b317b"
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
  - '0x03000021fb1565841e02411565ef1a14decfbe83d2e987cced918cd752508a3d9c55deb67148d14d1700000001000000000000000000000000e24a3dc889621612422a64e6388927901608b91d000000000000000000000000e6baa323545bd92a5db289f5368a5edeec059b52000000000000000000000000000000000000000000000878678326eac9000000'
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
  - '0x03000021fb1565841e02411565ef1a14decfbe83d2e987cced918cd752508a3d9c55deb67148d14d1700000001000000000000000000000000e24a3dc889621612422a64e6388927901608b91d000000000000000000000000e6baa323545bd92a5db289f5368a5edeec059b52000000000000000000000000000000000000000000000878678326eac9000000'
  is: '0x47d06f46ac146815ae68b227916ef79e4f7b5501'
  says: the routing module sends this origin to 0x47d06f46ac146815ae68b227916ef79e4f7b5501
  for:
  - notes
- id: route-step-3
  call: '0x47d06f46ac146815ae68b227916ef79e4f7b5501'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000021fb1565841e02411565ef1a14decfbe83d2e987cced918cd752508a3d9c55deb67148d14d1700000001000000000000000000000000e24a3dc889621612422a64e6388927901608b91d000000000000000000000000e6baa323545bd92a5db289f5368a5edeec059b52000000000000000000000000000000000000000000000878678326eac9000000'
  is:
  - - '0x650e241590dbaace6bc94b66ab582daef47b35dd'
    - '0x95560fad0945adf1f09551580c92d274f8538dac'
  - 1
  says: the module's tree includes 0x95560fad0945adf1f09551580c92d274f8538dac for this origin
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
  claims: "97b1d5d66e89a0887697a9db32a22062132fd177c1f8df06334803753f5af468"
related: []
---

## What happens

This Hyperlane module passes a message only with signatures from two of its three validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0x95560fad0945adf1f09551580c92d274f8538dac#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x212995263c035c9522a82305c48ffe48cbfaba06c230b8c5a6ef30bcbb39f924) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 358974494 for recipient 0xe24a3dc889621612422a64e6388927901608b91d. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

### Checks

- eth_getCode at block 26,690,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x95560fad0945adf1f09551580c92d274f8538dac: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,645,189.

- Route check: Routes naming it at the block: hyperc20collateral-69120888-multisig-ism-validators; usnupgradeablehyperlane-da67b428-signed-shortcut-lost; stakingvaultoftupgradeablehyperlane-e24a3dc8-dvn-release; and 2 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
