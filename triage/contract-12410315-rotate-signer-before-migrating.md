---
id: contract-12410315-rotate-signer-before-migrating
format: 2
title: Routing bridge validators must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Routes stop once two of the three equal-weight validators move to real code; the set can be replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  code: bytecode
  code_url: https://etherscan.io/address/0x124103158f2af26f33147d0552aec69f5a912f3f#code
  copies: 3
  family: 22a0a2c76e53700108ec8bbb874d1cae
  upgradeable: 'no'
value:
  usd: 19
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap a validator's key out of the bridge's validator set with updateValidatorSet before that validator's
  account moves to real code.
evidence_level: bytecode
checks:
- id: route
  bytecode: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  has: 63d2e5cf45
  says: the route function used by real relayer transactions is in the runtime code
  for:
  - evidence-1
  - what
- id: bridge
  call: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  fn: bridge()(address)
  is: '0xec318ee4384f7273570086c98970006746c5ac8b'
  says: the linked bridge whose validator set and relayers this contract trusts
  for:
  - what
- id: relayer
  bytecode: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  has: 7f541d5548
  says: the code asks the bridge isRelayer (0x541d5548) about the caller
  for:
  - what
- id: getset
  bytecode: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  has: 63cf331250
  says: the code reads the bridge's getValidatorSet()
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  has: 60200260200101515f015173ffffffffffffffffffffffffffffffffffffffff1603
  says: the recovered address is compared with the first field (hAddress) of each validator
  for:
  - evidence-1
  - what
- id: quorum
  bytecode: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  has: 610ad28360026118b6565b610add8360036118b6565b1015610b2557
  says: a route passes when 3 x signed weight >= 2 x total weight, else NotEnoughWeight
  for:
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  has: 7f095ea7b3
  says: the code approves a token to the route's target before calling it
  for:
  - what
- id: hotkey
  code: '0xde5f42793e0ff3e71268c31b00e9f92ca62c3cca'
  is: empty
  says: a validator's hot key holds no code at the block
  for:
  - what
- id: hotkey2
  code: '0x06ae2399e7f10aa628cc92ac98c51aa8f9074d35'
  is: empty
  says: a validator's hot key holds no code at the block
  for:
  - what
- id: hotkey3
  code: '0x18e6bdb37756e3472636dd7b93a0e86f9a0a9844'
  is: empty
  says: a validator's hot key holds no code at the block
  for:
  - what
- id: weights
  call: '0xec318ee4384f7273570086c98970006746c5ac8b'
  data: '0xcf331250'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000de5f42793e0ff3e71268c31b00e9f92ca62c3cca000000000000000000000000de5f42793e0ff3e71268c31b00e9f92ca62c3cca00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000006ae2399e7f10aa628cc92ac98c51aa8f9074d3500000000000000000000000006ae2399e7f10aa628cc92ac98c51aa8f9074d3500000000000000000000000000000000000000000000000000000000000f424000000000000000000000000018e6bdb37756e3472636dd7b93a0e86f9a0a984400000000000000000000000018e6bdb37756e3472636dd7b93a0e86f9a0a984400000000000000000000000000000000000000000000000000000000000f4240'
  says: 'getValidatorSet: three validators, hot and cold address equal, 1,000,000 weight each'
  for:
  - justification
- id: weight
  call: '0xec318ee4384f7273570086c98970006746c5ac8b'
  fn: totalValidatorWeight()(uint256)
  is: '3000000'
  says: the bridge's validators hold 3,000,000 weight in all
  for:
  - justification
- id: rotate
  source: '0xec318ee4384f7273570086c98970006746c5ac8b'
  file: src/Bridge.sol
  lines:
  - 220
  - 223
  has: onlyOwner
  says: updateValidatorSet replaces the validator set, owner only, with the current validators' quorum
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xec318ee4384f7273570086c98970006746c5ac8b'
  fn: owner()(address)
  is: '0x417ac50e32eb035075b9ba4800791b6e5992b028'
  says: the bridge's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x417ac50e32eb035075b9ba4800791b6e5992b028'
  min: 400
  says: the owner is a live account that sends transactions
  for:
  - notes
- id: usetx
  tx: '0x9c1c74603243d6819b8fbc1b2281095a8fe556e4840769d9cdc7adc754db10a2'
  to: '0x124103158f2af26f33147d0552aec69f5a912f3f'
  ok: true
  says: a relayer's route through this contract succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-12410315, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the quorum is 3*cw >= 2*tw, so one validator (a third) moving leaves routes working;
    it should say routes stop once more than a third of the weight (two of the three validators) moves (the card
    was edited after this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RoutingBridge (unverified): routes need ECDSA signatures from validators holding at least two thirds
    of the linked bridge''s weight; the bridge owner can replace validators. No validator can route alone, so PQ-17:
    moved to rotate-signer-before-migrating, INFORMATIONAL. Refuter agreed except the threshold wording (two of
    three must move), now corrected with checks. Whose and project open; candidate.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode routes need ECDSA signatures of at least 2/3 bridge weight; three validators at 1,000,000 each; updateValidatorSet owner-only"
  claims: "449b61841a8fb00ce2effabab34abce844e0232af8ffc4a058fa80567beefb77"
related: []
---

## What happens

This contract spends tokens it holds on routes a relayer submits, signed with ECDSA by validators holding at least two thirds of the weight in a linked bridge. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The route function](https://etherscan.io/address/0x124103158f2af26f33147d0552aec69f5a912f3f#code) adds a signer's weight only when it matches a validator's hot address, and needs at least two thirds of the total.
- [updateValidatorSet](https://etherscan.io/address/0xec318ee4384f7273570086c98970006746c5ac8b#code) lets the bridge's owner install a new validator set that the current validators sign.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly. Selector 0xd2e5cf45 (the route) first asks the bridge 0xec318ee4 (an immutable, also returned by bridge()) isRelayer(msg.sender), checks a deadline and an unused nonce, then verifies the signatures: it reads getValidatorSet() and totalValidatorWeight() from the bridge, recovers each 65-byte signature over the EIP-712 digest (domain RoutingBridge), compares the recovered address with the first field of each validator (hAddress), rejects a validator counted twice, adds its weight, and reverts with NotEnoughWeight unless 3 x weight >= 2 x total; with three validators of 1,000,000 each, two signatures suffice, so one validator moving to real code leaves routes working and two stop them. It then checks its own token balance, approves the target and calls it with the route's data. The bridge (verified) holds three validators of equal weight, hot and cold address equal, none with code at the block. updateValidatorSet (lines 220-223) is onlyOwner and needs the current validators' cold-key quorum; the owner is an EOA that has sent transactions and is also a relayer.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: the bytecode calls only the precompile through ECDSA recover and compares addresses; no isValidSignature selector is called.
- Ruled out: a direct call by a validator that does the same act: the route is relayer-only and needs the quorum, so PQ-19 does not apply; the row's old issue (signed-shortcut-lost, a zkLink template note) described other code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS.
- Ruled out: an owner or rescue path that moves the held tokens: the runtime has only the route, a signature view, bridge(), a type hash getter and eip712Domain().
- Ruled out: a dead key: the validators' hot keys hold no code and have sent no transaction, so they are presumed live; the bridge owner is an EOA with transactions.

### Questions

- Rating under the protocol-change table, after #6053: who loses if a signer migrates unprepared, and who can still change the signers.
- Whose tokens are held here (19 USDC at the block): users' funds waiting to be routed, or the operator's float? Nothing on chain that I can read shows how tokens arrive.
- Which team runs this bridge? Neither the bytecode nor the bridge's verified source names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
