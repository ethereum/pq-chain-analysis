---
id: contract-dc5172fc-fixed-signer
format: 2
title: "Hyperlane module refuses messages if two of four fixed validators take real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its four validators are fixed in its code; if two take real code, none passes; recipients can't make them vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdc5172fc42bf687863a23a475d8f856529f23222#code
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
- id: mailbox-default
  call: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000dc5172fc42bf687863a23a475d8f856529f23222"
  at: 26700000
  says: "this module is the default of a second Mailbox, which the gateway uses"
  for: [notes]
- id: mailbox-owner
  call: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  fn: "owner()(address)"
  is: "0xd01f5a8761f388797429c8c4957d9559ffde8b96"
  at: 26700000
  says: "a live account owns that Mailbox and can set another default"
  for: [notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: "vt"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x012c55aaf08b998bcf2574ea3f7ac570dd520a17", "0x063cbcc499aae93b48f10c869de03905d32568da", "0x3160f2ddaaf2e50650abf34e82f9bb326d97afdf", "0xa4f6273675d9d674d76d10e085a64ae0ed6f0745"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  has: "735641bd06b156c76bc8384033cdf29516c9bff0d1"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  has: "000000000000000000000000012c55aaf08b998bcf2574ea3f7ac570dd520a17000000000000000000000000063cbcc499aae93b48f10c869de03905d32568da0000000000000000000000003160f2ddaaf2e50650abf34e82f9bb326d97afdf000000000000000000000000a4f6273675d9d674d76d10e085a64ae0ed6f0745"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5641bd06b156c76bc8384033cdf29516c9bff0d1"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 24
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5641bd06b156c76bc8384033cdf29516c9bff0d1"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [109, 119]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - evidence-3
  - justification
- id: "zero"
  source: "0x5641bd06b156c76bc8384033cdf29516c9bff0d1"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [139, 140]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000004b2f6f2865344ed36b9df66d098954f1c66b3a01b2da5f5924ddd1dac9262faa4f693b50302edcbb10ee6454b44bf9dca08454c0000003ac152d9750eafd1368a654c48809368683c51f5c39f40541aabeb057e1a39cb581cfb52e6c4e67d695f151ed3ae7fc1e63aef1b6048991038ceb74d5bc3399ade1b0f0e1cf4a9062bed1898c61e8eb63717fdfc968017b7d18e2d4f9b98e7cf3ca764190603af71e5891e04879d26a525aa2463cd4e806bede28979fa9a0f75fe5b1cb6740b3205fea65d12e07e6fcf62a8cdaff66638ffc38f7036034d442adc49e242041830c52ffcaedffdd20ccb5e324b64f38fcdaa863aeb79655ab4990100f31b", "0x030000003a04393f3a0000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000010000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a142a6055f069814481eb4b3fb222f2ce6b69d32c140000000000000000000000000000000000000000000000000000000000000000001b000100000101142a6055f069814481eb4b3fb222f2ce6b69d32c14000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000067000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a1429163d789c2f891ca852579c583ce6a6278ef0300000000000000000000000000000000000000000000000000000000000000000001b000100000101145510f368085c88c6afc01158b53be83c7c9dc5ec0000000000000000000000000000000000000000000000000000000000000000000000006001030135288a6ac58b806ac6dd006ac82e800000000000000000000000174876e800000000000003f4800003f4800002a300000000000000000000056bc75e2d6310000002010348000000000000002200000000000000230000000000000025"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xdc5172fc42bf687863a23a475d8f856529f23222"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x00000000000000000000000004b2f6f2865344ed36b9df66d098954f1c66b3a01b2da5f5924ddd1dac9262faa4f693b50302edcbb10ee6454b44bf9dca08454c0000003ac152d9750eafd1368a654c48809368683c51f5c39f40541aabeb057e1a39cb581cfb52e6c4e67d695e151ed3ae7fc1e63aef1b6048991038ceb74d5bc3399ade1b0f0e1cf4a9062bed1898c61e8eb63717fdfc968017b7d18e2d4f9b98e7cf3ca764190603af71e5891e04879d26a525aa2463cd4e806bede28979fa9a0f75fe5b1cb6740b3205fea65d12e07e6fcf62a8cdaff66638ffc38f7036034d442adc49e242041830c52ffcaedffdd20ccb5e324b64f38fcdaa863aeb79655ab4990100f31b", "0x030000003a04393f3a0000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000010000000000000000000000002781fe0a73af63568bcd26611e67cbfbe8690fa1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a142a6055f069814481eb4b3fb222f2ce6b69d32c140000000000000000000000000000000000000000000000000000000000000000001b000100000101142a6055f069814481eb4b3fb222f2ce6b69d32c14000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000067000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001e000100000404393f3a1429163d789c2f891ca852579c583ce6a6278ef0300000000000000000000000000000000000000000000000000000000000000000001b000100000101145510f368085c88c6afc01158b53be83c7c9dc5ec0000000000000000000000000000000000000000000000000000000000000000000000006001030135288a6ac58b806ac6dd006ac82e800000000000000000000000174876e800000000000003f4800003f4800002a300000000000000000000056bc75e2d6310000002010348000000000000002200000000000000230000000000000025"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x931e3848b2aa5479572e87ed8930a93adfd8f09fd11a206222d2bd79912c6725"
  to: "0x1aea57049cc962b0b1ad5efdca2c99a62be3ee71"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "validator-1"
  code: "0x012c55aaf08b998bcf2574ea3f7ac570dd520a17"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x063cbcc499aae93b48f10c869de03905d32568da"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x3160f2ddaaf2e50650abf34e82f9bb326d97afdf"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa4f6273675d9d674d76d10e085a64ae0ed6f0745"
  is: "empty"
  says: "validator 4 has no code at the block"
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 4 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused; no route names it at the block, so it is dormant."
  claims: "443ab44c4f179a24904ddc2118ed11b2d07d4aeb3e888237e338d6f6285b8ccc"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Record 95092dd lists 2 readers, neither a token route: a gateway (no transfer code, 0 tokens) and a TestRecipient, both switchable by a live account (nonce 205); search named; INFORMATIONAL holds."
  claims: "fc9cd4a2ae229efb382875cd70f947f9dbdd30f0b4619f50452bdf38a2785d0a"
---

## What happens

This Hyperlane module passes a message only with signatures from three of its four validators, fixed in its code. Once two of those accounts take real code, it refuses every message. The recipient cannot make a validator vouch, and routes that rely on it must move to a new one.

## Evidence

- [The module](https://etherscan.io/address/0xdc5172fc42bf687863a23a475d8f856529f23222#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x931e3848b2aa5479572e87ed8930a93adfd8f09fd11a206222d2bd79912c6725) passes its check again at the block; with one digit of one signature changed, it is refused.
- [The shared code](https://etherscan.io/address/0x5641bd06b156c76bc8384033cdf29516c9bff0d1#code) recovers each signature with ECDSA, compares it with the listed validators and refuses the message when one does not match.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5641bd06b156c76bc8384033cdf29516c9bff0d1 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 109-119 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: verify is a view that any contract or account can call; a relayer delivers the messages; the recipient is who loses. The message re-run here came from domain 70860602 for recipient 0x2781fe0a73af63568bcd26611e67cbfbe8690fa1. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module, and neither is a token route: a message gateway, 0x2781fe0a, which uses the default module of the Mailbox 0x1aea5704, and Hyperlane's TestRecipient 0x24326401, which names it. The same live account, 0xd01f5a87, owns that Mailbox and the TestRecipient and can name another module for each. No user's tokens cross through either, so the card stays INFORMATIONAL (the census on #6118).

### Checks

- eth_getCode at block 26,690,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; the check `clone` shows a fixed implementation
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0xdc5172fc42bf687863a23a475d8f856529f23222: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,130,209.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: its claims hold.
- 2026-12-28: #6071: the contracts that rely on it were searched, and what each is was read; none is a token route that relies on it alone.
