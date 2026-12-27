---
id: contract-5683472d-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this contract's claim
status: confirmed
severity: CRITICAL
justification: A blocked claim refunds the depositor after the deadline; when the operator deposits, the user who
  claims loses.
category: voided-by-migration
pattern: PQ-35
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  code: bytecode
  code_url: https://etherscan.io/address/0x5683472d9f71e6dc9a6277d034d112e93dfcded5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 48
impact: funds-loss
action: Stop new swaps here before EIP-8151 activates, and check claim secrets without ecrecover in a new contract.
evidence_level: bytecode
checks:
- id: claim-tx
  tx: '0x08a513f1662be016de8c79c6d010931486b8763143e75c339b4cdea89a6d158b'
  to: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  ok: true
  says: a real claim through 0x5d868bc8 succeeded
  for:
  - evidence-1
  - what
- id: secret-key
  call: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  data: '0x088aaad7a92cdc70339b088c90b93aaaffef124d980f42a635c4d5eef73a112d3b18049f'
  is: '0x000000000000000000000000e04f6a841cb3343e152b26c4f92a4f082c7894ce'
  says: the contract's helper maps that claim's last word to 0xe04f6a84, the committed address the claim names,
    so the word is its private key
  for:
  - evidence-1
  - what
- id: claim-paid
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005683472d9f71e6dc9a6277d034d112e93dfcded5'
  - '0x000000000000000000000000693baed428584fe58054ece21d6cf8cbf2be2bbc'
  from: 26410475
  to: 26410475
  count: 1
  says: that claim paid the USDT to 0x693baed4, which deployed the contract and sends its claims
  for:
  - whose
- id: generator
  bytecode: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  has: 7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798
  says: the code pushes the secp256k1 generator's x, used to compute the secret times G with ecrecover
  for:
  - evidence-3
  - what
- id: replay-today
  replay: '0x08a513f1662be016de8c79c6d010931486b8763143e75c339b4cdea89a6d158b'
  run: eip8151
  ok: true
  says: the claim still passes under EIP-8151 when nobody gives the address code
  for:
  - what
- id: replay-code
  replay: '0x08a513f1662be016de8c79c6d010931486b8763143e75c339b4cdea89a6d158b'
  run: eip8151_signer_code
  ok: false
  says: the claim reverts when the committed address holds real code
  for:
  - evidence-1
  - justification
  - what
- id: user-claim
  tx: '0x092637e77db233b35571fe525065523af4fd5f22e47a75b6585eabe1002199bd'
  to: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  ok: true
  says: a claim of 2026-11-24 on a swap whose depositor is 0x693baed4 and whose recipient is 0x857077c2 succeeded
  for:
  - evidence-2
  - justification
  - whose
- id: user-paid
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005683472d9f71e6dc9a6277d034d112e93dfcded5'
  - '0x000000000000000000000000857077c29424a03507803d2a5ae26f07c1d8ecfe'
  from: 26486971
  to: 26486971
  count: 1
  says: that claim paid the USDT to the user 0x857077c2
  for:
  - evidence-2
  - justification
  - whose
- id: refund-later
  tx: '0x60a2537fddcbf179fa11813a6f3123910441b9bd6fbc0ac4825f192d95485d99'
  to: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  ok: true
  says: a refund (0x4fee6009) of 2026-11-20 of a swap whose depositor is 0x693baed4 and whose recipient is 0x857077c2
    succeeded
  for:
  - evidence-2
  - justification
  - what
- id: refund-paid
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005683472d9f71e6dc9a6277d034d112e93dfcded5'
  - '0x000000000000000000000000693baed428584fe58054ece21d6cf8cbf2be2bbc'
  from: 26453560
  to: 26453560
  count: 1
  says: that refund paid the USDT back to the depositor 0x693baed4
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: no-proxy
  storage: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x5683472d9f71e6dc9a6277d034d112e93dfcded5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-15, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'moved: An unverified two-way USDT swap run by 0x693baed4, which deployed it and sends every claim: claim
    0x5d868bc8 checks a revealed secret through ecrecover(0, 27, gx, secret*gx) (its helper 0x088aaad7) against
    a committed address. The first author read the secret as a signature and proposed a question; sent back with
    that call. The second author found PQ-35 with the rating open; the refuter was unsure whether the other functions
    pay the claimant some other way. Resolved by the reader with simulations and real use: 0x4fee6009 returns the
    deposit to the depositor after the deadline (any caller), 0x2d7337fa is the recipient''s cancel back to the
    depositor, 0x11eacae9 and 0xe2873209 were never used and revert for a pending swap, and a claim from any sender
    pays the named recipient. Moved from PQ-19 to PQ-35, rated CRITICAL: the code cannot change, and since 2026-11-20
    the operator also deposits for users who are paid by claims it sends, so it learns their secret first and can
    block the claim, then take its deposit back. Fix: stop new swaps and check secrets without ecrecover in a new
    contract. Reader''s corrections: issue slug revealed-secret-blocked (was revealed-secret-voided), severity,
    impact, whose mixed and action filled, evidence moved to the replayed claim with its own secret check, user-claim
    and refund checks added.'
