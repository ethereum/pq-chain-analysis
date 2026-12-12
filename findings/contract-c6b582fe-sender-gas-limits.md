---
id: contract-c6b582fe-sender-gas-limits
format: 2
title: Signed-quote USDC orders run out of gas under EIP-8151 at the sender's limit
status: candidate
severity: LOW
justification: A real order with 5,556 gas spare runs out under EIP-8151; the code fixes no gas amount, so the sender's
  limit decides.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  code: decompiled
  code_url: code/0x5fcaca570868dffc3873d4309a97f438597d9de0969f9479094bcfc1e030bf4d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xcf3334a7c3c131a356ff5f849937c8fc810ab00a'
value:
  usd: 46
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Have the operator re-estimate each order's gas limit under EIP-8151 before sending it; never reuse an earlier
  estimate.
evidence_level: executed
checks:
- id: qs-cmp
  bytecode: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  has: 6008546001600160a01b03166115988686866118a7565b6001600160a01b0316146115bf
  says: the address returned by the recovery helper is compared with slot 8, the quote signer
  for:
  - evidence-2
  - what
- id: gas-all
  bytecode: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the STATICCALL to the recovery precompile (address 1) takes GAS: no fixed gas amount'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usdc-auth
  bytecode: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  has: 63ef55bec6
  says: the code calls USDC's receiveWithAuthorization to pull the order's payment
  for:
  - what
- id: qs
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  fn: quoteSigner()(address)
  args: []
  is: '0x5f1404b9cffd8a083460bbbd8e13cb1860419869'
  says: the quote signer is 0x5f1404b9, the address the real order recovered
  for:
  - what
- id: qs-code
  code: '0x5f1404b9cffd8a083460bbbd8e13cb1860419869'
  is: empty
  says: the quote signer has no code
  for:
  - notes
- id: operator
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  fn: operator()(address)
  args: []
  is: '0xa01f58b591330062f205e109e446cd168f044899'
  says: the operator is 0xa01f58b5, the sender of the real order
  for:
  - action
  - what
- id: op-nonce
  nonce: '0xa01f58b591330062f205e109e446cd168f044899'
  is: 3
  says: the operator account has sent 3 transactions
  for:
  - notes
- id: unpaused
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: owner
  call: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  fn: owner()(address)
  args: []
  is: '0xcf3334a7c3c131a356ff5f849937c8fc810ab00a'
  says: the owner is 0xcf3334a7
  for:
  - notes
- id: owner-nonce
  nonce: '0xcf3334a7c3c131a356ff5f849937c8fc810ab00a'
  is: 4
  says: 'the owner account is live: nonce 4'
  for:
  - notes
- id: payer-code
  code: '0x49757233d0f49e221ce69f61f2d85cb6861223ca'
  is: empty
  says: the order's payer has no code
  for:
  - notes
