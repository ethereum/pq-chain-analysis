---
id: contract-7c868906-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this contract's claim
status: candidate
severity: MEDIUM
justification: A blocked claim lets the depositor refund after the deadline; the claimer, so far the contract's own operator, loses.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Stop new swaps here before EIP-8151 activates, and check claim secrets without ecrecover in a new contract.
evidence_level: bytecode
checks:
- id: generator
  bytecode: "0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code holds the secp256k1 generator's x, the constant of the multiply-by-G use of ecrecover
  for: [what, evidence-1]
- id: real-claim
  tx: "0xfa8d83c47572e2ea345c6f304023d6f72d8287365ef70528f602cca9bee426c2"
  to: "0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  ok: true
  says: a real claim of 2026-12-07 revealed its secret and was paid
  for: [evidence-1]
- id: secret-is-key
  call: "0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  data: "0x088aaad7f8e003d27f381b34329c5965ccb9f7185c59caf068731eb8766e2354715eecdd"
  is: "0x0000000000000000000000006b49b3caf8f5f4b19509c0b9a42ed81adf291261"
  says: the contract's own helper gives the secret's address as 0x6b49b3ca, the claim commitment of that swap
  for: [what, evidence-1]
- id: key-address-empty
  code: "0x6b49b3caf8f5f4b19509c0b9a42ed81adf291261"
  is: empty
  says: that address holds no code, so whoever has the secret can still give it a delegation
  for: [notes]
- id: claim-paid
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x0000000000000000000000007c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  - "0x000000000000000000000000693baed428584fe58054ece21d6cf8cbf2be2bbc"
  from: 26579327
  to: 26579327
  count: 1
  says: that claim paid the USDT to 0x693baed4, the account that sent it and that deployed the contract
  for: [whose, justification, evidence-2]
- id: replay-today
  replay: "0xfa8d83c47572e2ea345c6f304023d6f72d8287365ef70528f602cca9bee426c2"
  run: today
  ok: true
  says: the real claim succeeds when replayed as it was
  for: [notes]
- id: replay-eip8151
  replay: "0xfa8d83c47572e2ea345c6f304023d6f72d8287365ef70528f602cca9bee426c2"
  run: eip8151
  ok: true
  says: under EIP-8151 with no code at the secret's address the claim still succeeds
  for: [notes]
- id: replay-signer-code
  replay: "0xfa8d83c47572e2ea345c6f304023d6f72d8287365ef70528f602cca9bee426c2"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with code at the address of the revealed secret the claim reverts
  for: [notes]
- id: replay-signer-delegated
  replay: "0xfa8d83c47572e2ea345c6f304023d6f72d8287365ef70528f602cca9bee426c2"
  run: eip8151_signer_delegated
  ok: true
  says: with a 7702 delegation there instead, the claim succeeds
  for: [notes]
- id: no-proxy
  storage: "0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable]
