---
id: hyperc20pausable-c210b2cb-validator-mint
format: 2
title: "Forged Hyperlane validator signatures mint LYX on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Two forged validator keys mint LYX; the owner can switch the security module once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  name: "HypERC20Pausable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc210b2cb65ed3484892167f5e05f7ab496ab0598#code
  proxy_of: "0x28a32d8ae251578421ed370cdc34faf01414ab22"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x32fdda6b6cfe7571c25e3eadefc9f4fad60c912b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route at a security module that checks post-quantum signatures, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x28a32d8ae251578421ed370cdc34faf01414ab22"
  file: "node_modules/@hyperlane-xyz/core/contracts/token/HypERC20.sol"
  line: 82
  has: '_mint(_recipient, _amount);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  fn: "symbol()(string)"
  is: "LYX"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  fn: "totalSupply()(uint256)"
  is: 1227018283407354849257537
  says: "1,227,018 LYX exist"
  for: [evidence-3, notes]
- id: router
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  fn: "routers(uint32)(bytes32)"
  args: [42]
  is: "0x000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab0598"
  says: "a router is enrolled for LUKSO, so transfers from there are accepted"
  for: [what, notes]
- id: own-ism
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  fn: "interchainSecurityModule()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "it names no module of its own, so the Mailbox's default decides"
  for: [what, notes]
- id: mailbox
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  fn: "mailbox()(address)"
  is: "0xc005dc82818d67af737725bd4bf75435d065d239"
  says: "its Mailbox"
  for: [notes]
- id: default
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "defaultIsm()(address)"
  is: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the Mailbox's default module"
  for: [evidence-2, notes]
- id: path1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x03000000010000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x123039db6c480f8383e2c6bc6e164233aac94f88", "0x5777ee08c03e71a7381166d263bd67319a323adf"], 2]
  says: "it needs both of two modules for a message from LUKSO"
  for: [evidence-2, notes]
- id: pause
  call: "0x123039db6c480f8383e2c6bc6e164233aac94f88"
  fn: "paused()(bool)"
  is: false
  says: "the first is a pause switch, not paused"
  for: [notes]
