---
id: zecswap-eb3a00bc-own-signature-only-exit
format: 2
title: ZecSwap parties must sign shielded payouts before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the user or maker named in a swap moves its own account to real code; that holder
  can act first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  name: ZecSwap
  code: verified
  code_url: https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 138
  basis: held
activity:
  txs_90d: 15
impact: funds-locked
action: Tell users and makers to complete or sign pending payout, refundPayout and rescue steps before moving their
  accounts to real code.
evidence_level: source
checks:
- id: held
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  has: if (terms.payoutNote == 0) balanceOf[terms.user][terms.token] += terms.amount;
  says: a claim with a payout note is not credited to a withdrawable balance
  lines:
  - 366
  - 368
  for:
  - what
- id: payout
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 384
  has: _checkSignature(terms.user, keccak256(abi.encode(PAYOUT_TYPEHASH, id, msg.sender, fee)), signature);
  says: payout requires the user's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refundpay
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  lines:
  - 337
  - 338
  has: terms.maker, keccak256(abi.encode(REFUND_PAYOUT_TYPEHASH, id, msg.sender, fee)), signature
  says: refundPayout requires the maker's signature
  for:
  - action
  - justification
  - what
- id: rescue
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  line: 425
  has: 'reverseFunding[id].refundNote == 0 ? terms.user : terms.maker,'
  says: rescue requires the user's or maker's signature
  for:
  - action
  - what
- id: ecdsa
  source: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  file: src/ZecSwap.sol
  has: if (recovered == address(0) || recovered != signer) revert BadSignature();
  says: the recovered ECDSA address must equal the signer
  lines:
  - 535
  - 537
  for:
  - evidence-1
  - justification
  - what
- id: noadmin
  selector: '0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f'
  fn: owner()
  absent: true
  says: no owner function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-eb3a00bc, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZecSwap: shielded payouts, refund payouts and rescues release tokens only on the user''s or maker''s
    own ECDSA signature, so nothing locks until that holder takes real code. Re-rated HIGH to INFORMATIONAL, PQ-16.
    whose stays open (escrow and makers'' deposits not split without logs). Refuter agreed with no objection.'
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: payout takes any sender, so the swap user (or the maker for its refunds and rescues) sends it from the signing account, whose code vouches for its own signature first.'
related: []
---

## What happens

A claimed swap that pays into a Railgun note leaves only through payout, signed by the swap's user with ECDSA. Refund payouts and rescues need the maker's or user's ECDSA signature too. If that account has real code, the tokens stay in the contract; an EIP-7702 delegation keeps working.

## Evidence

- [payout](https://etherscan.io/address/0xeb3a00bcb6c9ff626fe57a5dbbdcf01730e7898f#code) checks the user's signature with ecrecover and accepts only an exact match; there is no ERC-1271 or direct-call path.

## Reviewer notes

### Mechanism

claim (360-369) credits balanceOf only when payoutNote is zero; otherwise the amount waits for payout (373-386), which calls _checkSignature(terms.user, …) and then _shieldPayout. refundPayout (325-341) does the same with terms.maker for refunded reverse swaps, and rescue (410-432) with the user or maker. _checkSignature (528-537) builds the EIP-712 digest, recovers with ecrecover and reverts unless the recovered address equals the signer. No function lets the user or maker do these steps by calling directly, and the contract has no owner or upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call alternative: payout, refundPayout and rescue take only the signature; ready is the only msg.sender == maker path and releases nothing.
- Ruled out: an ERC-1271 path: _checkSignature has none (528-537).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas; a separate sender-gas-limits card exists on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
