---
id: contract-8aa24a99-7702-own-key-only
format: 2
title: DelegateCollect account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  sweep it first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aa24a9998ba0a178dcc4122b50c599266676c5e'
  code: verified
  code_url: https://etherscan.io/address/0x9aff917969747d5e3d5d016c57930a3dddc53862#code
  copies: 224
  family: '0x40fcbe7cbf7641c433aaee5f8c521cec8c7beb8dd791e0e3f0bf4758f478531f'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or send the funds out with the account's own key, before this account takes
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0x8aa24a9998ba0a178dcc4122b50c599266676c5e'
  is: delegation
  target: '0x9aff917969747d5e3d5d016c57930a3dddc53862'
  says: the account's code is an EIP-7702 delegation to the verified DelegateCollect logic
  for:
  - whose
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x8aa24a9998ba0a178dcc4122b50c599266676c5e'
  is: 2
  says: 'the account has a nonce of 2: it is an EOA in use'
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aa24a9998ba0a178dcc4122b50c599266676c5e'
  is: '440557664337147'
  says: the account's ETH balance
  for:
  - whose
  - evidence-2
- id: nat
  source: '0x9aff917969747d5e3d5d016c57930a3dddc53862'
  file: DelegateCollect.sol
  line: 65
  has: require(ecrecover(digest, v, r, s) == address(this), "Bad sig");
  says: transferAllNative sends out the balance only if the signature recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tok
  source: '0x9aff917969747d5e3d5d016c57930a3dddc53862'
  file: DelegateCollect.sol
  line: 39
  has: require(ecrecover(digest, v, r, s) == address(this), "Bad sig");
  says: transferAll sends out a token balance only if the signature recovers to the account itself
  for:
  - evidence-1
  - justification
  - what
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
- who: r-8aa24a99, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DelegateCollect account''s funds lock if it takes this logic as real code. This account runs DelegateCollect
    through an EIP-7702 delegation, which keeps working. The logic sends out the balance only for a signature from
    the account''s own key. As real code, that key would stop counting and EIP-3607 stops the account sending: funds
    lock. Keep the EIP-7702 delegation, or send the funds out with the account''s own key, before this account takes
    INFORMATIONAL PQ-20 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DelegateCollect.sol:39 and :65 require ecrecover == address(this) before sending the balance; the logic has no other mover; delegation and 0.00044 ETH re-read ok"
  claims: "664dbe36bb312bc8d8b91d17a12531afae9cde6c57e7a880a65c57ffe6c5e5cd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DelegateCollect.sol 39 and 65 send ETH or tokens out only if ecrecover equals address(this), with no other key or caller path; deleg and bal back whose users"
  claims: "1bd94a6474a32979be0f0b3d7e5e825a45563120aa6957b3390a4ea1627149f6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 77 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "9bd3b912f3f37cffcd856deacc5f21b09759609bce62323a1cff77aa18bbca26"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 224, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "c349422f150ebb2b51def3c5d9bcfd6a1b088432b9a4c806527879363e5d4291"
related: []
---

## What happens

This account runs DelegateCollect through an EIP-7702 delegation, which keeps working. The logic sends out the balance only for a signature from the account's own key. As real code, that key would stop counting and EIP-3607 stops the account sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x9aff917969747d5e3d5d016c57930a3dddc53862#code) sends ETH or tokens out only if ecrecover returns the account's own address.
- The [account](https://etherscan.io/address/0x8aa24a9998ba0a178dcc4122b50c599266676c5e) delegates to this logic and holds 0.00044 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to DelegateCollect 0x9aff917969747d5e3d5d016c57930a3dddc53862. transferAllNative (lines 47-69) and transferAll (lines 20-45) take v, r, s, rebuild an EIP-712 digest over the account's own address and an incrementing nonce, and require ecrecover(...) == address(this) (lines 39, 65) before sending the whole ETH or token balance to a chosen address. No stored key, owner, ERC-1271 call or caller check stands beside it. Under EIP-8151 a delegation still recovers; real code at the account would not.

### Checks

- Header facts: this address alone, at block 26,438,999; 224 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the logic has none (lines 20-91).
- Ruled out: a direct-call path: no function sends funds without the signature check (lines 20-69); while the account is an EOA its key can also send transactions itself.
- Ruled out: breaks-by-itself: plain ecrecover with all gas forwarded, no fixed gas amount; no replay in the dossier.
- Ruled out: copies: other addresses run the same logic; each has its own state and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 225 -> 77, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 77 -> 224, every account on the delegate at the block (#4188).