- who: "reader-15"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: secret-key call maps the claim's secret to its committed address, generator x is in code, claim/refund txs and USDT transfers check out; replay-code (not re-run here) states the revert"
  claims: "1b3e0d4748210ab574202cfae82c6fb5977833fdda676c6295e5cd3a23f1719c"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "b7eb23a1efaa74932f9ddd656000dad43c5963b35abcf2fa67e54304451d6d35"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the claim checks the revealed secret's address by ecrecover, replays pass without code and revert with it, and refund and user-claim txs confirm the operator-deposit loss path."
  claims: "1191fb17bccd2dff1dabe64584741d3dd1abc44871db430744285634a2466cec"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by the brief's node results and calldata I decoded: both cited swaps name depositor 0x693baed4 and recipient 0x857077c2, and the replays show the claim pass with no code and revert with code."
  claims: "d0ce3b44ea1c0cd24dc596c56ba9c4a1b1dca5522d814eb66ecde07cb2874c45"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the brief's node results: secret-key maps the reveal to its committed address, replay-code reverts only with code there, refunds return deposits to the operator-depositor."
  claims: "08b0799303fbb45586429e19176f9d55855ce4c3c5905e794cbcd17a7c0aa47e"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: the runnable checks pass; the claim checks the revealed secret by ecrecover, so code at that address blocks the claim."
  claims: "08b0799303fbb45586429e19176f9d55855ce4c3c5905e794cbcd17a7c0aa47e"
related: []
---

## What happens

Swaps pay the claimer when it reveals a secret key, checked with ecrecover. Whoever sees that secret first can give its address code: the claim fails, and after the deadline the deposit returns to the depositor. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [A real claim](https://etherscan.io/tx/0x08a513f1662be016de8c79c6d010931486b8763143e75c339b4cdea89a6d158b) reveals the key of its committed address; replayed with real code there, it reverts.
- [A claim](https://etherscan.io/tx/0x092637e77db233b35571fe525065523af4fd5f22e47a75b6585eabe1002199bd) paid a user from a deposit of the operator, whose unclaimed deposits come back to it.
- [The code](https://etherscan.io/address/0x5683472d9f71e6dc9a6277d034d112e93dfcded5#code) holds the secp256k1 generator's x, which this use of ecrecover needs.

## Reviewer notes

### Mechanism

Unverified code. The claim (0x5d868bc8) takes a swap of ten words (token, amount, depositor, recipient, committed address, deadline among them, a salt last) and a 32-byte secret; the helper 0x088aaad7 shows the check: ecrecover with hash 0, v 27, r the generator's x and s the secret times x, compared with the committed address. The secret is that address's private key; under EIP-7851 whoever learns it before the claim lands gives the address real code and the claim reverts from then on. Calls simulated by the reader on the state before the claim of block 26,410,475, with a time override: the claim passes from any sender before the deadline and reverts 0xecdd1c29 (TooLate) after it, 0x7ca55c77 with another secret; 0x4fee6009 reverts 0x085de625 (TooEarly) before the deadline and passes for any caller after it; 0x2d7337fa passes only for the recipient, at any time (0x586d3357, NotRecipient, otherwise). Real use (Blockscout, 97 transactions to 2026-12-07): depositors lock with 0x65fddaa1; the account 0x693baed4, which deployed the contract, sends every claim; most swaps pay it, and from 2026-11-20 it also deposits for users (0x857077c2, 0x17a1c3d7) who are paid by claims it sends; 0x4fee6009 and 0x2d7337fa pay the depositor back. So when the operator deposits, it learns the user's secret before the claim lands and can block it, then take its deposit back.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature by a separate key: the last word is itself the private key of the committed address (the helper call returns that address).
- Ruled out: An ERC-1271 fallback for a committed address with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: A payout to the recipient without the secret: 0x4fee6009 and 0x2d7337fa return the deposit to the depositor (their real uses moved the tokens to the depositor), and 0x11eacae9 and 0xe2873209, never used, revert for a pending swap.
- Ruled out: A front-runner taking the payout today: a claim from any sender pays the recipient named in the swap.
- Ruled out: An update path: no EIP-1967 implementation slot and no upgrade function.

- Not established: what the claimer delivers in return (off this contract); the deposits in both directions suggest a swap with another chain.
- Not established: who runs this contract (project): the code is unverified and no clean check names a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
