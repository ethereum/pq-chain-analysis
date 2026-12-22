---
id: contract-b7a86a16-signed-shortcut-lost
format: 2
title: Grant subscription stops paying once a subscriber's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a subscriber can revoke the allowance or pay the grant directly, without a signature.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  label: 'deployed by Gitcoin: Maintainer'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137#code
  copies: 649
  family: f1c112dfb84fe94e3d24ddf7bee93698
  admin: '0xe3d9bbe491f5dcaae347642004db1dea9c458d1b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: A subscriber who moves its account to real code and wants to keep funding the grant must pay it directly.
evidence_level: bytecode
checks:
- id: relayer
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: relayer()(address)
  is: '0x970cc8c95c614a7335c1487eb2e16848983d5fe6'
  says: the relayer allowed to execute subscriptions
  for:
  - what
- id: grant-to
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: requiredToAddress()(address)
  is: '0xf60865656e44123afb08e4e562cfb10eba432bec'
  says: every subscription must pay this one address
  for:
  - what
- id: transferfrom
  selector: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: transferFrom(address,address,uint256)
  says: the code pulls tokens from the subscriber with transferFrom
  for:
  - what
  - whose
- id: exec-ok
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  - '0xF60865656E44123aFb08e4E562cfb10eBA432Bec'
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - 0
  - 2592000
  - 0
  - 1
  - '0xcc60a7265fb3c6cf509de2ff51990c5b1d1054befd8294160af7eb905d5b15c01c2679d176abb0cd3d09699d4cadd692d52f535e934f4cd0e6df9138a33409ce1b'
  from: '0x970cc8c95c614a7335c1487eb2e16848983d5fe6'
  is: true
  says: from the relayer, a subscription signed by the subscriber named in the call executes
  for:
  - evidence-1
  - what
  - whose
- id: exec-wrong-sig
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  - '0xF60865656E44123aFb08e4E562cfb10eBA432Bec'
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - 0
  - 2592000
  - 0
  - 1
  - '0xde9962c415a27588609d077be4e781c2ed69f5b55ecfe04b769cd2031ecec3c5700b011bf74ab70782ccad2c281605128b7daed3ee25718430f403f17d3b0ad51c'
  from: '0x970cc8c95c614a7335c1487eb2e16848983d5fe6'
  reverts_with: Subscription is not ready
  says: 'the same subscription signed by another key reverts: the recovered address must be the subscriber'
  for:
  - action
  - evidence-1
  - what
- id: exec-not-relayer
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  - '0xF60865656E44123aFb08e4E562cfb10eBA432Bec'
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - 0
  - 2592000
  - 0
  - 1
  - '0xcc60a7265fb3c6cf509de2ff51990c5b1d1054befd8294160af7eb905d5b15c01c2679d176abb0cd3d09699d4cadd692d52f535e934f4cd0e6df9138a33409ce1b'
  from: '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  reverts: true
  says: the valid subscription reverts when anyone but the relayer sends it
  for:
  - evidence-1
  - what
- id: cancel-ok
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  - '0xF60865656E44123aFb08e4E562cfb10eBA432Bec'
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - 0
  - 2592000
  - 0
  - 1
  - '0xcc60a7265fb3c6cf509de2ff51990c5b1d1054befd8294160af7eb905d5b15c01c2679d176abb0cd3d09699d4cadd692d52f535e934f4cd0e6df9138a33409ce1b'
  from: '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  is: true
  says: the subscriber cancels with its own call and signature
  for:
  - evidence-2
- id: cancel-wrong-sig
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  - '0xF60865656E44123aFb08e4E562cfb10eBA432Bec'
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - 0
  - 2592000
  - 0
  - 1
  - '0xde9962c415a27588609d077be4e781c2ed69f5b55ecfe04b769cd2031ecec3c5700b011bf74ab70782ccad2c281605128b7daed3ee25718430f403f17d3b0ad51c'
  from: '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  reverts_with: Invalid Signature for subscription cancellation
  says: a cancel whose signature does not recover to the subscriber reverts, even from the subscriber
  for:
  - evidence-2
  - what
- id: cancel-not-subscriber
  call: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  - '0xF60865656E44123aFb08e4E562cfb10eBA432Bec'
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - 0
  - 2592000
  - 0
  - 1
  - '0xcc60a7265fb3c6cf509de2ff51990c5b1d1054befd8294160af7eb905d5b15c01c2679d176abb0cd3d09699d4cadd692d52f535e934f4cd0e6df9138a33409ce1b'
  from: '0x970cc8c95c614a7335c1487eb2e16848983d5fe6'
  reverts_with: msg.sender is not the subscriber
  says: a valid cancel sent by anyone but the subscriber reverts
  for:
  - evidence-2
