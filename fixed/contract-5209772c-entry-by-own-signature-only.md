---
id: contract-5209772c-entry-by-own-signature-only
format: 2
title: 'Unlisted order matcher: makers whose accounts take real code cannot sign orders'
status: candidate
severity: INFORMATIONAL
justification: A maker that moves to real code can no longer have orders matched here; a maker cancels by a direct
  call.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  code: bytecode
  code_url: https://etherscan.io/address/0x5209772c60a51425b304d74fe4551184044d5dfa#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before whitelisting this matcher again, tell makers that accounts with real code cannot sign orders here.
evidence_level: bytecode
checks:
- id: validate
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 60008281526004602052604090205460ff1615610bd75761051c565b6000610bed838361024001518460400151612947565b9050806040518060400160405280601c81526020017f4d415443483a5349474e41545552455f4e4f545f56455249464945440000000081525090610c445760405162461bcd60e51b815260040161025c9190614224565b50506000828152600460205260409020805460
  says: an unverified order passes only if its signature checks out against the maker field; else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: verify
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 6000825160411461296a5760405162461bcd60e51b815260040161025c90614255565b600061297585612b61565b905060006129838286612b86565b6001600160a01b03858116911614
  says: verifySignature requires a 65-byte signature and compares the recovered address with the given address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 60018682858560405160008152602001604052604051612bf5949392919061417b565b6020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to precompile 1 that forwards all remaining gas
  for:
  - what
- id: create-calls
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 80516108939085610bbb565b61089c83610353565b60208201526108ac8160016105c3565b60208101516108bb9084610bbb56
  says: one matching function checks the signature of both orders, with no branch before either check
  for:
  - justification
  - what
- id: swap-calls
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 80516105d99087610bbb565b6105e285610353565b60208201526105f28160016105c3565b60208101516106019086610bbb56
  says: the other matching function checks the signature of both orders, with no branch before either check
  for:
  - justification
  - what
- id: cancel
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 7f4d415443483a43414e43454c4c4154494f4e5f4e4f545f414c4c4f574544000060208301526001600160a01b03163314
  says: cancel requires the caller to be the order's maker and checks no signature
  for:
  - justification
- id: no-1271
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: registry
  call: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  fn: getRegistry()(address)
  is: '0x0800c19ecec5712040a77e19f27d1c44c47ee174'
  says: this matcher's registry
  for:
  - notes
- id: same-registry
  call: '0x2124e2f1460422c247f195cabe6909304c4e6230'
  fn: getRegistry()(address)
  is: '0x0800c19ecec5712040a77e19f27d1c44c47ee174'
  says: Opium's verified SwaprateMatch uses the same registry
  for:
  - notes
- id: spender
  call: '0x0800c19ecec5712040a77e19f27d1c44c47ee174'
  fn: getTokenSpender()(address)
  is: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  says: the registry's token spender
  for:
  - what
- id: core
  call: '0x0800c19ecec5712040a77e19f27d1c44c47ee174'
  fn: getCore()(address)
  is: '0xa809d9d82a59166a61b86b7b89feb9c47739a3e1'
  says: the registry's core
  for:
  - notes
- id: whitelist-now
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: getWhitelist()(address[])
  is:
  - '0xd60f0a53c7e97f78fe4ac9013f5749920c601494'
  - '0x09a439c50465e447cb1a662da536f23a7e39374e'
  says: the spender's whitelist names neither this matcher nor its core
  for:
  - action
  - evidence-2
  - what
- id: was-whitelisted
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: getWhitelist()(address[])
  at: 12050000
  is:
  - '0xa809d9d82a59166a61b86b7b89feb9c47739a3e1'
  - '0x5209772c60a51425b304d74fe4551184044d5dfa'
  - '0x2124e2f1460422c247f195cabe6909304c4e6230'
  says: at block 12,050,000 the whitelist named this matcher and its core
  for:
  - notes
- id: claim-refused
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: claimTokens(address,address,address,uint256)()
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x9db0eff35a33c4c3bb1be8fbfcc3b2f2880919b0'
  - '0x5209772c60a51425b304d74fe4551184044d5dfa'
  - '1'
  from: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  reverts_with: Only whitelisted allowed
  says: the spender refuses to move tokens for this matcher
  for:
  - evidence-2
  - what
- id: claim-refused-core
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: claimTokens(address,address,address,uint256)()
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x9db0eff35a33c4c3bb1be8fbfcc3b2f2880919b0'
  - '0xa809d9d82a59166a61b86b7b89feb9c47739a3e1'
  - '1'
  from: '0xa809d9d82a59166a61b86b7b89feb9c47739a3e1'
  reverts_with: Only whitelisted allowed
  says: the spender refuses to move tokens for its core
  for:
  - evidence-2
- id: governor
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: governor()(address)
  is: '0xdbc2f7f3bccccf54f1bda43c57e8ab526e379df1'
  says: the governor that can propose and commit a new whitelist
  for:
  - action
  - evidence-2
  - what
- id: propose-none
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: proposalTime()(uint256)
  is: '0'
  says: no whitelist proposal is pending
  for:
  - notes
