---
id: modeoft-084382d1-dvn-mint
format: 2
title: "Forged bridge messages mint MODE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"
  name: "ModeOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xca351cfea9258e654a43f660dbc476f1791d4393"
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
  source: "0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"
  file: "node_modules/@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"
  fn: "symbol()(string)"
  is: "MODE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"
  fn: "totalSupply()(uint256)"
  is: 5539659297627000000000000
  says: "the supply here is 5,539,659 MODE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"
  fn: "peers(uint32)(bytes32)"
  args: [30260]
  is: "0x0000000000000000000000006b7b1574bf0c612dd655144b8b39f50476bd4dea"
  says: "a sender is set for Mode, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90", 30260]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Mode counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e900000000000000000000000000000000000000000000000000000000000007634"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Mode counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"]
  is: "0xca351cfea9258e654a43f660dbc476f1791d4393"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076340000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca351cfea9258e654a43f660dbc476f1791d4393"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076340000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0xca351cfea9258e654a43f660dbc476f1791d4393"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xca351cfea9258e654a43f660dbc476f1791d4393"
  min: 17
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"
  fn: "owner()(address)"
  is: "0xca351cfea9258e654a43f660dbc476f1791d4393"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "only-oft"
  source: "0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90"
  file: "src/ModeOFT.sol"
  line: 7
  has: "contract ModeOFT is OFT {"
  says: "the token only extends OFT"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "the Mode lockbox locks 250,643,305 MODE but the quote home is refused today"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mode needs two verifier keys, or one forged key of the delegate 0xca351cfe, a plain key, which can switch the verifiers first; mint has no cap or pause and the quote home is shut."
  claims: "9886a76e29d4d28d9405ce8c8dac8cd88d28f1a4a611115a52a59dafb73e4f53"
related: []
---

## What happens

This LayerZero bridge mints MODE when a message from Mode says so. Two forged verifier keys on the route from Mode are enough, or one forged key of the delegate 0xca351cfe, a plain key, which can switch the verifiers first. On Mode the lockbox holds 250,643,305 MODE; the route home is shut today.

## Evidence

- [Its code](https://etherscan.io/address/0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0xca351cfea9258e654a43f660dbc476f1791d4393) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Mode through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 5,539,659 MODE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, Mode. Who can change it: 0xca351cfe, a plain account that has sent 17 transactions, sets the verifiers and is also the owner.

A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the two keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85); the token only extends OFT (line 7) and adds no cap, pause or rate limit.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,492 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xca351cfea9258e654a43f660dbc476f1791d4393
- Sourcify for 0x084382d1cc4f4dfd1769b1cc1ac2a9b1f8365e90: verified, name ModeOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Mode is the only chain with a sender; its one verifier needs two keys.
- Fewest keys: two, through Mode (verifiers, quorum-589dedbd); the delegate 0xca351cfe needs one key, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint (only-oft).
- Where forged MODE can go: the lockbox on Mode locks 250,643,305 MODE and pays them to whoever sends MODE home, but the quote to send them home is refused today (Executor_EidNotSupported 30260); LayerZero's executor can serve Mode again (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the mint guards and where forged MODE can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