- id: tx
  tx: '0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f'
  to: '0xc6b582fe107f9873894df587b837f7f8b4a93f84'
  ok: true
  says: 'the order of 2026-11-05 (block 26,346,708), sent by the operator: limit 145,971, used 140,415'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f'
  run: today
  ok: true
  says: the order passes when replayed under today's rules
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f'
  run: eip8151
  ok: false
  says: the same order runs out of gas under EIP-8151 with its sender's limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs more under EIP-8151
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6b582fe, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified contract (judged from bytecode and the decompile) that takes USDC for an order when its
    operator (slot 9) submits a quote the stored quote signer (slot 8) signed; the recovery and the USDC receiveWithAuthorization
    get all remaining gas. Real order 0xf5832c4a used 140,415 of 145,971 and runs out of gas in the eip8151 replay
    with both signers codeless: PQ-18, LOW, liveness; the operator re-estimates gas. Refuter agreed on every part.
    Candidate: bytecode evidence and no eip8151_more_gas replay. The quote signer''s own notice is this lane''s
    row rotate-signer-before-migrating|0xc6b582fe. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the GAS-forwarded recovery with slot 8 (quoteSigner 0x5f1404b9, codeless); tx 0xf5832c4a gas 145,971 used 140,415 read on the node; dossier replay runs out under EIP-8151"
  claims: "4403e00a3cbe0010343a796ce884fb9afefe7a7901d211fb4936e5891b5d6f55"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the code gives the recovery all remaining gas (GAS before STATICCALL to address 1, no fixed amount) and compares the result with the stored quote signer (0x5f1404b9, no code); the real order used 140,415 of its 145,971 limit with two cold ecrecover precompile calls (quote signer and the payer's USDC authorization, both codeless accounts), and the pinned EIP-8151 text charges 6,100 per cold recovery instead of 3,000, so the +6,200 exceeds the 5,556 spare and the order halts at its limit; the two replay checks are runs the published record lacks (taken as stated), and the arithmetic decides independently"
  claims: "4403e00a3cbe0010343a796ce884fb9afefe7a7901d211fb4936e5891b5d6f55"
related: []
---

## What happens

This unverified contract takes USDC for an order when its operator submits a quote that the stored quote signer signed. Replayed under EIP-8151, a real order sent with 5,556 gas to spare runs out of gas; the recovery takes no fixed gas amount, so the sender's limit decides.

## Evidence

- [An order](https://etherscan.io/tx/0xf5832c4afab186b8dffebb5c8be2f3d074a00ef9b4cc55f5865701ba2e869f5f) on 2026-11-05 used 140,415 of its 145,971 gas limit; replayed under EIP-8151 it runs out of gas.
- [The code](https://etherscan.io/address/0xc6b582fe107f9873894df587b837f7f8b4a93f84#code) compares the recovered address with the stored quote signer and gives the recovery all remaining gas.

## Reviewer notes

### Mechanism

Selector 0x11c26b29 (unverified; decompiled names are leads) checks the reentrancy flag, the caller against the operator in slot 9, the pause flag, a used-quote mapping and a deadline, then pulls USDC with receiveWithAuthorization (selector 0xef55bec6 in the code) and recovers the quote signature: the helper at 0x18a7 calls the precompile with GAS (bytes 80840390855afa), and the result is compared with slot 8, the quote signer 0x5f1404b9 (bytes at 0x1582-0x15a6), reverting 0xbd8ba84d on mismatch. Transaction 0xf5832c4a, sent to this address on 2026-11-05 by the operator 0xa01f58b5, had limit 145,971 and used 140,415; the receipt shows USDC's AuthorizationUsed, the USDC transfer to this address and this contract's event. The replay passes today and runs out of gas under EIP-8151 at gas used 145,971, its limit. The transaction makes two recoveries: the quote signer's here and the payer 0x49757233's authorization inside USDC; both add cost under EIP-8151, and the payer and quote signer have no code, so the failure is gas alone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery call takes GAS; ETH_PAYOUT_GAS 35,000 in the decompiled reading is an ETH payout stipend, not the recovery.
- Ruled out: a stopped contract: paused() is false, the operator 0xa01f58b5 is the account that sent the order and has nonce 3, the quote signer is set.
- Ruled out: the replay failing because of another signer's code: the run under EIP-8151 alone keeps both signers without code and fails with OutOfGas, not a revert.
- Ruled out: the quote signer's own migration notice (eip8151_signer_code reverts; setQuoteSigner 0x56ce180a lets the owner 0xcf3334a7, nonce 4, replace the key) is a separate card, not folded here.

### Questions

- The dossier lists no eip8151_more_gas run for 0xf5832c4a, so that a higher limit lets the order pass rests on the code giving the recovery all remaining gas, and the action gives no figure.
- Whether the operator estimates each order's limit or uses a fixed margin is not established; only one order recovered in the trace window.
- Whose the 2 USDC and 0.0246 ETH held are (order payments not yet settled, or the operator's) is not established from the unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
