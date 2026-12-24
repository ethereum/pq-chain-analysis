---
id: contract-12410315-signer-quorum
format: 2
title: "Bridge router spends its tokens on two validators' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Forged keys spend its tokens; the code can't change, but the validators still sign and can move them."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x124103158f2af26f33147d0552aec69f5a912f3f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 19
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a router that checks post-quantum validator signatures and route the tokens to it."
evidence_level: source
checks:
- id: "route"
  bytecode: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  has: "63d2e5cf45"
  says: "the route function used by real relayer transactions is in the runtime code"
  for: [what, evidence-1]
- id: "bridge"
  call: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  fn: "bridge()(address)"
  is: "0xec318ee4384f7273570086c98970006746c5ac8b"
  says: "the linked bridge whose validator set and relayers this contract trusts"
  for: [what, evidence-3]
- id: "relayer"
  bytecode: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  has: "7f541d5548"
  says: "the code asks the bridge isRelayer (0x541d5548) about the caller"
  for: [what]
- id: "compare"
  bytecode: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  has: "60200260200101515f015173ffffffffffffffffffffffffffffffffffffffff1603"
  says: "the recovered address is compared with the first field (hAddress) of each validator"
  for: [evidence-1]
- id: "quorum"
  bytecode: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  has: "610ad28360026118b6565b610add8360036118b6565b1015610b2557"
  says: "a route passes when 3 x signed weight >= 2 x total weight, else NotEnoughWeight"
  for: [what, evidence-1, justification]
- id: "approve"
  bytecode: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  has: "7f095ea7b3"
  says: "the code approves a token to the route's target before calling it"
  for: [what]
- id: "weights"
  call: "0xec318ee4384f7273570086c98970006746c5ac8b"
  data: "0xcf331250"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000de5f42793e0ff3e71268c31b00e9f92ca62c3cca000000000000000000000000de5f42793e0ff3e71268c31b00e9f92ca62c3cca00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000006ae2399e7f10aa628cc92ac98c51aa8f9074d3500000000000000000000000006ae2399e7f10aa628cc92ac98c51aa8f9074d3500000000000000000000000000000000000000000000000000000000000f424000000000000000000000000018e6bdb37756e3472636dd7b93a0e86f9a0a984400000000000000000000000018e6bdb37756e3472636dd7b93a0e86f9a0a984400000000000000000000000000000000000000000000000000000000000f4240"
  says: "getValidatorSet: three validators, hot and cold address equal, 1,000,000 weight each"
  for: [what, evidence-3, justification]
- id: "weight"
  call: "0xec318ee4384f7273570086c98970006746c5ac8b"
  fn: "totalValidatorWeight()(uint256)"
  is: "3000000"
  says: "the bridge's validators hold 3,000,000 weight in all"
  for: [what, evidence-3]
- id: "rotate"
  source: "0xec318ee4384f7273570086c98970006746c5ac8b"
  file: "src/Bridge.sol"
  lines: [220, 223]
  has: "onlyOwner"
  says: "updateValidatorSet replaces the validator set, owner only, with the current validators' quorum"
  for: [notes]
- id: "owner"
  call: "0xec318ee4384f7273570086c98970006746c5ac8b"
  fn: "owner()(address)"
  is: "0x417ac50e32eb035075b9ba4800791b6e5992b028"
  says: "the bridge's owner at the block"
  for: [notes]
- id: "recent"
  tx: "0x11d338428732144d81895a787e7f87ba2b383ea3ea46474ce5b17a3762f7fe2a"
  to: "0x124103158f2af26f33147d0552aec69f5a912f3f"
  ok: true
  says: "a route signed by the validators succeeded in block 24,843,646"
  for: [evidence-2, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-12410315-rotate-signer-before-migrating
---

## What happens

This contract holds tokens and spends them on routes that a relayer submits, signed with ECDSA by two of a linked bridge's three validators. A quantum attacker who derives two validator keys and a relayer's key can route everything to itself.

## Evidence

- [The code](https://etherscan.io/address/0x124103158f2af26f33147d0552aec69f5a912f3f#code) recovers each signature, compares it with the bridge's validators and needs two thirds of their weight.
- [A signed route](https://etherscan.io/tx/0x11d338428732144d81895a787e7f87ba2b383ea3ea46474ce5b17a3762f7fe2a) went through in April 2026.
- The [linked bridge](https://etherscan.io/address/0xec318ee4384f7273570086c98970006746c5ac8b) has three validators of equal weight.

## Reviewer notes

### Mechanism

Unverified code. 0xd2e5cf45 asks the immutable bridge 0xec318ee4 isRelayer(msg.sender), checks a deadline and a nonce, reads getValidatorSet() and totalValidatorWeight(), recovers each 65-byte signature over an EIP-712 digest, adds each validator's weight once and needs 3 x weight >= 2 x total. It then approves a token it holds to the route's target and calls it. The relayer's key is an account that sends transactions, so it is as exposed. No proxy and no owner here. The bridge's updateValidatorSet needs its owner and the validators' cold keys. Rated MEDIUM (exposure rubric, step 3): a new contract, which the validators can route the tokens to.

### Checks

- eth_getCode at block 26,700,000: 6,529 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x124103158f2af26f33147d0552aec69f5a912f3f: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $19
- Ruled out: one validator being enough: each has a third of the weight.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
