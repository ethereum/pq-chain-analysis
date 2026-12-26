---
id: contract-780d5819-7702-own-key-only
format: 2
title: Account's funds lock if it takes this delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives this account real code; the EIP-7702 delegation it runs keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  code: bytecode
  code_url: https://etherscan.io/address/0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184#code
  copies: 8
  family: '0xe30810dcae34a534cdfc614fd14457cba2b2063956f5859eb7c13692f75554a0'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  is: delegation
  target: '0x000000000f10ac3b84799437332e3167319e9f13'
  says: the account's code is an EIP-7702 delegation to the logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: delegthen
  code: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  is: delegation
  target: '0x000000000f10ac3b84799437332e3167319e9f13'
  at: 26031565
  says: the same delegation was in place when the real transaction ran
  for:
  - notes
- id: impl
  code: '0x000000000f10ac3b84799437332e3167319e9f13'
  is: contract
  bytes: 2915
  says: the delegate is 2,915 bytes of deployed, unverified code
  for:
  - notes
- id: ecrec
  bytecode: '0x000000000f10ac3b84799437332e3167319e9f13'
  has: '0x82805260015afa15'
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x000000000f10ac3b84799437332e3167319e9f13'
  has: '0x5b6001600160a01b03939030908516036105aa57'
  says: the recovered address is masked and compared with the address the code runs at, a mismatch jumping to the
    revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfpath
  bytecode: '0x000000000f10ac3b84799437332e3167319e9f13'
  has: '0x610394309560018060a01b03955190206109c5565b610a0e565b16036103d157'
  says: the one-signature path binds the account's own address into the digest, recovers, and reverts when the answer
    is not the account
  for:
  - notes
- id: caller
  bytecode: '0x000000000f10ac3b84799437332e3167319e9f13'
  has: '0x3033036103e057'
  says: the one-signature path runs only when the caller is the account itself
  for:
  - action
  - evidence-1
  - what
- id: execsig
  bytecode: '0x000000000f10ac3b84799437332e3167319e9f13'
  has: '0x5b160361059b57'
  says: the two-signature path compares its second signature with the caller
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x000000000f10ac3b84799437332e3167319e9f13'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic answers no final ERC-1271 request
  for:
  - what
- id: no1271old
  selector: '0x000000000f10ac3b84799437332e3167319e9f13'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the logic answers no legacy ERC-1271 request either
  for:
  - what
- id: dom
  call: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  fn: domainSeparator()(bytes32)
  is: '0xe9db8709a334ae3d615a241668a5d0f3a5ac2f3204c6f2507e5c5d9d8faf0a37'
  says: the signature domain names the account itself as verifying contract
  for:
  - notes
- id: domfor
  call: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  fn: domainSeparatorFor(address)(bytes32)
  args:
  - '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  is: '0xe9db8709a334ae3d615a241668a5d0f3a5ac2f3204c6f2507e5c5d9d8faf0a37'
  says: domainSeparatorFor(account) is the same value, so the domain is bound to this address
  for:
  - notes
- id: nonce
  call: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  fn: nonce(uint256)(uint256)
  args:
  - 0
  is: 1
  says: 'the counter the signed path bumps stands at 1: one signed execution ran, and the path is not exhausted'
  for:
  - evidence-2
  - what
- id: txcount
  nonce: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  is: 6
  says: the account's key has sent six transactions
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  is: '2780248752437167'
  says: the account holds 0.002780248752437167 ETH
  for:
  - evidence-2
  - what
  - whose
