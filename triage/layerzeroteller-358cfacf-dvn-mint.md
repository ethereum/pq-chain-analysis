---
id: layerzeroteller-358cfacf-dvn-mint
format: 2
title: "Forged bridge messages mint Sonic USD vault shares with nothing paid in"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  name: "LayerZeroTeller"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x358cfacf00d0b4634849821bb3d1965b472c776a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  file: "LayerZeroTeller.sol"
  line: 4959
  has: "vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "vault()(address)"
  is: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  says: "the vault whose shares it mints"
  for: [what]
- id: "vault-name"
  call: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  fn: "name()(string)"
  is: "Sonic USD"
  says: "the vault's name on chain"
  for: [what]
- id: "allow-rule"
  source: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  file: "LayerZeroTeller.sol"
  line: 5174
  has: "if (!source.allowMessagesFrom) revert LayerZeroTeller__MessagesNotAllowedFrom(_origin.srcEid);"
  says: "a message from a chain that is switched off is refused"
  for: [notes]
- id: "route-open"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30332]
  is: [true, true, 100000]
  says: "messages from Sonic are let in"
  for: [what, notes]
- id: "vault-lets-mint"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae", "0x39d6ba32"]
  is: true
  says: "the vault lets this teller mint its shares"
  for: [what, notes]
- id: "symbol"
  call: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  fn: "symbol()(string)"
  is: "scUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  fn: "totalSupply()(uint256)"
  is: 1337897086
  says: "the supply here is 1,337 scUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "peers(uint32)(bytes32)"
  args: [30332]
  is: "0x000000000000000000000000358cfacf00d0b4634849821bb3d1965b472c776a"
  says: "a sender is set for Sonic, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a", 30332]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Sonic counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000358cfacf00d0b4634849821bb3d1965b472c776a000000000000000000000000000000000000000000000000000000000000767c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Sonic counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "no-delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set on LayerZero's endpoint, so one must be named before any verifier changes"
  for: [justification, action, notes]
- id: "authority"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "authority()(address)"
  is: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  says: "the contract that says who may call what here"
  for: [notes]
- id: "name-delegate"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc", "0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xca5eb5e1"]
  is: true
  says: "a timelock may name the delegate, who sets the verifiers"
  for: [justification, action, notes]
- id: "name-delegate-other"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xca5eb5e1"]
  is: false
  says: "another account may not"
  for: [notes]
- id: "timelock-delay"
  call: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "what that timelock does waits at least a day"
  for: [notes]
- id: "authority-owner"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "owner()(address)"
  is: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
  says: "the same timelock owns the authority"
  for: [notes]
- id: "owner"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the teller has no owner: what it allows is up to its authority"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c945764ab919c47e13bb78790bdb2b01fc913dc3/message-minters-below-12/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c945764ab919c47e13bb78790bdb2b01fc913dc3/message-minters-below-12/MintersBelow10.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero teller of the Sonic USD vault: it mints vault shares (scUSD), with nothing paid in, when a message from Sonic says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys mints shares at will.

## Evidence

- [Its code](https://etherscan.io/address/0x358cfacf00d0b4634849821bb3d1965b472c776a#code) has the vault mint shares for whatever a delivered message states, with nothing paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sonic through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c945764ab919c47e13bb78790bdb2b01fc913dc3/message-minters-below-12/run-1.txt), test keys in the verifiers' place mint 1,337 scUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The teller then checks the sender it has on file and that the source chain is switched on (LayerZeroTeller.sol line 5174), and has the vault mint shares with vault.enter, which takes no asset (line 4959). It has no pause on this path. The route from Sonic is on, and the vault lets this teller mint.

A sender is set for one chain, Sonic. Who can change it: no delegate is set on LayerZero's endpoint, and the teller has no owner. Through the teller's authority, the TimelockController 0xfb6ec7cc (a day's delay), which also owns the authority, may name a delegate in one call, and that delegate sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,054 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x358cfacf00d0b4634849821bb3d1965b472c776a: verified, name LayerZeroTeller
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
