---
id: contract-37674419-rotate-signer-before-migrating
format: 2
title: Signed ETH sale's validator key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the validator account moves to real code; an operator can then install a new validator
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x376744198602a26c8175841d4bae61f75c8592b6'
  code: bytecode
  code_url: https://etherscan.io/address/0x376744198602a26c8175841d4bae61f75c8592b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
value:
  usd: 1726
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator with setValidater before moving the validator's account to real code.
evidence_level: bytecode
checks:
- id: validater
  call: '0x376744198602a26c8175841d4bae61f75c8592b6'
  fn: validater()(address)
  is: '0x911Fcdbd74d950Ec8e3128EA7187db770EF86bd6'
  says: the stored validator key is set
  for:
  - what
- id: validater-eoa
  code: '0x911fcdbd74d950ec8e3128ea7187db770ef86bd6'
  is: empty
  says: the validator account has no code today
  for:
  - notes
- id: invalid-sig-a
  call: '0x376744198602a26c8175841d4bae61f75c8592b6'
  from: '0x00000000000000000000000000000000000a11ce'
  data: '0x3ce8324f00000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the payment function 0x3ce8324f refuses a payment whose signature does not recover the validator
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig-b
  call: '0x376744198602a26c8175841d4bae61f75c8592b6'
  from: '0x00000000000000000000000000000000000a11ce'
  data: '0x27f5112200000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the second payment function 0x27f51122 refuses it the same way
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x376744198602a26c8175841d4bae61f75c8592b6'
  has: 5afa
  says: the signature is recovered through a STATICCALL that forwards all gas
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x376744198602a26c8175841d4bae61f75c8592b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: rotate-open
  call: '0x376744198602a26c8175841d4bae61f75c8592b6'
  from: '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
  fn: setValidater(address)()
  args:
  - '0x00000000000000000000000000000000000a11ce'
  is: ''
  says: an operator's call to setValidater goes through
  for:
  - action
  - justification
- id: rotate-guard
  call: '0x376744198602a26c8175841d4bae61f75c8592b6'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: setValidater(address)()
  args:
  - '0x00000000000000000000000000000000000a11ce'
  reverts_with: Must be operator
  says: only an operator can replace the validator
  for:
  - justification
  - whose
- id: owner-op
  call: '0x376744198602a26c8175841d4bae61f75c8592b6'
  fn: isOperator(address)(bool)
  args:
  - '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
  is: 'true'
  says: the owner holds the operator role
  for:
  - action
  - justification
  - whose
- id: owner-live
  nonce: '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
  min: 137
  says: the operator is an account that sends transactions
  for:
  - notes
- id: not-paused
  call: '0x376744198602a26c8175841d4bae61f75c8592b6'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: campaign
  selector: '0x376744198602a26c8175841d4bae61f75c8592b6'
  fn: setCampaign(uint8,uint8,uint8)
  says: an operator-only campaign setter exists in the code
  for:
  - what
- id: random
  selector: '0x376744198602a26c8175841d4bae61f75c8592b6'
  fn: updateChance(uint16)
  says: the code exposes a chance/odds setter used by its draw, not a splitter
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37674419, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-1: this is not a ''payment splitter''; it is a signed sale/campaign contract (setCampaign,
    updateChance, updateEthBackPercentege) where a payer''s ETH buys into a referral share and a cashback share,
    with the remainder withdrawable by the operator; the card should describe that mechanism instead (the card was
    edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified signed sale/campaign contract. Its two payable functions (0x3ce8324f, 0x27f51122)
    take a payer''s ETH, paying a referral share and a cashback, only when ECDSA recovers the stored validator;
    otherwise they revert ''Invalid signature''. No ERC-1271 path; recovery forwards all gas. The validator key
    (0x911f…6bd6, no code, never sent a transaction) has no direct call. The operator, a live EOA, can replace it
    with setValidater. Re-rated LOW -> INFORMATIONAL PQ-17. 67 recoveries 2020-2022, none in 90 days; not paused.
    Candidate on bytecode evidence. Reader correction from the refuter: a signed sale with referral and cashback,
    not a payment splitter (title and what-1 rewritten).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: invalid-sig-a/b revert \"Invalid signature\" unless ecrecover equals stored validater; no-1271 absent; rotate-open/guard show operator setValidater works"
  claims: "cf769efd19ce4dd2a4739cb29431aa28abff912bd8033d32167393a1101ce293"
related: []
---

## What happens

This contract accepts a payer's ETH, with a referral share and a cashback, only when the stored validator key signs the payment. If that key's account takes real code, every signed payment is refused; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x376744198602a26c8175841d4bae61f75c8592b6#code): both payment functions revert with "Invalid signature" unless the recovered address is the stored validator.

## Reviewer notes

### Mechanism

Unverified code. The two payable entry points (selectors 0x3ce8324f and 0x27f51122) take a 65-byte signature, prefix the message hash with the Ethereum Signed Message header, recover it through the precompile (STATICCALL forwarding all gas) and require the result to equal validater() (storage, set to 0x911f...6bd6, an account with no code and nonce 0), reverting "Invalid signature" otherwise; validateSig(bytes32,bytes) exposes the same comparison. There is no ERC-1271 call and no code-size branch. setValidater(address) is guarded by the operator role ("Must be operator"); the owner 0x3cfe...f387 is an operator, an account without code with nonce 137, and its simulated setValidater call succeeds. The contract is not paused at the block. The study's table shows 67 recoveries of the validator key between blocks 11,566,284 and 15,308,655, and no calls in the 90 days before the block. Reader correction from the refuter: the code is a signed sale/campaign contract (setCampaign, updateChance, updateEthBackPercentege, withdrawEther), not a payment splitter: a payer sends ETH with a validator signature, a basis-point share goes to a named referrer and a cashback share back to the payer, and the rest stays for the withdrawers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unsigned path for the same payment: both payable entry points revert "Invalid signature" for a caller with a bad signature; no other function moves a payer's ETH to recipients (withdrawEther only sends the balance to a withdrawer).
- Ruled out: an ERC-1271 path for a validator with code: the selector 0x1626ba7e is absent and the code has no EXTCODESIZE.
- Ruled out: a direct call by the validator itself: the validator is not an operator, and no function checks msg.sender against it.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS.
- Ruled out: verified source: Etherscan shows the code unverified and Sourcify has no match (checked 2026-12-10).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
