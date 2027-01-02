---
id: hextrustusdv2-7a486f80-dvn-mint
format: 2
title: "Forged bridge messages mint Hex Trust's USDX without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c"
  name: "HexTrustUSDV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c#code
  proxy_of: "0xffa1f1ec3f6ee0d68bab21d79cef4292f56e7e26"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb"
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
- id: mint
  source: "0xffa1f1ec3f6ee0d68bab21d79cef4292f56e7e26"
  file: "contracts/HexTrustUSDV2.sol"
  line: 114
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c"
  fn: "token()(address)"
  is: "0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c"
  fn: "symbol()(string)"
  is: "USDX"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c"
  fn: "totalSupply()(uint256)"
  is: 150000000000
  says: "the supply here is 150,000 USDX"
  for: [evidence-3, notes]
- id: peer
  call: "0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c"
  fn: "peers(uint32)(bytes32)"
  args: [30295]
  is: "0x0000000000000000000000004a771cc1a39fdd8aa08b8ea51f7fd412e73b3d2b"
  says: "a sender is set for Flare, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c", 30295]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Flare counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007a486f809c952a6f8dec8cb0ff68173f2b8ed56c0000000000000000000000000000000000000000000000000000000000007657"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Flare counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c"]
  is: "0x47345bb878501cc204d6e7d13d74ce159f287c55"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007a486f809c952a6f8dec8cb0ff68173f2b8ed56c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000765700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x47345bb878501cc204d6e7d13d74ce159f287c55"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007a486f809c952a6f8dec8cb0ff68173f2b8ed56c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000765700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x47345bb878501cc204d6e7d13d74ce159f287c55"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0x47345bb878501cc204d6e7d13d74ce159f287c55"
  min: 70
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/run-5.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Flare route needs one required DVN (0x589dedbd, 2 of 3 ECDSA signers), unpaused, no cap; a plain-key delegate can switch verifiers; run-5 matches; $0 with empty whose is allowed."
  claims: "ab5aadec9a638867db1b4e55fafa658fa6db6aab4ab8b5f75b294e6723159459"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1 route re-read: one verifier with quorum 2, so 2 keys, as the front says; delegate 0x47345bb8 is a plain key (nonce 70, checked), switch works, stranger reverts; run-one-key mints."
  claims: "9f20164a93c43204df74d2f4d23facc3640fb841564d33831b97caeafc964402"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

USDX is a LayerZero token: it mints USDX when a message from Flare says so. The message counts once one verifier has signed it with ECDSA keys. With two keys, or just the plain key 0x47345bb8, which can first switch the verifiers, a quantum attacker doubles the supply, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Flare through once one verifier has signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/run-5.txt), test keys in the verifiers' place mint 150,000 USDX. Before, the supply was 150,000.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at HexTrustUSDV2.sol line 114. On the route run, Flare, that takes one required verifier, no optional one: 0x589dedbd. Together they need two keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x47345bb8, a plain account, sets the verifiers. It has sent 70 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 225 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xffa1f1ec3f6ee0d68bab21d79cef4292f56e7e26
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,738,500: 0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb
- the verified source of 0xffa1f1ec3f6ee0d68bab21d79cef4292f56e7e26 can upgrade: _authorizeUpgrade in HexTrustUSDV2 does not always revert
- Sourcify for 0x7a486f809c952a6f8dec8cb0ff68173f2b8ed56c: verified, name ERC1967Proxy
- Sourcify for 0xffa1f1ec3f6ee0d68bab21d79cef4292f56e7e26: verified, name HexTrustUSDV2
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 150,000 USDX; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0x47345bb8 can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
