---
id: contract-011d21fb-7702-own-key-only
format: 2
title: Sponsored token transfers stop if this account takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  code: bytecode
  code_url: https://etherscan.io/address/0x011d21fb4789a647ab5e4c5934a202cd43a139f1#code
  copies: 22
  family: '0x821f4bfb41e50e89e85d5fadeb285ed9ce65f9ade8f2a014561b6238f54925dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  is: delegation
  target: '0xacde27dd07995e864f776f8fa9d3a203ff9d6384'
  says: the address is an EIP-7702 account delegated to the sponsored-transfer logic
  for:
  - action
  - justification
  - what
- id: own
  bytecode: '0xacde27dd07995e864f776f8fa9d3a203ff9d6384'
  has: 5afa15610533575f516001600160a01b0316801561052157300361052157
  says: the precompile's answer must be non-zero and equal to the account's own address, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0xacde27dd07995e864f776f8fa9d3a203ff9d6384'
  has: 837df54cdcb99df1518c5bf6f632e0d97c4c7aa66001600160a01b031633036105bb57
  says: the signed transfer runs only when the fixed operator 0x837df54c calls it
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x2b3a147ea8aece3017603c893636df1cd2d2d20a1ad2305e458206c43e813870'
  to: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  ok: true
  says: the operator's call of 2026-09-15 that delegated this account and ran its signed transfer succeeded
  for:
  - evidence-2
  - what
- id: tx-ok
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000011d21fb4789a647ab5e4c5934a202cd43a139f1'
  from: 25984424
  to: 25984424
  count: 2
  says: in that block the account sent two USDT transfers, the amount and the fee
  for:
  - evidence-2
- id: usdt-before
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  at: 25984423
  is: '2000000000'
  says: just before that call the account held 2,000 USDT
  for:
  - evidence-2
- id: nonce-before
  nonce: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  at: 25984423
  is: 0
  says: just before that call the account nonce was 0
  for:
  - evidence-2
- id: out
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  at: 25984424
  is: '0'
  says: right after that call the account held no USDT
  for:
  - evidence-2
- id: nonce
  nonce: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  is: 1
  says: 'at the block the account nonce is 1: the authorization only, no transaction sent'
  for:
  - evidence-3
- id: ctr
  storage: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  slot: '0x28868df9287475c0b05517ac7addcd8b24162b66ca445e8541d4f109ec8e2b00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'at the block the signed-transfer counter is 1: no signed transfer since'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  is: '0'
  says: the account holds no USDT at the block
  for:
  - evidence-3
  - what
- id: self-deleg
  code: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  is: delegation
  target: '0xacde27dd07995e864f776f8fa9d3a203ff9d6384'
  at: 26538999
  says: this address still delegates to the sponsored-transfer logic at 26,538,999
  for:
  - what
- id: self-nonce-later
  nonce: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  is: 1
  at: 26538999
  says: the account nonce is still 1 at 26,538,999
  for:
  - evidence-3
- id: self-ctr-later
  storage: '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  slot: '0x28868df9287475c0b05517ac7addcd8b24162b66ca445e8541d4f109ec8e2b00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 26538999
  says: 'the signed-transfer counter is still 1 at 26,538,999: no signed transfer since 2026-09-15'
  for:
  - evidence-3
- id: self-usdt-later
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x011d21fb4789a647ab5e4c5934a202cd43a139f1'
  is: '0'
  at: 26538999
  says: the account holds no USDT at 26,538,999
  for:
  - evidence-3
- id: op-nonce
  nonce: '0x837df54cdcb99df1518c5bf6f632e0d97c4c7aa6'
  is: 2346
  says: 'the fixed operator has sent 2,346 transactions by the block (277 by block 25,984,424): it is live'
  for:
  - what
- id: op-nonce-later
  nonce: '0x837df54cdcb99df1518c5bf6f632e0d97c4c7aa6'
  is: 2604
  at: 26538999
  says: the operator is still sending at 26,538,999
  for:
  - what
- id: ecrec-call
  bytecode: '0xacde27dd07995e864f776f8fa9d3a203ff9d6384'
  has: 60015afa
  says: the recovery is a STATICCALL to precompile 0x01
  for:
  - evidence-1
  - what