- id: tx
  tx: '0x16a016c24e8f47845b45454526eec7548f58ce3c65c52871bbe17a80ff64b06a'
  to: '0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184'
  ok: true
  says: a real transaction called the account and succeeded
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-3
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
reviews:
- who: r-780d5819, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: it says every signature is kept only when it recovers to the account, but the execute
    path''s second signature must recover to the caller (0x636dab56 otherwise; the real transaction''s second signature
    is the caller 0xa24e...), so the bullet should name the account''s signature and the caller''s co-signature.;
    what-2: it omits that the execute path also needs a signature from the caller, so a reader thinks the account''s
    key alone can execute; the card should say the execute path needs th (the card was edited after this answer)'
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This account runs its logic as an EIP-7702 delegation to unverified code; the delegate accepts
    a signature only when it recovers to the account itself (and the execute path''s second signature only when
    it recovers to the caller), with no ERC-1271 and no owner path, so an account that takes real code locks its
    ~0.00278 ETH. Re-rated LOW to INFORMATIONAL (migration notice, PQ-20), a candidate on bytecode evidence. Live
    at the block (counter 1, one successful use in tx 0x16a016c2). The refuter objected that the card said every
    signature must recover to the account and omitted the caller''s co-signature on the execute path; I corrected
    both sentences and the evidence bullet, re-submitted, and re-checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 23-byte code is a 7702 delegation; the delegate recovers the account's signature and the execute path's second one for the caller; live (nonce 1); no 1271 or owner path; 0.00278 ETH"
  claims: "de3bbd64ee7b091a5caf65b3a49bb51ce7c0d8cb7c3c877a1eeb4b2dde03707e"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code recovers each signature with ECDSA and keeps it only when it returns the account's own address. All 18 checks re-ran ok on the node at block 26,438,999."
  claims: "2b4a98a488421793a012b9e53eff151f9e229fdeb619777a1407dd476212ec9a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 8, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "863e33d4eb2cbb31606538a77ed1ddf33ac1e776bed64df2d0716eb17d723f92"
related: []
---

## What happens

This account runs its logic as an EIP-7702 delegation; the counter its signed path bumps is 1, so it is live. Funds move only on a signature recovering to the account itself; the execute path also needs the caller's co-signature. As real code its own signature recovers nothing, so its funds lock.

## Evidence

- The [delegate code](https://etherscan.io/address/0x000000000f10ac3b84799437332e3167319e9f13) recovers each signature with ECDSA and keeps it only when it returns the account's own address.
- The [account](https://etherscan.io/address/0x780d5819fe00baa1f2fa4ac47e2dcee67c42e184) delegates to it, holds 0.00278 ETH, and its one signed execution succeeded in a real transaction.
- The [change](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) still returns an EIP-7702 delegation from ecrecover; an account with real code gets nothing back.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 designator to 2,915 bytes of unverified logic at 0x000000000f10ac3b84799437332e3167319e9f13. Its dispatcher holds eight selectors: two hashes, domainSeparator(), domainSeparatorFor(address), nonce(uint256), a static multicall over (address,uint256,bytes) calls, and two executors. execute((address,uint256,bytes)[],uint256,bytes) runs only when msg.sender is the account itself (ADDRESS, CALLER, SUB, jump to revert 0x48f5c3ed); execute((address,uint256,bytes)[],uint256,bytes,bytes) runs for any caller. Both require block.timestamp <= deadline, bump nonce[0], hash each call with the Call typehash, build keccak(0x1901, domainSeparator(address(this)), structHash) and call ecrecover with all remaining gas. The first signature must return the account's own address (masked ADDRESS compared, jump to revert 0x38fed95f); in the two-signature path the second must return the caller (revert 0x31b6d5ab). Only then are the calls executed with their values. The only storage is the nonce mapping at slot 0. domainSeparator() equals domainSeparatorFor(account), so the domain names the account. Under EIP-8151 a delegation still recovers; with real code at the account ecrecover returns nothing for it, both executors revert, and EIP-3607 stops the account's own transactions, so its 0.00278 ETH would stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 accounts delegate to this code at block 26,590,000.
- Ruled out: an ERC-1271 route for a key with real code: both isValidSignature selectors are absent from the logic.
- Ruled out: a stored owner or signer beside the account's key: the dispatcher's eight selectors hold two executors and five views, the code has two SSTOREs, both the nonce mapping, and no owner() selector.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (PUSH1 1, GAS, STATICCALL), so no 3,000-gas call fails.
- Ruled out: an unsigned exit: the static multicall uses STATICCALL and moves no value; the code's only CALL is the executor loop, after both signature checks.
- Ruled out: a break by itself: a delegation still recovers under EIP-8151, so nothing fails on activation day with nobody acting.
- Ruled out: the study's replay of tx 0x4a8bd7dea252c3c7d1bd793cacc49612d40c8892ca62f3c321eef0b50a619e12: it belongs to another account running this code (0xe89733e1b0cd0550cd8d551d4e6336f2a9cced79), not to this address, so it is not cited; it shows the code's own check failing only once the account has real code.
- Ruled out: other copies: the study counts six addresses running this code; this card covers this account only, with its own state.
- Ruled out: an unused or dead address: the account holds 0.00278 ETH, its counter stands at 1 after a successful signed execution, and its code has been the same delegation since.

### History

- 2026-11-19: reported.
- 2026-12-11: reviewed again; checks re-run.
- 2026-12-24: copies 6 -> 8 (#3670).
