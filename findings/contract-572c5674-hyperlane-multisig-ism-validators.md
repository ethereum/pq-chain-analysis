---
id: contract-572c5674-hyperlane-multisig-ism-validators
format: 2
title: "Hyperlane module for Superseed trusts four of six ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x572c56742bf8bc6629b85f24db40070e4d1b71b8"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x572c56742bf8bc6629b85f24db40070e4d1b71b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x572c56742bf8bc6629b85f24db40070e4d1b71b8"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x55880ac03fdf15fccff54ed6f8a83455033edd22", "0x68f3a3b244f6ddc135130200a6b8729e290b4240", "0x6ff4554cffbc2e4e4230b78e526eab255101d05a", "0xdc2b87cb555411bb138d3a4e5f7832c87fae2b88"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x572c56742bf8bc6629b85f24db40070e4d1b71b8"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000055880ac03fdf15fccff54ed6f8a83455033edd2200000000000000000000000068f3a3b244f6ddc135130200a6b8729e290b42400000000000000000000000006ff4554cffbc2e4e4230b78e526eab255101d05a000000000000000000000000dc2b87cb555411bb138d3a4e5f7832c87fae2b88"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x572c56742bf8bc6629b85f24db40070e4d1b71b8"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x572c56742bf8bc6629b85f24db40070e4d1b71b8"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0xde523cf3"
  is: "0x000000000000000000000000f5b0e5dbc75982a44025253612f98fbab146d161"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000014d20101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "0xf5b0e5db wants two of its two modules, 0xff641195 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000014d20101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000073145ab212a639a5ac6d27d2bdc1a598f778b54d"
  says: "for a message from Superseed, 0xff641195 hands the check to 0x73145ab2"
  for:
  - evidence-2
- id: "step-3"
  call: "0x73145ab212a639a5ac6d27d2bdc1a598f778b54d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000014d20101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000002cc6bc04bf82db1a46339a3a374171b030feb672000000000000000000000000572c56742bf8bc6629b85f24db40070e4d1b71b8"
  says: "0x73145ab2 wants one of its two modules, 0x572c5674 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "owner()(address)"
  is: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  says: "the owner of the route, a Safe that needs one signature"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x2cc6bc04bf82db1a46339a3a374171b030feb672"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000055880ac03fdf15fccff54ed6f8a83455033edd2200000000000000000000000068f3a3b244f6ddc135130200a6b8729e290b42400000000000000000000000006ff4554cffbc2e4e4230b78e526eab255101d05a000000000000000000000000dc2b87cb555411bb138d3a4e5f7832c87fae2b88"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc06000000000000000000000000572c56742bf8bc6629b85f24db40070e4d1b71b8"
  is: "0x"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  says: "the owner of the route 0x6e34d5f4 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc06000000000000000000000000572c56742bf8bc6629b85f24db40070e4d1b71b8"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "interchainSecurityModule()(address)"
  is: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  says: "the route 0x6e34d5f4 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000014d20000000000000000000000001a135822be43bc5b6fca42a9d3b1c314c426178c000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e742480000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "for a message from Superseed to it, 0xf5b0e5db passes the check on to 0xff641195"
  for:
  - notes
- id: "safe-t"
  call: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  fn: "getThreshold()(uint256)"
  is: "1"
  says: "the route's owner is a Safe with a threshold of one"
  for:
  - justification
  - notes
- id: "safe-o"
  call: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  fn: "getOwners()(address[])"
  is: ["0x9c44e853894b16733e21745745b2c05df99afb78", "0x8a5a84a048f14fd8793c97b6005a2e9b54af5716", "0x91e659ab0e4eaec222be7c39f983214b92115771"]
  says: "the Safe has three owners"
  for:
  - justification
  - notes
- id: "token"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "wrappedToken()(address)"
  is: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  says: "the route mints its token TigerOG on a passing message"
  for:
  - what
  - evidence-2
  - notes
- id: "holds"
  call: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6e34d5f4e90ac603e4d832282a4696219e742480"]
  is: "0"
  says: "the route holds no TigerOG"
  for:
  - what
  - evidence-2
  - notes