- id: domain
  bytecode: '0xacde27dd07995e864f776f8fa9d3a203ff9d6384'
  has: 4269746e6f6253706f6e736f7265645472616e73666572
  says: the logic's EIP-712 domain name is BitnobSponsoredTransfer
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-011d21fb-1b, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account on Bitnob sponsored-transfer code: the operator-only signed transfer needs a
    signature recovering to the account itself (no ERC-1271, no stored key); had a call in the window (2026-09-15,
    emptied its USDT), holds nothing now, delegation and live operator remain, so in use. LOW -> INFORMATIONAL PQ-20,
    liveness, candidate; no copy row (EIP-7702 accounts). Redone from a removal on the refuter''s in-use objection;
    the same refuter agreed.'
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Operator gate and recovered-equals-ADDRESS bytecode checks plus the cited call's logs and before/after balances back every claim; the operator is live; no ETH or USDT at either block."
  claims: "ce67802f7b4623848060e3c383550a818b24ae8981fc2f10473b209b3c974d7f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 22, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "2332cc09b497c8688693a4c8bc9814e1bbff97cc1f407f95ebcbb68cbd652d7f"
related: []
---

## What happens

This EIP-7702 account runs BitnobSponsoredTransfer logic: a fixed operator moves its tokens on its signature. The signature must recover to the account itself, so as real code it stops counting. It holds nothing; its last call found was on 2026-09-15, and the live operator could use it again.

## Evidence

- The [logic](https://etherscan.io/address/0xacde27dd07995e864f776f8fa9d3a203ff9d6384#code) runs a signed transfer only for operator 0x837df54c and only if the signature recovers to the account's own address.
- [This call](https://etherscan.io/tx/0x2b3a147ea8aece3017603c893636df1cd2d2d20a1ad2305e458206c43e813870) set the delegation and sent out the account's whole 2,000 USDT by a signed transfer.
- The [account](https://etherscan.io/address/0x011d21fb4789a647ab5e4c5934a202cd43a139f1) holds no ETH or USDT; its nonce and transfer counter are 1, unchanged to block 26,538,999.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified code 0xacde27dd (2,291 bytes, EIP-712 domain name BitnobSponsoredTransfer). Its signed function, selector 0xb63d5113 (token, to, amount, fee recipient, fee, gas recipient, gas fee, nonce, deadline, signature), first requires the caller to be the immutable operator 0x837df54c, then checks the deadline and the stored counter, recovers the EIP-712 digest with the precompile (all but 1/64 of the gas forwarded) and requires the recovered address to be non-zero and equal to ADDRESS; then it bumps the counter and transfers the ERC-20 amount and fees. The logic's other functions only read (DOMAIN_SEPARATOR, operator, typehash, nonce); plain ETH sent to it is accepted with a log. As a delegation EIP-8151 still recovers the account; if the account took this logic as real code, the recovery would return nothing and every signed transfer would revert. The operator sent 0x2b3a147e at block 25,984,424 (2026-09-15): its authorization (nonce 0) installed the delegation and the signed call moved 1,998.908721 USDT to 0xa293e8c7 and 1.091279 USDT to the operator, the account's whole 2,000 USDT. At blocks 26,438,999 and 26,538,999 the account nonce and counter are both 1, it holds nothing, the delegation stands, and the operator keeps sending (nonce 2,346, then 2,604).

### Checks

- Header facts: this address alone, at block 26,438,999; 22 accounts delegate to this code.
- Ruled out: removal as not in use: the account had a call in the 90-day window (2026-09-15), its delegation stands and the operator is live, so a refund would reopen the signed path.
- Ruled out: funds-locked as the impact: the account holds nothing at the block, so liveness.
- Ruled out: a break with nobody migrating: the recovery forwards no fixed gas amount (GAS before STATICCALL); the only transaction used 135,967 of its 300,000 gas limit.
- Ruled out: a stored key or ERC-1271 path beside the own key: the recovered address is compared only with ADDRESS; the operator is a caller gate, not a signer.
- Ruled out: copy rows: other EIP-7702 accounts on this logic (0xd3209401, 0xb2c6f35f) get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 23 -> 22, every account on the delegate at block 26,438,999 (#3670).
