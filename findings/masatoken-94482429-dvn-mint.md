---
id: masatoken-94482429-dvn-mint
format: 2
title: "Forged bridge messages mint MASA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x944824290cc12f31ae18ef51216a223ba4063092"
  name: "MasaToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x944824290cc12f31ae18ef51216a223ba4063092#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0f97d276203408a410d430b5dada7870ae1e45c9"
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x944824290cc12f31ae18ef51216a223ba4063092"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 96
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x944824290cc12f31ae18ef51216a223ba4063092"
  fn: "symbol()(string)"
  is: "MASA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x944824290cc12f31ae18ef51216a223ba4063092"
  fn: "totalSupply()(uint256)"
  is: 1449487420120553000000000000
  says: "the supply here is 1,449,487,420 MASA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x944824290cc12f31ae18ef51216a223ba4063092"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000944824290cc12f31ae18ef51216a223ba4063092"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x944824290cc12f31ae18ef51216a223ba4063092", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000944824290cc12f31ae18ef51216a223ba40630920000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x944824290cc12f31ae18ef51216a223ba4063092"]
  is: "0x0f97d276203408a410d430b5dada7870ae1e45c9"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000944824290cc12f31ae18ef51216a223ba4063092000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0f97d276203408a410d430b5dada7870ae1e45c9"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000944824290cc12f31ae18ef51216a223ba4063092000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x0f97d276203408a410d430b5dada7870ae1e45c9"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x0f97d276203408a410d430b5dada7870ae1e45c9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x944824290cc12f31ae18ef51216a223ba4063092"
  fn: "owner()(address)"
  is: "0x0f97d276203408a410d430b5dada7870ae1e45c9"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/MintersBelow22.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0x0f97d276203408a410d430b5dada7870ae1e45c9"
  fn: "getOwners()(address[])"
  is: ["0x0e56328c0ab5cb79af9df2f76c0479ba46155075", "0x7d010adb0b380a85574c2a7fdfef9eb1ff6798b9", "0x6fb8988700b2afeed0395676487cb5c37697463c"]
  says: "the three owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0x0e56328c0ab5cb79af9df2f76c0479ba46155075"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x7d010adb0b380a85574c2a7fdfef9eb1ff6798b9"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0x6fb8988700b2afeed0395676487cb5c37697463c"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork: a call from that Safe names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/Min7496.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "stray-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x944824290cc12f31ae18ef51216a223ba4063092"]
  is: 5000000
  says: "the $5 is 5 USDC"
  for: [whose, notes]
- id: "stray"
  tx: "0xfc862ec0c16cc459c03172a1c17f6f76ed16274de69b8a46931c0667b3262043"
  to: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  ok: true
  says: "the transaction that sent 5 USDC to the token contract"
  for: [whose, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both routes need two verifiers, four keys; the Safe (2 of 3 plain keys) switches them, run on a fork with the call sent as the Safe. The $5 is 5 USDC, read at the block; no function of the source sends it out."
  claims: "413dc9fa6f16d2623a41abd4d4fca265d1a192aa888133de8e278c55cd0c0216"
related: []
---

## What happens

This LayerZero bridge mints MASA when a message from another chain says so. Four forged verifier keys are enough, or two of the Safe that can switch the verifiers first. Either way a quantum attacker mints MASA at will.

## Evidence

- [Its code](https://etherscan.io/address/0x944824290cc12f31ae18ef51216a223ba4063092#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0x0f97d276203408a410d430b5dada7870ae1e45c9) that needs two owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), a call from that Safe names another verifier, which mints 10,000 MASA. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 96.

Routes and the fewest keys each needs: BNB Chain and Base: two verifiers, four keys. Who can change it: 0x0f97d276, a Safe that needs 2 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,381 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x0f97d276203408a410d430b5dada7870ae1e45c9
- Sourcify for 0x944824290cc12f31ae18ef51216a223ba4063092: verified, name MasaToken
- value at block 26,740,000: 0.00 ETH + 1 priced token = $5
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: BNB Chain (run) and the switch (run-switch: the call is sent as the Safe, its signatures are not forged there). Not run: the other routes, and a pause by the team.
- Where forged MASA can go: no contract on the other chains was found to lock any, so a forger gets new tokens only.
- Whose money: the $5 is 5 USDC that someone sent to the token contract (stray). No function of the contract sends it out, and no account of the team put it in, so it counts as a user's.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
