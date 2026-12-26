---
id: contract-06034f05-7702-own-key-only
format: 2
title: Relay account stops accepting its own signatures if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06034f058ce90e715326dad2b7d8c10d876ac96e'
  code: bytecode
  code_url: https://etherscan.io/address/0x06034f058ce90e715326dad2b7d8c10d876ac96e#code
  copies: 9
  family: '0xabc819d277f82e2e5174c9fcdcbc1445ebe40daaeb90c8f059e01a7e89c4dc91'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep this account as an EIP-7702 delegation, or move its funds out, before giving it real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x06034f058ce90e715326dad2b7d8c10d876ac96e'
  is: delegation
  target: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  says: the account is an EIP-7702 delegation to the relay logic, not real code
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: name
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 52656c6179416461707437373032
  says: the logic carries the EIP-712 name RelayAdapt7702
  for:
  - what
- id: cmp1
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 3073ffffffffffffffffffffffffffffffffffffffff16610d9a
  says: the first signed function pushes the account's own address before recovering the signer at 0x0d9a
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 3073ffffffffffffffffffffffffffffffffffffffff1661173e
  says: the second signed function pushes the account's own address before recovering the signer
  for:
  - evidence-1
  - what
- id: cmp3
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 3073ffffffffffffffffffffffffffffffffffffffff16611a98
  says: the third signed function pushes the account's own address before recovering the signer
  for:
  - evidence-1
  - what
- id: ret1
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614610df057
  says: the recovered address must equal the account's own address, else the call reverts
  for:
  - evidence-1
- id: rec
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 5f6001888888886040515f815260200160405260405161252b9493929190614d03565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: invsig
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 52656c617941646170743a20496e76616c6964207369676e6174757265
  says: 'the logic carries the revert reason RelayAdapt: Invalid signature'
  for:
  - evidence-1
  - what
- id: fn1
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 637a0dc2a5
  says: the logic dispatches the signed entry point 0x7a0dc2a5
  for:
  - evidence-1
- id: fn2
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 63ce053299
  says: the logic dispatches the signed entry point 0xce053299
  for:
  - evidence-1
- id: fn3
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 63db43cb8f
  says: the logic dispatches the signed entry point 0xdb43cb8f
  for:
  - evidence-1
- id: no1271
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271l
  bytecode: '0x543acb4bb10512e57d689a101f0952b90bf1fa71'
  has: 20c13b0b
  absent: true
  says: the logic holds no legacy isValidSignature selector
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06034f058ce90e715326dad2b7d8c10d876ac96e'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: relaynonce
  call: '0x06034f058ce90e715326dad2b7d8c10d876ac96e'
  fn: nonce()(uint256)
  is: '0'
  says: the account's signed-batch counter is 0
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-06034f05, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: a relay nonce of 0 does not show that no signed batch ran, because only 0x7a0dc2a5
    increments it; 0xce053299 and 0xdb43cb8f do not. The bullet should say only that the delegation exists and the
    account holds no ETH, or that the counter of one signed function is 0. (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA delegated by EIP-7702 to unverified RelayAdapt7702 logic at 0x543acb4b whose three signed
    functions run a batch only when the signature recovers to the account itself; no ERC-1271 path, no stored key,
    and the recovery gets all remaining gas. Re-rated LOW to INFORMATIONAL (PQ-20, liveness: no ETH or priced token
    held): the delegation keeps working under EIP-8151; only an account that took this logic as real code would
    lose its signed batches. Bytecode evidence, so the card stays a candidate; the team (RAILGUN, by name and a
    constant) is not established. Author and refuter agree on the mechanism; reader''s correction on the refuter''s
    objection: the evidence no longer claims the account ran no signed batch, since only the first signed function
    moves the counter.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode compares the recovered address with ADDRESS in three entry points, touches only storage slot 0 and has no DELEGATECALL or 1271 selector, and the account is a 7702 delegation"
  claims: "a4f76aab6452eefd493cf395f6bb5335d8a4d3f6c4eac95322a2ae02c20c0ec1"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three signed entry points each recover and compare with ADDRESS; no 1271, no stored key; delegation and balance checks re-run ok; no duplicate."
  claims: "d003d2597cd203e2559d813fdb708c605260d06a81eb85832489d6635e90ef69"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three signed entry points each recover and compare with ADDRESS; no 1271, no stored key; delegation and balance checks re-run ok; no duplicate."
  claims: "7b12e4ef847570d93f647975582ea20261bfb4d9bc736e0f10aed24dd82bf1cb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 9, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "7ea3b7adfd22a5f06f90c92426996f8c62c1f132b7860844369c352e360cba18"
related: []
---

## What happens

This account delegates by EIP-7702 to relay logic that runs a batch of calls only when the account's own key signs it. If the account takes this logic as real code, its signatures stop counting and it cannot send transactions either.

## Evidence

- [The relay logic](https://etherscan.io/address/0x543acb4bb10512e57d689a101f0952b90bf1fa71#code) recovers a signer in three functions and reverts with "Invalid signature" unless it is the account itself.
- [The account](https://etherscan.io/address/0x06034f058ce90e715326dad2b7d8c10d876ac96e) holds a delegation to that logic and no ETH at the block.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0x543acb4b..., unverified code whose EIP-712 domain name is RelayAdapt7702. Three entry points (selectors 0x7a0dc2a5, 0xce053299, 0xdb43cb8f) hash the request, push ADDRESS (bytecode offsets 0xd37, 0x16db, 0x1a35), recover the signer through the OpenZeppelin-style recover at 0x1fef/0x22b3/0x24cc (a STATICCALL to precompile 1 with all remaining gas), compare the result with ADDRESS and otherwise revert with 'RelayAdapt: Invalid signature'. The only storage the code reads and writes is slot 0, a counter that only the first signed function increments (nonce() returns 0 at the block, which does not show the other two were never used); no stored key exists. A second set of functions is guarded by CALLER == ADDRESS ('External call to onlySelf function'), so only the account itself or its own signed batch reaches them. Judged from disassembled bytecode; no decompiled source was used.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 accounts delegate to this code.
- Ruled out: an ERC-1271 path for a signer with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature selector is in the logic's bytecode.
- Ruled out: a gas amount fixed in code: the recovery STATICCALL passes GAS (all remaining gas), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a stored or replaceable key: the only storage slot used is slot 0, the signed-batch counter; the code has no DELEGATECALL and no upgrade selector.
- Ruled out: a direct path that survives migration: the onlySelf functions need CALLER == ADDRESS, i.e. a transaction the account sends itself, which EIP-3607 stops once the account holds real code.
- Ruled out: copies: other accounts run the same delegation (the header counts 10 addresses with this code); each is its own account, judged on its own, and this card speaks only for this one.
- Ruled out: a team name as a card claim: the code and the chain name no team (the EIP-712 name is RelayAdapt7702; the constant is an address, a lead only), a GitHub code search for the logic's own name and address returns none of a claiming team's repositories, and the card names no project.
- Ruled out: further holdings: the card claims only the ETH and priced-token reads at the block; an unpriced or non-fungible holding would change the impact, not the finding's shape.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; both questions settled as scope notes (see Checks).
- 2026-12-24: copies 10 -> 9, every account on the delegate at block 26,438,999 (#3670).