- id: "mint-max"
  call: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0x6e34d5f4e90ac603e4d832282a4696219e742480"]
  is: "0"
  says: "the route's maximum mint limit for TigerOG is zero"
  for:
  - what
  - evidence-2
  - notes
- id: "mint-now"
  call: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  fn: "mintingCurrentLimitOf(address)(uint256)"
  args: ["0x6e34d5f4e90ac603e4d832282a4696219e742480"]
  is: "0"
  says: "the route can mint no TigerOG at the block"
  for:
  - what
  - notes
- id: "mint-src"
  source: "0x9b1ff392d4f319cf346fb975339465fb4509acd7"
  file: "HypXERC20.sol"
  line: 53
  has: "wrappedToken.mint(_recipient, _amountOrId);"
  says: "on a message the route mints its token to the recipient"
  for:
  - what
  - evidence-2
  - notes
- id: "pausable"
  call: "0x162c202229268970f06480beed0e8a82725a5b60"
  fn: "owner()(address)"
  is: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the PausableIsm 0x162c2022 that the route also asks has another owner"
  for:
  - notes
- id: "pause-src"
  source: "0x162c202229268970f06480beed0e8a82725a5b60"
  file: "PausableIsm.sol"
  line: 32
  has: "return true;"
  says: "the second module passes any message unless paused"
  for:
  - what
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (implementation sources from Sourcify, full read of the live default-ISM tree, historical default
    ISM reads, Mailbox Process events)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-572c5674-r, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Re-settled after a requeue: the reader had briefly read a retired ISM as a retired copy (not
    affected), but AUTHOR.md lines 163-166 keep a dormant finding when a live key could restart the path. An immutable
    Hyperlane multisig ISM clone that no current route reaches; the 6-of-10 owner Safe could route to it again by
    one call: dormant LOW PQ-5 (candidate). Re-rated MEDIUM to LOW. A refuter agreed again.'
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. The TigerOG route 0x6e34d5f4 reaches it through its own module, so it is not dormant. Its owner, a one-signature Safe that also owns the token, can switch it; the mint limit is zero but has a setter, so it is rated by design, and no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26)."
  claims: "1f997599e9c994b0df795f82c98491922530b2f12adf3a205e332150da39464d"
related: []
---

## What happens

This Hyperlane module decides whether a message from Superseed is genuine: four of its six validators must have signed it with ECDSA. One route trusts it; it mints TigerOG with a zero mint limit and holds none. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x572c56742bf8bc6629b85f24db40070e4d1b71b8#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x6e34d5f4e90ac603e4d832282a4696219e742480) accepts messages from Superseed through this module; a passing message mints its token TigerOG, whose mint limit is zero, and it holds none.
- [A second module](https://etherscan.io/address/0x2cc6bc04bf82db1a46339a3a374171b030feb672) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module through a module of its own. The route's own module is an aggregation of a PausableIsm, 0x162c202229268970f06480beed0e8a82725a5b60, which passes any message unless its owner pauses it, and a routing module, 0xff641195, that hands a check for Superseed to 0x73145ab212a639a5ac6d27d2bdc1a598f778b54d. An aggregation module wants one of two: this module or 0x2cc6bc04, with the same validators and the same threshold, so four validator keys are enough for the route. The route mints its token TigerOG on a passing message; its mint limit is zero at the block and it holds none. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): the route's own owner, 0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b, can name another module for it with one setter call (setInterchainSecurityModule on 0x6e34d5f4e90ac603e4d832282a4696219e742480). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x572c56742bf8bc6629b85f24db40070e4d1b71b8: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- the route 0x6e34d5f4e90ac603e4d832282a4696219e742480: owner 0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b (a Safe with one of three signatures); it mints TigerOG with a mint limit of zero and holds none
- the PausableIsm 0x162c202229268970f06480beed0e8a82725a5b60: its owner is 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, who can pause it; not counted as the fix

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: LOW stays (#5330): it was called dormant, but the TigerOG route reaches it through a module of its own. Read again at block 26,700,000; the earlier question on this is answered.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
