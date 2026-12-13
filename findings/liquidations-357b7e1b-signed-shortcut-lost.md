---
id: liquidations-357b7e1b-signed-shortcut-lost
format: 2
title: Yield liquidation users with real-code accounts lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to add a delegate stops for accounts with real code; a direct call still adds
  one.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  name: Liquidations
  code: verified
  code_url: https://etherscan.io/address/0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33#code
  copies: 4
  family: 927c37fc0f80076edd6ff982ea07038a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Call addDelegate from the account itself once it has real code; signed delegation then no longer works.
evidence_level: source
checks:
- id: ecdsa
  source: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  file: Liquidations.sol
  lines:
  - 647
  - 650
  has: signer != address(0) && signer == user
  says: the recovered address must equal the user named in the call, with no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  file: Liquidations.sol
  lines:
  - 627
  - 654
  has: _addDelegate(user, delegate);
  says: a valid signature adds the delegate for the user
  for:
  - evidence-1
  - what
- id: direct
  source: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  file: Liquidations.sol
  lines:
  - 617
  - 619
  has: _addDelegate(msg.sender, delegate);
  says: addDelegate adds a delegate for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  file: Liquidations.sol
  lines:
  - 608
  - 612
  has: msg.sender == holder || delegated[holder][msg.sender]
  says: the holder or its delegate may act for the holder
  for:
  - what
  - whose
- id: withdraw
  source: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  file: Liquidations.sol
  lines:
  - 990
  - 1003
  has: 'onlyHolderOrDelegate(from, "Controller: Only Holder Or Delegate")'
  says: withdraw moves the user's own leftover collateral and is open to the user or a delegate
  for:
  - what
  - whose
- id: buy
  source: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  file: Liquidations.sol
  lines:
  - 947
  - 956
  has: treasury.pushDai(from, daiAmount);
  says: buy pays with the from user's Dai and is open to that user or a delegate
  for:
  - what
- id: live
  call: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  fn: live()(bool)
  is: 'true'
  says: the contract is live at the block
  for:
  - what
- id: totals
  call: '0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33'
  fn: totals()(uint128,uint128)
  is:
  - '111000000000000000'
  - '325966282215685489130'
  says: collateral and debt recorded in liquidation at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-357b7e1b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yield v1 Liquidations: addDelegateBySignature accepts only an ECDSA signature of the named user,
    no ERC-1271 path; addDelegate does the same directly. Live at the block; totals record 0.111 WETH collateral
    and about 325.97 Dai debt. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose
    users backed (buy, withdraw). Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0be7de41747f4e1acb288ba8cab060ac136eae38485af4e5378ca1701e109888"
related: []
---

## What happens

This liquidation contract lets a user's delegate buy collateral or withdraw the user's leftover collateral. A user adds a delegate directly or by an ECDSA signature. An account that moves to real code loses the signed way; an EIP-7702 delegation keeps it. The contract is live.

## Evidence

- [addDelegateBySignature](https://etherscan.io/address/0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33#code) accepts the signature only if ecrecover returns the user named in the call.
- [addDelegate](https://etherscan.io/address/0x357b7e1bd44f5e48b988a61ee38bfe9a76983e33#code) adds a delegate for the caller with no signature.

## Reviewer notes

### Mechanism

addDelegateBySignature (lines 627-654) builds an EIP-712 digest over user, delegate, nonce and deadline, recovers it with ecrecover (line 647) and requires the result to equal the named user (line 649), then sets delegated[user][delegate]. addDelegate (lines 617-619) sets the same flag for msg.sender with no signature. The flag is read by onlyHolderOrDelegate (line 610), which guards buy (lines 947-949, paying with from's Dai) and withdraw (lines 990-992, the user's leftover collateral). Under EIP-8151 a user whose account has real code cannot pass line 649 any more; the direct call stays open. The owner is the zero address and live() is true at the block. totals() records 0.111 WETH of collateral and about 325.97 Dai of debt in liquidation.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: addDelegateBySignature has none (lines 627-654).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards the available gas; no replay is listed for this code.
- Ruled out: a closed path: live() is true and the Treasury's live() is true at the block; the owner is the zero address, which concerns only orchestration, not delegation.
- Ruled out: a rechecked signature: the signature is used once to set a flag that the user can revoke with revokeDelegate; nobody relies on it later.
- Ruled out: funds held here: the Treasury pays and receives (pushDai, pullWeth); the tool reads no value at this address. totals() records 0.111 WETH of collateral and about 325.97 Dai of debt in liquidation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
