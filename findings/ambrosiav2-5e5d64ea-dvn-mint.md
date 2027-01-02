---
id: ambrosiav2-5e5d64ea-dvn-mint
format: 2
title: "Forged bridge messages mint AMBR without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5e5d64ea20e932d9031db75e9329663a68f76185"
  name: "AmbrosiaV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e5d64ea20e932d9031db75e9329663a68f76185#code
  proxy_of: "0xafbdd7381877413a3f66574fd791b3c9b68624b8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5f2b5ccf0ef23ab665e3520ab2bb6f3d937a1c22"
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
  source: "0xafbdd7381877413a3f66574fd791b3c9b68624b8"
  file: "lib/oapp-upgradeable/oft/OFTUpgradeable.sol"
  line: 119
  has: "_mint(_to, _amountToCreditLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x5e5d64ea20e932d9031db75e9329663a68f76185"
  fn: "symbol()(string)"
  is: "AMBR"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x5e5d64ea20e932d9031db75e9329663a68f76185"
  fn: "totalSupply()(uint256)"
  is: 8359988000000000000000000
  says: "the supply here is 8,359,988 AMBR"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x5e5d64ea20e932d9031db75e9329663a68f76185"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000005e5d64ea20e932d9031db75e9329663a68f76185"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5e5d64ea20e932d9031db75e9329663a68f76185", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005e5d64ea20e932d9031db75e9329663a68f76185000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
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
  args: ["0x5e5d64ea20e932d9031db75e9329663a68f76185"]
  is: "0x93399683ece60a442956e75e6c2a68dd95d3b34c"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005e5d64ea20e932d9031db75e9329663a68f76185000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x93399683ece60a442956e75e6c2a68dd95d3b34c"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005e5d64ea20e932d9031db75e9329663a68f76185000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x93399683ece60a442956e75e6c2a68dd95d3b34c"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x93399683ece60a442956e75e6c2a68dd95d3b34c"
  min: 62
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x5e5d64ea20e932d9031db75e9329663a68f76185"
  fn: "owner()(address)"
  is: "0x5f2b5ccf0ef23ab665e3520ab2bb6f3d937a1c22"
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
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork: that key names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/Min7496.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "upgrade"
  call: "0x5e5d64ea20e932d9031db75e9329663a68f76185"
  data: "0x3659cfe6000000000000000000000000afbdd7381877413a3f66574fd791b3c9b68624b8"
  from: "0x5f2b5ccf0ef23ab665e3520ab2bb6f3d937a1c22"
  is: "0x"
  says: "the owner, a Safe that needs 2 of 3, can replace the code"
  for: [notes]
- id: "upgrade-other"
  call: "0x5e5d64ea20e932d9031db75e9329663a68f76185"
  data: "0x3659cfe6000000000000000000000000afbdd7381877413a3f66574fd791b3c9b68624b8"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Both routes need four verifiers, six keys; the plain-key delegate switches them, run on a fork. The open question is closed: only the owner Safe (2 of 3) can upgrade, upgradeTo passes from it and is refused to others."
  claims: "fa30e049a9310c502264fe15cf0fd71381ba7fd4a2b233f68ab034f8e5209922"
related: []
---

## What happens

This LayerZero bridge mints AMBR when a message from another chain says so. Six forged verifier keys are enough, or one forged key of the account that can switch the verifiers first. Either way a quantum attacker mints AMBR at will.

## Evidence

- [Its code](https://etherscan.io/address/0xafbdd7381877413a3f66574fd791b3c9b68624b8#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x93399683ece60a442956e75e6c2a68dd95d3b34c) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), that key names another verifier, which mints 10,000 AMBR. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 119.

Routes and the fewest keys each needs: Arbitrum and Base: four verifiers, six keys. Who can change it: 0x93399683, a plain account that has sent 62 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 177 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xafbdd7381877413a3f66574fd791b3c9b68624b8
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0x5f2b5ccf0ef23ab665e3520ab2bb6f3d937a1c22
- Sourcify for 0x5e5d64ea20e932d9031db75e9329663a68f76185: verified, name UUPSProxy
- Sourcify for 0xafbdd7381877413a3f66574fd791b3c9b68624b8: verified, name AmbrosiaV2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Arbitrum (run) and the switch (run-switch). Not run: the other routes, and a pause by the team.
- Where forged AMBR can go: no contract on the other chains was found to lock any, so a forger gets new tokens only.
- A third way in: the owner 0x5f2b5ccf, a Safe that needs 2 of 3, can replace the code (upgrade). AmbrosiaV2.sol lets only the owner do it.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