- id: timelock
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: timeLockInterval()(uint256)
  is: '3600'
  says: a proposed whitelist can be committed after 3,600 seconds
  for:
  - what
- id: safe-owners
  call: '0xdbc2f7f3bccccf54f1bda43c57e8ab526e379df1'
  fn: getOwners()(address[])
  is:
  - '0x9db0eff35a33c4c3bb1be8fbfcc3b2f2880919b0'
  says: the governor is a Safe with one owner
  for:
  - evidence-2
  - what
- id: safe-threshold
  call: '0xdbc2f7f3bccccf54f1bda43c57e8ab526e379df1'
  fn: getThreshold()(uint256)
  is: '1'
  says: one owner's approval executes a Safe transaction
  for:
  - evidence-2
  - what
- id: safe-nonce
  call: '0xdbc2f7f3bccccf54f1bda43c57e8ab526e379df1'
  fn: nonce()(uint256)
  is: '65'
  says: the Safe has executed 65 transactions
  for:
  - notes
- id: propose-sel
  selector: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: proposeWhitelist(address[])
  says: the spender has a function to propose a new whitelist
  for:
  - action
  - what
- id: commit-sel
  selector: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: commitWhitelist()
  says: the spender has a function to commit a proposed whitelist
  for:
  - action
  - what
- id: guard-slot
  storage: '0x5209772c60a51425b304d74fe4551184044d5dfa'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the reentrancy counter reads 1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5209772c, the row's refuter
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Order matcher on Opium''s registry: both orders of a match must carry an ECDSA signature of their
    maker, with no ERC-1271 path and no direct call that places an order, so this is entry by one''s own signature
    (PQ-21), not a shortcut beside a direct call. Closed today, not for good: the token spender''s whitelist no
    longer names it, and the spender''s governor, a Safe whose owner is an Aragon Agent, can list it again. LOW
    -> INFORMATIONAL, covered by the amended text, like the two filed SwaprateMatch cards. The refuter agreed. I
    dropped the author''s two questions: the card names no team because this address has no verified source, and
    the notes say that a match moving no money was not tried.'
- who: "reader-60"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Order matcher on Opium's registry: both orders of a match must carry an ECDSA signature of their maker, with no ERC-1271 path and no direct call that p"
  claims: "9fae90d372f7ea36a167bbdcf7da99d8e1c049763b78c42d52bca3294fb55361"
related: []
---

## What happens

This order matcher creates or swaps positions only if each order's ECDSA signature recovers to its maker. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation still works. Its token spender no longer lists it; the spender's governor, a Safe, can list it again.

## Evidence

- The matcher's [bytecode](https://etherscan.io/address/0x5209772c60a51425b304d74fe4551184044d5dfa#code) rejects an order unless its ECDSA signer equals its maker; it has no ERC-1271 call.
- The [token spender](https://etherscan.io/address/0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af#readContract) refuses this matcher and its core; its governor is a 1-of-1 Safe.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. create (0x717a06c7) and swap (0xaa5f9185) are nonReentrant (slot 2) and call validateSignature (0xbbb) on both orders unconditionally. It returns if verified[hash] (slot 4) is set; else verifySignature requires a 65-byte signature, recovers it by a staticcall to precompile 1 with all gas, and compares the result with the order's makerAddress; a mismatch reverts MATCH:SIGNATURE_NOT_VERIFIED. Under EIP-8151 a maker with real code recovers to zero, so its orders fail. cancel (0x093b4729) needs msg.sender == makerAddress and no signature, but places nothing. Margin and fees move through the registry's TokenSpender (claimTokens). Registry 0x0800c19e names spender 0x8bd75f96 and core 0xa809d9d8. At the block the spender's whitelist holds 0xd60f0a53 and 0x09a439c5, and claimTokens reverts 'Only whitelisted allowed' from this matcher and its core; at block 12,050,000 the list named both. The spender's governor, Safe 0xdbc2f7f3 (one owner, threshold 1, nonce 65), can propose a whitelist and commit it after 3,600 s; no proposal is pending. SwaprateMatch 0x2124e2f1 (Opium's, own card) shares this registry; this card names no team, because this address has no verified source. The refusal stops every match that moves margin, premium or a fee; whether one that moves none completes was not tried. Slot 2 reads 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the same act: create and swap call the signature check on both orders whoever sends them, with no caller branch before it (bytecode at 0x827-0x8bb and 0x5cd-0x601); cancel is direct but places no order.
- Ruled out: an ERC-1271 path: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (DUP6 GAS STATICCALL).
- Ruled out: a rechecked signature: each order's signature is checked in the same call that fills it, and later fills skip it via verified[].
- Ruled out: the path closed for good: the spender's live governor Safe can whitelist this matcher and its core again by propose and commit.
- Ruled out: copies: the dossier lists none; the whitelisted matchers 0xd60f0a53 and 0x09a439c5 run other code (32,966 and 28,876 hex characters against 35,660 here) under the newer registry 0x7f5f4087; 0x2124e2f1 has its own card.
- Ruled out: ETH or unpriced tokens held here: none claimed on the card; the fee balances are paid out by a direct withdraw call that needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-24: reviewed again and rewritten from checks that were re-run.
