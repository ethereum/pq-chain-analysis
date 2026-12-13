---
id: contract-461ffa24-sender-gas-limits
format: 2
title: Signed token payouts here need a higher sender gas limit under EIP-8151
status: candidate
severity: LOW
justification: A tight sender gas limit can run short; no gas amount is fixed in the code, so senders can fix it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x461ffa24b716f68c5a4fb583592f295db5f7ba36'
  code: bytecode
  code_url: https://etherscan.io/address/0x461ffa24b716f68c5a4fb583592f295db5f7ba36#code
  proxy_of: '0x6f93c4845e5f80b288c894e7936fd769e348d77c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of signed payout transactions under EIP-8151 before the fork; the code passes
  all gas to the recovery.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x111b3992e76045d3d83a21b837a12be1ebbce0d7'
  has: 60019060a0016020604051602081039080840390855afa
  says: the library calls precompile 1 (ECDSA recovery) with all remaining gas (GAS STATICCALL)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: link
  bytecode: '0x6f93c4845e5f80b288c894e7936fd769e348d77c'
  has: 73111b3992e76045d3d83a21b837a12be1ebbce0d7
  says: the implementation behind this proxy links library 0x111b3992
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx1
  tx: '0x55f825684a84b5e569a06b01a95be547b0a109d3b15ec9b4fe2fb50730c2b13a'
  to: '0x461ffa24b716f68c5a4fb583592f295db5f7ba36'
  ok: true
  says: a real signed payout transaction to this proxy succeeded
  for:
  - evidence-2
  - what
  - whose
- id: payout
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26377775
  to: 26377775
  topics:
  - '0x000000000000000000000000461ffa24b716f68c5a4fb583592f295db5f7ba36'
  - '0x0000000000000000000000004235ba2cb6f64e9b0ac4e1d027673bbd7b5bae42'
  count: 1
  says: in that block the proxy pays USDC to 0x4235ba2c, the signer of the payout
  for:
  - evidence-2
  - what
  - whose
- id: paused
  call: '0x461ffa24b716f68c5a4fb583592f295db5f7ba36'
  fn: paused()(bool)
  is: 'false'
  says: the proxy is not paused at the block
  for:
  - what
- id: acl
  storage: '0x461ffa24b716f68c5a4fb583592f295db5f7ba36'
  slot: '0x1'
  is: '0x000000000000000000000000efe4c36391774832c4c9ce167f95c808607a1685'
  says: storage slot 1 holds the access-control contract that pause() asks
  for:
  - what
- id: pausegate
  bytecode: '0x6f93c4845e5f80b288c894e7936fd769e348d77c'
  has: 6001546040517f0490a850
  says: pause() loads the access-control contract from slot 1 and asks it about the caller
  for:
  - what
- id: isowner
  call: '0xefe4c36391774832c4c9ce167f95c808607a1685'
  fn: isOwner(address)(bool)
  args:
  - '0x3cd123b3c71b5c845949c11ae04184c7f68218f0'
  is: 'true'
  says: the Safe is an owner of the access-control contract
  for:
  - what
- id: safe
  call: '0x3cd123b3c71b5c845949c11ae04184c7f68218f0'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe with threshold 3 (of 5 owners)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-461ffa24, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18, candidate (bytecode): the payout library recovers the signer with all remaining gas
    and reverts on failure, so only a sender''s tight limit can fail; the parent row''s tx 0x55f82568 reverts under
    EIP-8151 at 262,119 of 266,274 gas, no more-gas replay on record. Live: not paused, a signed payout at block
    26,377,775. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: library recovers with all remaining gas and reverts on failure; step 6: live, paused() false, a signed payout at block 26,377,775"
  claims: "f7d39e36a20d17b1393eb4faa572394d1456376e3ff38391dfa24231855bbea9"
related: []
---

## What happens

This proxy pays out tokens on signed requests; its linked library recovers the signer with ECDSA, passing all remaining gas. Under EIP-8151 a recovery costs up to 6,100 gas, not 3,000, so a tight sender limit can run short. It is not paused; a 3-of-5 Safe that owns its access control can pause it.

## Evidence

- [The library's code](https://etherscan.io/address/0x111b3992e76045d3d83a21b837a12be1ebbce0d7#code) calls the ECDSA precompile with all remaining gas; the [implementation](https://etherscan.io/address/0x6f93c4845e5f80b288c894e7936fd769e348d77c#code) links it.
- [A real payout](https://etherscan.io/tx/0x55f825684a84b5e569a06b01a95be547b0a109d3b15ec9b4fe2fb50730c2b13a) through this proxy pays USDC to the account that signed it.

## Reviewer notes

### Mechanism

The proxy delegates to implementation 0x6f93c484 (unverified). Its function 0x71e94158 calls linked library 0x111b3992 (the same code as library 0xc2aebd1a apart from its own address and metadata), whose recovery at 0x1863-0x1879 is OpenZeppelin's tryRecover: STATICCALL to address 1 with GAS, so no gas amount is fixed. In tx 0x55f82568 the proxy receives USDC from 0xc66aae24 and pays it to the signer 0x4235ba2c, an account without code. Guards on the path at the block: paused() is false. pause() (0x8456cb59, body at 0x1181) asks the access-control contract in storage slot 1 (0xefe4c363) whether the caller holds a role (0x0490a850) or isOwner; isOwner of Safe 0x3cd123b3 (threshold 3 of 5) is true, so the Safe can pause the path, and unpause reopens it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery passes GAS (library bytes 60019060a0016020604051602081039080840390855afa); the only constant gas in the implementation, 30,000 (PUSH2 0x7530), is an ERC-165 supportsInterface call, not the precompile.
- Ruled out: a signer with real code: the recovered signer of tx 0x55f82568, 0x4235ba2c, has no code at the block, so its EIP-8151 failure is not the code-at-signer rule.
- Ruled out: a closed path: paused() is false at the block, and two payouts in November 2026 (0x55f82568, 0xdf332c57) succeeded.

### Questions

- No replay of this proxy's transactions is in this row's dossier. The parent row's dossier records 0x55f82568 (gas limit 266,274): today's run used 251,414 and succeeded, the eip8151 run reverted at 262,119, about 1/64 short of the limit, which fits an inner call running out of gas. Can the reader add the eip8151_more_gas runs of 0x55f82568 and 0xdf332c57 (limit 234,260, used 219,900), so the card can show that more gas fixes it and how much more each used?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
