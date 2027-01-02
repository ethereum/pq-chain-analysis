---
id: synctoken-f1d50fc0-dvn-mint
format: 2
title: "Forged bridge messages mint SYNC without backing"
status: candidate
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; with no owner or delegate, nobody can switch its verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  name: "SyncToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf1d50fc071eef0861084c4fba86cdf8424a965aa#code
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
action: "Move holders to a token whose verifiers can switch to post-quantum ones; nobody can change this token's verifiers."
evidence_level: executed
checks:
- id: "mint"
  source: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  file: "src/SyncToken.sol"
  line: 211
  has: "_mint(to, amount - bridgeFee);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "symbol()(string)"
  is: "SYNC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "totalSupply()(uint256)"
  is: 131922468445712000000000000
  says: "the supply here is 131,922,468 SYNC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000f1d50fc071eef0861084c4fba86cdf8424a965aa"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf1d50fc071eef0861084c4fba86cdf8424a965aa", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f1d50fc071eef0861084c4fba86cdf8424a965aa0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with 0 required verifiers, and three of 4 optional"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf1d50fc071eef0861084c4fba86cdf8424a965aa"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set at the endpoint, so nobody may change the library or the verifiers"
  for: [justification, action, notes]
- id: "no-owner"
  selector: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "owner()"
  absent: true
  says: "the contract has no owner() function, so nobody can name a delegate"
  for: [justification, action, notes]
- id: "app-config"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x39e3f938000000000000000000000000f1d50fc071eef0861084c4fba86cdf8424a965aa0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "these verifiers are the app's own setting, not LayerZero's default, so a change of the default does not reach it"
  for: [justification, action, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/MintersBelow33.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0015bda9e930cf170c5b6525d31e1e78ff783207/message-minters-peers-35/sync-peers.md"
  says: "on every EVM peer token() is the peer itself with a balance of 0; the Solana peer is not read"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: ["synctoken-f1d50fc0-signed-shortcut-lost"]
---

## What happens

This contract is the LayerZero bridge of SYNC: it mints SYNC when a message from BNB Chain says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints SYNC at will.

## Evidence

- [Its code](https://etherscan.io/address/0xf1d50fc071eef0861084c4fba86cdf8424a965aa#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt), test keys in the verifiers' place mint 131,922,468 SYNC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at SyncToken.sol line 211.

Peers are set for 9 chains; the run uses BNB Chain. Who can change it: nobody. It has no owner and no delegate is set at the endpoint, so nobody can call setConfig, setReceiveLibrary or setDelegate. The receive library and its verifiers are the app's own setting, so a change of LayerZero's default does not reach it.

Rating: a forged mint creates new units, so the loss falls on holders by dilution and on whoever buys the minted tokens. Nothing in the token's administration can change the verifiers, and the only fix is a new token holders move to: HIGH. The verifiers' own admins are outside the token's administration, which is no fix.

### Checks

- eth_getCode at block 26,740,000: 8,773 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xf1d50fc071eef0861084c4fba86cdf8424a965aa: verified, name SyncToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Peers on other chains (record: check peers-read), read with public RPCs on 2027-01-02: on BNB Chain, Polygon, Arbitrum, Base, Ink, HyperEVM, Robinhood and Arc, token() is the peer itself and its own balance is 0, so those peers burn and mint and hold no escrow. The Solana peer (eid 30168) is not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token; the Solana peer is a question.

### Questions

- Is the Solana peer (eid 30168) a lockbox holding real tokens? Nothing here reads it. If it is, forged tokens minted here and sent there redeem it, which makes this CRITICAL by the home-lockbox rule (#7524).
