---
id: contract-ac9d665a-7702-own-key-only
format: 2
title: Account's funds lock if it takes its EIP-7702 logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes its logic as real code; as an EIP-7702 delegation its signatures
  still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac9d665a297b9900beeaab49c50d230fa4778082'
  code: bytecode
  code_url: https://etherscan.io/address/0xac9d665a297b9900beeaab49c50d230fa4778082#code
  copies: 150
  family: '0x2b6ce204a8a343140778348f8b876340783140b25e0c1e774cbacd523c0b554c'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xac9d665a297b9900beeaab49c50d230fa4778082'
  is: delegation
  target: '0x61bea528a149f6082f59e57432c580ea004a6da5'
  says: the account holds an EIP-7702 delegation to 0x61bea528, which EIP-8151 still recovers
  for:
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xac9d665a297b9900beeaab49c50d230fa4778082'
  is: 40
  says: the account has sent 40 transactions with its own key
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac9d665a297b9900beeaab49c50d230fa4778082'
  is: '776384310769409'
  says: the account holds 0.000776 ETH
  for:
  - what
- id: own
  bytecode: '0x61bea528a149f6082f59e57432c580ea004a6da5'
  has: 5b50911630149081610602575b50156105da5760207f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: isValidSignature returns the magic value only when the recovered address equals the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0x61bea528a149f6082f59e57432c580ea004a6da5'
  has: 60015afa15
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: junk-sig
  call: '0xac9d665a297b9900beeaab49c50d230fa4778082'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature not from the account's key is refused
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x61bea528a149f6082f59e57432c580ea004a6da5'
  has: 3481036103b85750303314801561037957
  says: execute requires msg.value to equal the batch's total value, and passes the caller check at once when the
    caller is the account itself
  for:
  - evidence-2
  - what
- id: op
  bytecode: '0x61bea528a149f6082f59e57432c580ea004a6da5'
  has: 5b5073ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000004a1639ee145e500e593c569316d117430859655b16331461
  says: otherwise execute passes only when the caller is the immutable operator contract 0x4a1639ee
  for:
  - evidence-2
  - what
- id: op-addr
  call: '0xac9d665a297b9900beeaab49c50d230fa4778082'
  data: '0x0a009097'
  is: '0x0000000000000000000000004a1639ee145e500e593c569316d117430859655b'
  says: the account's logic names 0x4a1639ee as its operator contract
  for:
  - evidence-2
  - what
- id: ophash
  bytecode: '0x4a1639ee145e500e593c569316d117430859655b'
  has: 7f2b6ce204a8a343140778348f8b876340783140b25e0c1e774cbacd523c0b554c853f14611c5957
  says: the operator contract calls an account only when its code hash equals that of a delegation to 0x61bea528
  for:
  - evidence-3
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
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac9d665a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 / evidence-2, check `gate`: its says ''execute refuses value'' is false: execute sums
    the batch''s values and reverts ValueMismatch unless msg.value equals that sum (eth_call from the account itself
    with one 1-wei call and no value reverts ValueMismatch(0, 1)); the card sentences hold, but the check''s says
    must read ''execute requires msg.value to equal the batch''s total value, and passes the caller gate at once
    when the caller is the account itself''. (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified logic 0x61bea528...: isValidSignature returns
    the magic value only when ECDSA recovers the account''s own address; execute runs a batch only for the account
    itself or the operator contract 0x4a1639ee, which calls an account only while its code hash matches this delegation.
    As real code its key would recover nothing, EIP-3607 stops its transactions and the operator skips it, so its
    ETH would lock; as a delegation all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked. Candidate on
    bytecode evidence. Refuter objection resolved by me: check ''gate'' said execute refuses value; it requires
    msg.value to equal the batch total. Corrected that check''s text and the mechanism; no card sentence changed.
    Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate's isValidSignature accepts only a recovery equal to the account (own, junk-sig) and execute runs only for itself or an operator that checks the delegation code hash"
  claims: "f89cd6151fe1174025b0730f6cb00bd62d2b48fb61b7479eb0a1dd1c3435c1e5"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code returns the ERC-1271 magic value only when ECDSA recovers the account's own address. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "b0e8aa822d5141d438c8adf2b99e5ad77b59757aa17cbb948d370e7bbf8e5f3f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature magic only on recover == ADDRESS, junk signature refused, execute gated to self or operator 0x4a1639ee, which calls only on the delegation code hash; 0.000776 ETH held"
  claims: "8f1b9ce16b2fda0e7fa6da310d71459e7c5f539f426de21b8bdadf7a1bf951b0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 150 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "dea6f1c4c0d6482e7d3045840ec194bb53b4df6b059d985b5525a7daaf5cd147"
related: []
---

## What happens

This account's EIP-7702 logic approves only signatures of its own key, and runs calls only for itself or one operator contract. As real code, its signatures and transactions stop and the operator skips it, so its ETH locks; the delegation keeps working.

## Evidence

- [The delegate's code](https://etherscan.io/address/0x61bea528a149f6082f59e57432c580ea004a6da5#code) returns the ERC-1271 magic value only when ECDSA recovers the account's own address.
- [The delegate's code](https://etherscan.io/address/0x61bea528a149f6082f59e57432c580ea004a6da5#code) runs execute only when the caller is the account itself or the operator contract 0x4a1639ee.
- [The operator contract](https://etherscan.io/address/0x4a1639ee145e500e593c569316d117430859655b#code) calls an account only while the account's code hash is that of this delegation.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x61bea528a149f6082f59e57432c580ea004a6da5 (3,495 bytes, unverified). Its isValidSignature (0x1626ba7e) calls the ecrecover precompile with all gas and returns 0x1626ba7e only when the recovered address equals ADDRESS (the account) and recovery raised no error; otherwise 0xffffffff. That is the code's only call to the precompile. Its ERC-7821 execute (0xe9ae5c53) requires msg.value to equal the batch's total value and runs the batch only when CALLER is the account itself or the immutable 0x4a1639ee145e500e593c569316d117430859655b (also returned by 0x0a009097); any other caller reverts with 0x7cf8632b. Execute holds the code's only CALL; the other functions are token-receiver hooks, supportsInterface and supportsExecutionMode, and a call without data stops. The operator contract 0x4a1639ee holds the delegation's code hash 0x2b6ce204... (this account's code hash at the block) and calls an account only when EXTCODEHASH equals it. If this account took the logic as real code, EIP-8151 would return no address for its key, so its ERC-1271 answers would fail; EIP-3607 would stop its own transactions, and its code hash would no longer match, so the operator would not call it. Its 0.000776 ETH would then have no way out. As a delegation, all of this keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 782 addresses run this code.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas to the precompile (PUSH1 1, GAS, STATICCALL), so no fixed gas amount fails under EIP-8151.
- Ruled out: a second signature path: the delegate's code has one call to the ecrecover precompile, inside isValidSignature; execute is gated by the caller only, with no ERC-1271 or stored key beside the own-key check.
- Ruled out: an exit through the operator contract after a migration: it calls an account only when the account's code hash equals the delegation's, which real code would not.
- Ruled out: a copy row: 781 other accounts run the same delegate code; EIP-7702 accounts get no copy rows, and this card covers this account alone.
- Ruled out: the operator contract's owner, operator and guardian were not read: they matter only while the account keeps its delegation.
- Copies (#3670): 150 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 782, was every account the scan found on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 782 -> 150, the in-use accounts, with their list (#3670, parithosh:01a25a43-beea).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