- id: direct-pay
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xF60865656E44123aFb08e4E562cfb10eBA432Bec'
  - 0
  from: '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  is: true
  says: a subscriber can send tokens to the grant address by a direct token transfer
  for:
  - action
  - justification
- id: full-gas
  bytecode: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  has: 6020604051602081039080840390855afa
  says: the ecrecover staticcall is given all remaining gas (GAS STATICCALL), not a fixed amount
  for:
  - what
- id: no-1271
  bytecode: '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector, so a subscriber with code is never asked
  for:
  - what
- id: revoke-allowance
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: approve(address,uint256)(bool)
  args:
  - '0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137'
  - 0
  from: '0xFdC32e57Ab2eA3A533684C48b39b5cc6ccedFbe5'
  is: true
  says: a subscriber can revoke the contract's allowance directly, with no signature
  for:
  - justification
- id: relayer-nonce-now
  nonce: '0x970cc8c95c614a7335c1487eb2e16848983d5fe6'
  is: 3275
  says: relayer transaction count at the block
  for:
  - what
- id: relayer-nonce-90d
  nonce: '0x970cc8c95c614a7335c1487eb2e16848983d5fe6'
  is: 3275
  at: 25790999
  says: the relayer sent no transaction in the 90 days to the block, so nothing was executed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-b7a86a16, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: cancelling before migrating protects nothing, since payments stop by themselves once
    the account has real code and the allowance can be revoked directly; it should say a subscriber who wants to
    keep funding the grant after migrating must pay it directly; activity: the relayed path is dormant (relayer
    nonce unchanged in the 90 days to the block, 3 transactions since 2021); the card should state the dormancy
    instead of ''not established'' (the card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified grant subscription contract (Gitcoin label): the relayer pulls a subscriber''s tokens
    to one fixed grant on the subscriber''s ECDSA signature; a subscriber with real code loses relayed payments
    and the signed cancel. Moved to PQ-19, INFORMATIONAL: nothing is locked, the subscriber revokes the allowance
    or pays directly. Reader corrections from the refuter: the action no longer says to cancel first (cancelling
    protects nothing), it says to pay the grant directly; the card now says the relayer sent no transaction in the
    90 days to the block, checked by its nonce.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execution and cancel revert for a signature not from the subscriber; approve(0) and a direct transfer succeed from the subscriber; relayer nonce unchanged in 90 days"
  claims: "4628f3377998cae3cf1ef4834b768e6e4bd66d539ac74b523f953c0429166e41"
related: []
---

## What happens

The relayer pulls a subscriber's tokens to one fixed grant address each period, on the subscriber's signature. The relayer sent no transaction in the 90 days to the block. If the subscriber's account takes real code, payments and the signed cancel stop; an EIP-7702 delegation still works.

## Evidence

- [executeSubscription](https://etherscan.io/address/0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137#code) runs only for the relayer, and pays only when the signature recovers to the subscriber named in the call.
- [cancelSubscription](https://etherscan.io/address/0xb7a86a1683a67caacbfb1435f7e4f97d9b95c137#code) needs both a call from the subscriber and the subscriber's signature.

## Reviewer notes

### Mechanism

Unverified code; functions identified by their selectors (the Gitcoin Grants EIP-1337 subscription interface) and read in a decompiled listing. executeSubscription(from,to,token,amount,period,gasPrice,nonce,sig) requires msg.sender == relayer (0x970cc8c9..., an EOA), checks the fields against the required values (requiredToAddress 0xf608...; the others 0, so any), recovers the EIP-191 hash of getSubscriptionHash with ecrecover, forwarding all gas, and requires the signer to equal from, from != to, the period elapsed, and allowance and balance of from. It then calls token.transferFrom(from, to, amount) and transferFrom(from, relayer, gasPrice). cancelSubscription requires msg.sender == from and the same signature from from, and sets the next valid time to max. Tested by eth_call at the block with a fresh key: a correct signature executes (DAI, amount 0) and cancels; another key's signature reverts both. No ERC-1271 path. Owner functions are changeOwnership and endContract (selfdestruct); no function changes the relayer or the requirements.

### Checks

- Header facts: this address alone, at block 26,438,999; 649 addresses run this code.
- Ruled out: A rated signature-rechecked finding (the old row): nobody acts irrevocably on the signature before it is checked; the grant only receives what each relayed call pays, and the subscriber can cancel without migrating (cancel-ok) or revoke the token allowance, so migrating adds nothing.
- Ruled out: A fixed gas amount: the ecrecover staticcall forwards all remaining gas (full-gas).
- Ruled out: An ERC-1271 path for subscribers with code: neither ERC-1271 magic value is in the code (no-1271).
- Ruled out: A key held by the team: the recovered address is compared with the subscriber named in the call, not with a stored key; the relayer is checked only as msg.sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
