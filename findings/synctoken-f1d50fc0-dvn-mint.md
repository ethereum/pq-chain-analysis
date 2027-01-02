---
id: synctoken-f1d50fc0-dvn-mint
format: 2
title: "Forged bridge messages mint SYNC without backing"
status: confirmed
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
- id: "peer-solana"
  call: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x315b63db382ee68f50ec51c630e8a60fda34376cd592714623d66c67bac36f79"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "verifiers-solana"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f1d50fc071eef0861084c4fba86cdf8424a965aa00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers, and three of 4 optional"
  for: [what, evidence-2, justification]
- id: "no-setconfig"
  selector: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "setConfig(address,address,(uint32,uint32,bytes)[])"
  absent: true
  says: "the contract has no setConfig selector, so no function changes its verifiers"
  for: [justification, action, notes]
- id: "no-setdelegate"
  selector: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "setDelegate(address)"
  absent: true
  says: "the contract has no setDelegate selector"
  for: [justification, action, notes]
- id: "no-setreceive"
  selector: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "setReceiveLibrary(address,uint32,address,uint256)"
  absent: true
  says: "the contract has no setReceiveLibrary selector"
  for: [justification, action, notes]
- id: "no-setsend"
  selector: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "setSendLibrary(address,uint32,address)"
  absent: true
  says: "the contract has no setSendLibrary selector"
  for: [justification, action, notes]
- id: "no-upgrade-to"
  selector: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo selector"
  for: [notes]
- id: "no-upgrade-to-and-call"
  selector: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall selector"
  for: [notes]
- id: "constructor-config"
  source: "0xf1d50fc071eef0861084c4fba86cdf8424a965aa"
  file: "src/SyncToken.sol"
  lines: [139, 145]
  has: "endpoint.setConfig(address(this), p.receiveLib, s);"
  says: "the constructor writes the peers, libraries and verifier config; no function writes them again"
  for: [justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f1d50fc071eef0861084c4fba86cdf8424a965aa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account the endpoint refuses to set a config for this token"
  for: [notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/minter-routes-7573/routes.txt"
  says: "every route with its peer, library, verifiers and fewest keys; the delegate and owner"
  for: [what, notes]
- id: "routes-read"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/minter-routes-7573/README.md"
  says: "four keys on every route, the same four verifiers and threshold; no setter function"
  for: [what, justification, action, notes]
- id: "switch-read"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/minter-routes-7573/switch.txt"
  says: "the delegate is the zero address, the token has no setter selector and no proxy; the endpoint refuses setConfig from another account"
  for: [justification, action, notes]
- id: "solana-peer"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/sync-solana-7573/README.md"
  says: "the Solana peer is an Adapter store locking 900,000,000 SYNC; its program is closed and cannot release it"
  for: [notes]
- id: "solana-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/sync-solana-7573/solana.txt"
  says: "the store, mint, escrow, PeerConfig, program and ProgramData accounts, and the close transaction"
  for: [notes]
- id: "solana-sim"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/sync-solana-7573/sim.txt"
  says: "a call to the closed OFT program fails with UnsupportedProgramId; the endpoint control loads"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d66a-6298-7422-85b2-9556eecc139f, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All nine routes need four keys; no owner, no delegate, no setter, no upgrade; the Solana lockbox holds 900,000,000 SYNC but its closed program cannot release it."
  claims: "a2368e1ae58226dc958ffea9a523ebfc76393e73f02d40d11f32fa11ea78f7ab"
related: ["synctoken-f1d50fc0-signed-shortcut-lost"]
---

## What happens

This contract is the LayerZero bridge of SYNC: it mints SYNC on a message from any of its nine peers. Every route, BNB Chain among them, counts once three of four optional verifiers sign with ECDSA keys; the cheapest three need four keys. A quantum attacker who recovers four keys mints SYNC at will.

## Evidence

- [Its code](https://etherscan.io/address/0xf1d50fc071eef0861084c4fba86cdf8424a965aa#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from any of its nine peers through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt), test keys in the verifiers' place mint 131,922,468 SYNC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals the settings ask for; the token checks its sender and mints at SyncToken.sol line 211.

Peers are set for 9 chains; the run uses BNB Chain. Every route needs four keys: 0 required, 3 of 4 optional, quorums 2, 2, 1, 1; the cheapest three are 0xa4fe5a5b, 0xa59ba433 and one quorum-2 verifier (routes). No route needs fewer. Who can change it: nobody. The token has no owner, no delegate at the endpoint, and no setter function: the constructor writes the peers, libraries and verifier config (constructor-config). The library and verifiers are the app's own setting, so a change of LayerZero's default does not reach it (app-config).

The EVM peers burn and mint, no escrow (peers-read). The Solana peer is an Adapter store locking 900,000,000 SYNC (solana-peer); its OFT program was closed, its ProgramData account is gone, and a call fails with UnsupportedProgramId (solana-sim). No return message can release the escrow, so the home-lockbox rule does not apply.

Rating: a forged mint creates new units, so the loss falls on holders by dilution and on buyers. Nothing in the token's administration can change the verifiers; the only fix is a new token holders move to: HIGH. The verifiers' own admins are outside its administration, which is no fix.

### Checks

- 8,773 bytes at block 26,740,000; proxy slots empty; no DELEGATECALL or upgrade selector
- owner() and admin(): no answer; verified on Sourcify as SyncToken
- value: $0; `value.usd` is what the contract holds; the run minted the supply again, and what the tokens would sell for was not measured.
- Refused in the run: one verifier short. Not run: the other routes on a fork, and a pause by the team (the token has no pause).
- Peers (peers-read), read on 2027-01-02: the eight EVM peers burn and mint, balance 0, no escrow. The Solana peer (peer-solana) is an Adapter store holding 900,000,000 SYNC; its program is closed and cannot release it (solana-peer, solana-data, solana-sim).
- Routes (routes): nine routes, every one 0 required and 3 of 4 optional with quorums 2, 2, 1, 1; four keys on every route. The run uses BNB Chain.
- Who can change the verifiers: delegate zero, no owner function, no setter selectors in the runtime code (switch-read).
- At stake: the token holds nothing; the Solana escrow holds 900,000,000 SYNC but cannot release; value.usd is $0, basis held.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token; the Solana peer is a question.
- 2027-01-02: confirmed by a second reader; nine routes read, and the Solana peer is an Adapter store whose program is closed, so the home-lockbox rule does not apply (#7573).
