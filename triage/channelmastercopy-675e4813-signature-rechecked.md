---
id: channelmastercopy-675e4813-signature-rechecked
format: 2
title: Connext Vector channel funds lock if a participant's account takes real code
status: candidate
severity: HIGH
justification: Fixed clone with no update path; co-signed states and withdrawals stop verifying, and nothing else
  moves the funds.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0x675e4813e92b607c4d3ff0850dd187ae00d7be2b#code
  proxy_of: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  copies: 2
  family: 356434880283283fb67b67b84dd58f13
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Have alice and bob co-sign a withdrawal of the channel's balance before either account takes real code.
evidence_level: source
checks:
- id: clone
  code: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  is: contract
  says: the address holds the 45-byte clone code the tool reads as a clone of ChannelMastercopy
  for:
  - justification
  - what
- id: dispute-sig
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 395
  - 402
  has: '"CMCAdjudicator: INVALID_BOB_SIG"'
  says: a disputed channel state needs both alice's and bob's signatures
  for:
  - evidence-1
  - justification
  - what
- id: wd-sig
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 92
  - 99
  has: '"CMCWithdraw: INVALID_BOB_SIG"'
  says: a withdrawal needs both participants' signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/lib/LibChannelCrypto.sol
  lines:
  - 19
  - 28
  has: return ECDSA.recover(digest, signature);
  says: each signature is recovered with ECDSA and compared with the participant
  for:
  - action
  - justification
  - what
- id: alice
  call: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  fn: getAlice()(address)
  args: []
  is: '0xad24ab5f45e8f52dc867d3a4932eaf4cc9d0af6a'
  says: alice is set
  for:
  - what
  - whose
- id: bob
  call: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  fn: getBob()(address)
  args: []
  is: '0xeb127aeac6de4a6ee22b688b4dc1ac16f7daad35'
  says: bob is set
  for:
  - what
  - whose
- id: alice-eoa
  code: '0xad24ab5f45e8f52dc867d3a4932eaf4cc9d0af6a'
  is: empty
  says: alice's account has no code
  for:
  - action
  - whose
- id: bob-eoa
  code: '0xeb127aeac6de4a6ee22b688b4dc1ac16f7daad35'
  is: empty
  says: bob's account has no code
  for:
  - action
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  is: '5'
  says: 'ETH held at the block: 0.000000000000000005 ETH'
  for:
  - notes
- id: author
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCWithdraw.sol
  line: 15
  has: '@author Connext <support@connext.network>'
  says: the verified source of the channel code names Connext as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related:
- channelmastercopy-f83e14ab-signature-rechecked
---

## What happens

This Connext Vector channel pays out only on a state or withdrawal that both participants, alice and bob, signed with ECDSA. If either one's account takes real code, the other can no longer enforce the latest state it holds, and the channel's funds stay locked.

## Evidence

- [disputeChannel](https://etherscan.io/address/0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea#code) requires both alice's and bob's signatures on the channel state.
- [withdraw](https://etherscan.io/address/0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea#code) requires both signatures on the withdrawal data.

## Reviewer notes

### Mechanism

The same code family as 0xf83e14ab0ccb59d7715d3101f93c363302820fd8 (code hash 0x2941ef7a36630b989ff3c4d02f4cc187a4787f8847c01fba8563ad3c1fa6b9c7), whose reviewed card (channelmastercopy-f83e14ab-signature-rechecked) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (alice, bob, eth) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-19: Written by script from the reviewed card of the same code (channelmastercopy-f83e14ab-signature-rechecked), by tools/copies.py; no reader has read this address.
