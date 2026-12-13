---
id: contract-54805468-sender-gas-limits
format: 2
title: Multisig batch transfer fails under EIP-8151 at its sender's gas limit
status: confirmed
severity: LOW
justification: 'A sender''s gas limit fixes it: the same transfer succeeds with more gas.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x548054687ef6c56c6d82e8269e5fd93d8b88fcb2'
  code: bytecode
  code_url: https://etherscan.io/address/0x548054687ef6c56c6d82e8269e5fd93d8b88fcb2#code
  copies: 1
value:
  usd: 64484362
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Owners sending signed transfers: re-estimate gas limits under EIP-8151; this one used 25,000 more gas,
  13,288 above its limit.'
evidence_level: executed
checks:
- id: ecrecover
  bytecode: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  has: 6001878783815181106113e157634e487b7160e01b600052603260045260246000fd5b6020026020010151601b6113f59190613ab4565b87848151811061141557634e487b7160e01b600052603260045260246000fd5b602002602001015187858151811061143d57634e487b7160e01b600052603260045260246000fd5b60200260200101516040516000815260200160405260405161146294939291906131c9565b6020604051602081039080840390855afa158015611484573d
  says: for each signature the implementation calls address 1 (ecrecover) with v+27, r and s, forwarding all gas;
    this is its only STATICCALL
  for:
  - what
- id: isowner
  bytecode: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  has: 6001600160a01b031681526020019081526020016000205460001415611fd85760
  says: each recovered address is looked up in the owner mapping (slot 1) and the check fails if it is not an owner
  for:
  - what
- id: required
  call: '0x548054687ef6c56c6d82e8269e5fd93d8b88fcb2'
  fn: getRequired()(uint256)
  is: 9
  says: 9 owner signatures are required at the block
  for:
  - what
  - whose
- id: fnbatch
  selector: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  fn: batchTransfer(address,address[],uint256[],bytes32,uint8[],bytes32[],bytes32[],uint256)
  says: batchTransfer takes arrays of v, r, s signatures
  for:
  - what
- id: proxydelegate
  bytecode: '0x548054687ef6c56c6d82e8269e5fd93d8b88fcb2'
  has: 6000808284865af4
  says: the wallet delegatecalls the address the factory returns
  for:
  - what
- id: getimpl
  call: '0x657975f60cd55b81e0c029dd0572d5e678b3a9cf'
  fn: getWalletImpl()(address)
  is: '0x8ff1ae80507d4c714456b7535e736ef4cfdaea19'
  says: the factory returns implementation 0x8ff1ae80
  for:
  - what
- id: r-today
  replay: '0xa05f674853a330bc9fd24c7d43d2483344aaef536d900fa494f16ff3b63163c9'
  run: today
  ok: true
  says: the real transaction succeeds on the fork as it did on chain
  for:
  - action
  - what
- id: r-8151
  replay: '0xa05f674853a330bc9fd24c7d43d2483344aaef536d900fa494f16ff3b63163c9'
  run: eip8151
  ok: false
  says: under EIP-8151 with its own gas limit it reverts
  for:
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0xa05f674853a330bc9fd24c7d43d2483344aaef536d900fa494f16ff3b63163c9'
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0xa05f674853a330bc9fd24c7d43d2483344aaef536d900fa494f16ff3b63163c9'
  to: '0x548054687ef6c56c6d82e8269e5fd93d8b88fcb2'
  ok: true
  says: the batchTransfer was sent to this wallet and succeeded on chain
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Multisig batch transfer fails under EIP-8151 at its sender''s gas limit. This multisig pays out
    when 9 of its owners sign; it recovers each signature with ECDSA, forwarding all remaining gas. Under EIP-8151
    a real batch transfer sent with today''s gas limit fails; the same call with more gas succeeds. ''Owners sending
    signed transfers: re-estimate gas limits under EIP-8151; this one used 25,000 more gas, LOW PQ-18 (confirmed),
    re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: 9 owner signatures are required at the block, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "d2913a8eb1213827d1ee2adfa157f7d0415bd8553de7d94da44a75bced26696a"
related: []
---

## What happens

This multisig pays out when 9 of its owners sign; it recovers each signature with ECDSA, forwarding all remaining gas. Under EIP-8151 a real batch transfer sent with today's gas limit fails; the same call with more gas succeeds.

## Evidence

- A real [batch transfer](https://etherscan.io/tx/0xa05f674853a330bc9fd24c7d43d2483344aaef536d900fa494f16ff3b63163c9) to this wallet reverts under EIP-8151 at its gas limit and succeeds with 300,000 more gas.

## Reviewer notes

### Mechanism

The wallet delegatecalls the implementation its factory returns (0x8ff1ae80). batchTransfer (0x2cee8721) recovers each owner signature with the ecrecover precompile, forwarding all remaining gas, and counts it only for an owner (slot 1); 9 are required. Replay of 0xa05f6748: 210,855 gas today; reverts under EIP-8151 at the 222,567 limit; 235,855 with 300,000 more.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas.
- Ruled out: the owners' own migration: that is the wallet's separate owner-keys notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
