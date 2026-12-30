---
id: layerzerotoken-6985884c-dvn-mint
format: 2
title: "Forged bridge messages mint ZRO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  name: "LayerZeroToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6985884c4392d348587b19cb9eaaf157f13271cd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8"
value:
  usd: 831
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  fn: "token()(address)"
  is: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  fn: "symbol()(string)"
  is: "ZRO"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  fn: "totalSupply()(uint256)"
  is: 723541014240269000000000000
  says: "the supply here is 723,541,014 ZRO"
  for: [evidence-3, notes]
- id: peer
  call: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  fn: "peers(uint32)(bytes32)"
  args: [33002]
  is: "0x0000000000000000000000001ced7d571059a30db0fc9adc40346d2a1ce55b31"
  says: "a sender is set for chain id 33002, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6985884c4392d348587b19cb9eaaf157f13271cd", 33002]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from chain id 33002 counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006985884c4392d348587b19cb9eaaf157f13271cd00000000000000000000000000000000000000000000000000000000000080ea"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ec2e72e8265868beccee5c8696c981898eedf0000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from chain id 33002 counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-c9ec2e72
  call: "0xc9ec2e72e8265868beccee5c8696c981898eedf0"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-f9d2c091
  call: "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x6985884c4392d348587b19cb9eaaf157f13271cd"]
  is: "0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006985884c4392d348587b19cb9eaaf157f13271cd000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000080ea0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ec2e72e8265868beccee5c8696c981898eedf0000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006985884c4392d348587b19cb9eaaf157f13271cd000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000080ea0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ec2e72e8265868beccee5c8696c981898eedf0000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: signers-need
  call: "0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8"
  fn: "threshold()(uint256)"
  is: 4
  says: "that account is a multisig that needs four signatures"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: sent-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000018e296053cbdf986196903e889b7dca7a73882f6", "0x0000000000000000000000006985884c4392d348587b19cb9eaaf157f13271cd"]
  from: 24619165
  to: 24619165
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000028633bc0"
  says: "677.59 of its 831.62 USDT came from this account"
  for: [whose, notes]
- id: sent-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000050c12165544bbc48cdbeba293c538d183e135ff0", "0x0000000000000000000000006985884c4392d348587b19cb9eaaf157f13271cd"]
  from: 20573561
  to: 20573561
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000005f63d9a"
  says: "100.02 more came from this one"
  for: [whose, notes]
- id: sent-3
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000050c12165544bbc48cdbeba293c538d183e135ff0", "0x0000000000000000000000006985884c4392d348587b19cb9eaaf157f13271cd"]
  from: 20659636
  to: 20659636
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000002faf080"
  says: "and 50.00 more"
  for: [whose, notes]
- id: owner-not-sender
  call: "0x6985884c4392d348587b19cb9eaaf157f13271cd"
  fn: "owner()(address)"
  is: "0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8"
  says: "the token's owner is another account"
  for: [whose, notes]
- id: signers-list
  call: "0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8"
  fn: "getSigners()(address[])"
  is: ["0x0cb72c1f6a36c225a7e2b21712e8853a4a1acc47", "0x771dcacb96024d1e55fd21fe8a8187aa7ec9e77e", "0xd144dad189f060bf6fda615cca60479329dd9e35", "0x73e9c017ad37e2113e709d8070cc9e1b28180e1e", "0xe67db04d7eff4e9ec282ed929632d4ff058112d7", "0x22b08baf0e988cafa80fcafb65f03d6b99aaf1ce"]
  says: "the multisig's six signers"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint line, required verifiers and quorums, the delegate that switches them, the pinned fork run, and whose: transfers from non-owner accounts (deposit code for the vault), all re-read"
  claims: "d73661e550c41a7a30aa7b2d3fa8dceac555e05cb105d4f3a11895afc8a56476"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating, dvn-c9ec2e72-dvn-ecdsa-signers, dvn-f9d2c091-dvn-ecdsa-signers]
---

## What happens

ZRO is a LayerZero token: it mints ZRO when a message from chain id 33002 says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x6985884c4392d348587b19cb9eaaf157f13271cd#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from chain id 33002 through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 723,541,014 ZRO. Before, the supply was 723,541,014.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84. On the route run, chain id 33002, that takes four required verifiers, no optional one: 0x589dedbd, 0xa59ba433, 0xc9ec2e72, 0xf9d2c091. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xf2c6ebc0, a multisig that needs four of six signers, sets the verifiers. 

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 14,810 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xf2c6ebc0aad6e8024a2bd2623f97fea5d0ca8ef8
- Sourcify for 0x6985884c4392d348587b19cb9eaaf157f13271cd: verified, name LayerZeroToken
- value at block 26,738,500: 0.00 ETH + 1 priced token = $831
- `value.usd` is what the contract itself holds. The run minted 723,541,014 ZRO; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The stablecoins here were sent by accounts that are not the owner, to a token contract that keeps no deposits. So the money is read as theirs (`users`).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: whose money it holds shown from the transfers; the sentence on other routes dropped (#6579).
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands.