- id: no-owner
  call: "0x7c868906b4cf8e1eab29c9bcba24b80e57f9835c"
  fn: owner()(address)
  reverts: true
  says: the contract answers no owner
  for: [upgradeable, action]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: the bytecode holds the generator, the real claim's secret resolved to its commitment's address and paid the deploying operator, and no owner, proxy or upgrade exists"
  claims: "0fbc734b42971a8706c79a05b398c482ddfe8c2935c2481dda385027d8fca630"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims rest on running checks (ecrecover use, the real claim, the key's empty address, no upgrade path); sentences only an unrecorded replay proves are now Questions, so a candidate."
  claims: "00f7af938a86a507d2dac5b25c13090c5716cf329822c666c9af583c32a6461c"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "7b08614a58f787a7ad846a0a7970cd377a7e4707457a84bd6372f3cd88cf0636"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims all re-ran ok at the block, and the trace shows the real claim recovering the secret's address by ecrecover and paying the deploying operator; the PQ-19 card is a different issue."
  claims: "b3e19798fcb60d81fe36e314bb20ac91bf515b54cb500d87ee2b8e5020bd6456"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles: the trace and re-run checks show the claim checking its revealed secret with ecrecover and paying the deploying operator; my reads add zero ETH/USDT at the block."
  claims: "e7b5e8240cb54afc8be250adbbe4e6ca62274b6163105b9d8c394e47de8db7e5"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims all re-ran ok at the block: the real claim's ecrecover check maps the revealed secret to its commitment address and paid the deploying operator; replay-backed sentences stay Questions."
  claims: "00f7af938a86a507d2dac5b25c13090c5716cf329822c666c9af583c32a6461c"
related: []
---

## What happens

Swaps here pay the claimer when it reveals a secret key, checked with ecrecover. Whoever sees that secret first can give its address code, and the claim then fails. No amendment helps: whoever gave the address code gains from the failure, and the answer is empty from code, not gas.

## Evidence

- [A real claim](https://etherscan.io/tx/0xfa8d83c47572e2ea345c6f304023d6f72d8287365ef70528f602cca9bee426c2) checks its
  revealed secret with `ecrecover(0, 27, gx, …)`.
- That claim paid [the account](https://etherscan.io/address/0x693baed428584fe58054ece21d6cf8cbf2be2bbc) that deployed
  the contract, sends its locks and claims, and so loses when a claim is blocked.

## Reviewer notes

### Mechanism

The code is unverified; its calls show a swap of one deposit each. A swap is ten words (token, amount, depositor,
claimer, claim commitment, deadline, salt and three zero words). A lock (`0xb827a5b4`) moves a
depositor's tokens from a per-swap CREATE2 deposit address into the contract against an ECDSA authorization. The claim
(`0x5d868bc8`) takes the swap and a 32-byte secret, calls `0x01` with `(0, 27, gx, secret·gx)`, compares the answer with the commitment and pays the claimer. The revealed secret is the private key
of the commitment's address.

### Checks

- Calls simulated on the node (`eth_call`, state before the claim of 2026-12-07, block 26,579,326, with a time
  override): the claim with its secret succeeds before the deadline and reverts `TooLate()` after it; with another
  secret it reverts `0x7ca55c77`. `0x4fee6009` (the refund) reverts `TooEarly()` before the deadline and succeeds for
  any caller after it; `0x2d7337fa`, which the claimer alone may call, sends the deposit back at any time (real use:
  2026-11-19). So once a claim is blocked, the deposit goes back to the depositor after the deadline.
- Not upgradeable: no proxy slot, upgrade selector or owner; storage holds EIP-712 strings and swap states.
- Who claims: 8 of 9 claims paid 0x693baed4, which deployed the contract and sent them; one paid 0x8ef97109,
  funded by that swap's depositor. On the deployer's earlier contract 0x5683472d (a `review/` row), it also deposits
  for users since 2026-11-20, paid by claims it sends.
- Activity: 22 transactions, 2026-11-16 to 2026-12-07; swaps of 5 to 95 USDT; nothing held at the block.

### Questions

- Rests on replays of tx 0xfa8d83c47572e2ea345c6f304023d6f72d8287365ef70528f602cca9bee426c2, which the published record lacks: whoever sees the secret first can give its address code (EIP-8151 with EIP-7851), so the claim fails for good; this claim and that of 2026-11-26, replayed, succeed today and under EIP-8151, revert with code or `0xef0101` at the secret's address, succeed with `0xef0100`.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282); found among the callers of `ecrecover` with hash 0 in the study's
- 2026-12-18: rewritten for the amended EIP-8151.
  traces of blocks 26,339,000 to 26,438,999.
- 2026-12-09: claimers and swap sizes corrected from all its transactions.
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)). The
  claimer question is answered by the card's own use check: 8 of 9 claims paid the operator that deployed the
  contract and sends its swaps, the ninth an account that swap's depositor funded, so no independent claimer had
  claimed at the block, and the MEDIUM rating stands. The mempool question settled: it decides how easily a secret
  is seen early, not whether the check can be blocked.
- 2026-12-13: claims resting on unrecorded replays moved to Questions (#2320)