- id: path2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  fn: "route(bytes)(address)"
  args: ["0x03000000010000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: "0x7192d55c88f1b5b0e00fe9189db721981bbde37b"
  says: "the second sends a message from LUKSO to 0x7192d55c"
  for: [evidence-2, notes]
- id: path3
  call: "0x7192d55c88f1b5b0e00fe9189db721981bbde37b"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x03000000010000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91", "0x59d94f3e44dacf6d62977838d1db93383dbfd455"], 1]
  says: "which takes either of two multisigs"
  for: [evidence-2, notes]
- id: validators
  call: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x03000000010000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x101ce77261245140a0871f9407d6233c8230ec47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the message-id multisig needs 2 of 3 validators"
  for: [what, evidence-2, justification, notes]
- id: root-validators
  call: "0x5016fe59fa8d2d96687eb9b4a552e09fbd0d9c91"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x03000000010000002a000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000001000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab059800000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x101ce77261245140a0871f9407d6233c8230ec47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the Merkle-root multisig has the same validators and threshold"
  for: [notes]
- id: multisig-code
  bytecode: "0x59d94f3e44dacf6d62977838d1db93383dbfd455"
  has: '735371942d3ed75b10d77f0f4184ddc85cc35a14205af4'
  says: "the multisig delegates to the multisig code 0x5371942d"
  for: [evidence-2, notes]
- id: recover
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "AbstractMultisigIsm.sol"
  line: 87
  has: 'address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));'
  says: "each validator signature is recovered with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: owner
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  fn: "owner()(address)"
  is: "0x1f6327208f6b682deb1de14b2faf52804ed69692"
  says: "the owner, who may change the security module"
  for: [justification, action, notes]
- id: set-ism
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  data: "0x0e72cc0600000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd455"
  from: "0x1f6327208f6b682deb1de14b2faf52804ed69692"
  is: "0x"
  says: "called by the owner, a change of the security module succeeds"
  for: [justification, action, notes]
- id: set-ism-other
  call: "0xc210b2cb65ed3484892167f5e05f7ab496ab0598"
  data: "0x0e72cc0600000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd455"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: profile-owner
  call: "0x1f6327208f6b682deb1de14b2faf52804ed69692"
  fn: "owner()(address)"
  is: "0x63c35abf1c02b6af37da3a45e69d47ac71dd5c7e"
  says: "the profile's owner is its key manager"
  for: [notes]
- id: km-target
  call: "0x63c35abf1c02b6af37da3a45e69d47ac71dd5c7e"
  fn: "target()(address)"
  is: "0x1f6327208f6b682deb1de14b2faf52804ed69692"
  says: "which acts for that profile"
  for: [notes]
- id: via-km
  call: "0x63c35abf1c02b6af37da3a45e69d47ac71dd5c7e"
  data: "0x09c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e444c028fe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab05980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000240e72cc0600000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd4550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa3f6b9c3c1d2b2d49e8fa8abca49c4286150b525"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "called by the Safe, the key manager has the profile set the token's security module"
  for: [justification, action, notes]
- id: via-km-other
  call: "0x63c35abf1c02b6af37da3a45e69d47ac71dd5c7e"
  data: "0x09c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e444c028fe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c210b2cb65ed3484892167f5e05f7ab496ab05980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000240e72cc0600000000000000000000000059d94f3e44dacf6d62977838d1db93383dbfd4550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe-threshold
  call: "0xa3f6b9c3c1d2b2d49e8fa8abca49c4286150b525"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the Safe needs one signature"
  for: [notes]
- id: safe-owners
  call: "0xa3f6b9c3c1d2b2d49e8fa8abca49c4286150b525"
  fn: "getOwners()(address[])"
  is: ["0x0dfed68613a8a99ae14e3550c2f8c34311079584"]
  says: "of its one owner"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/run-7.txt"
  says: "the run on a fork: minted with test keys, and refused with one key fewer"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/MintersBelow7.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read: default module to the 2-of-3 multisig, ECDSA line, mint line, and the one-owner Safe that changes the module through the key manager; the run mints with two test keys, not with one"
  claims: "264f75d16d1ba88153d4ff5a525d33ba92831cc2b292d75d60db6094e5acb44b"
related: []
---

## What happens

LYX on Ethereum is its own Hyperlane bridge: it mints LYX when a transfer message from another chain arrives. A message from LUKSO passes on ECDSA signatures of 2 of 3 validators. A quantum attacker who derives those keys mints LYX to itself, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0xc210b2cb65ed3484892167f5e05f7ab496ab0598#code) mints the LYX a delivered message states.
- [Its security module](https://etherscan.io/address/0x59d94f3e44dacf6d62977838d1db93383dbfd455) asks 2 of 3 validators to sign a message from LUKSO; each signature is recovered with ECDSA.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/run-7.txt), two test keys push a forged message from LUKSO through the real contracts and mint 1,227,018 LYX, as many as existed; with one, nothing.

## Reviewer notes

### Mechanism

Mailbox.process asks the recipient's security module to verify the message, then calls handle, which decodes a receiver and an amount and mints at HypERC20.sol line 82. The router names no module, so the Mailbox's default 0x9890de74 decides. It needs both the pause switch 0x123039db, which is not paused, and the routing module 0x5777ee08, which sends a message from LUKSO to 0x7192d55c; that takes either a Merkle-root or a message-id multisig of the same 2 of 3 validators. The run gives metadata only to the message-id multisig 0x59d94f3e, replaces the first 2 validator addresses in its code with test keys, and changes nothing else.

Who can change it: 0x1f632720, a LUKSO Universal Profile, owns the token. Its key manager 0x63c35abf lets the Safe 0xa3f6b9c3, whose one owner signs alone, call other contracts through it, and that call sets the security module.

Rating: the owner sets the security module, one setting, but no module checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,921 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x28a32d8ae251578421ed370cdc34faf01414ab22
- EIP-1967 admin slot at block 26,738,500: 0x32fdda6b6cfe7571c25e3eadefc9f4fad60c912b
- Sourcify for 0xc210b2cb65ed3484892167f5e05f7ab496ab0598: verified, name TransparentUpgradeableProxy
- Sourcify for 0x28a32d8ae251578421ed370cdc34faf01414ab22: verified, name HypERC20Pausable
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,227,018 LYX; what they would sell for was not measured.
- Refused in the run: the same message with 1 test keys.
- Not run: the other routes (Base, whose multisig needs 3 of 5).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
