---
id: ownbitmultisigproxy-4ea9872d-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks its funds if both owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move their accounts to real code, and the owners can move the funds
  to a new wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ea9872da75e204182a5011d347374ab3e50b96e'
  name: OwnbitMultiSigProxy
  project: ownbit
  code: verified
  code_url: https://etherscan.io/address/0x4ea9872da75e204182a5011d347374ab3e50b96e#code
  copies: 16
  family: 0a0deb27b81ede8bbf34748ea86200eb
value:
  usd: 65183
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: funds-locked
action: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.
evidence_level: executed
checks:
- id: ecdsa
  source: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  file: OwnbitMultiSigImplementation.sol
  line: 159
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 175
  - 179
  has: if (ownerActiveTimeMap[addrs[i]] == 0) {
  says: every recovered address must be an owner
  for:
  - evidence-1
  - what
- id: minreq
  source: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  file: OwnbitMultiSigImplementation.sol
  line: 154
  has: require(vs.length >= getRequiredWithoutInactive());
  says: a spend needs at least the required count of signatures, lowered for inactive owners
  for:
  - evidence-1
  - what
- id: inactive-rule
  source: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 128
  - 146
  has: if (ownerActiveTimeMap[owners[i]] + MAX_INACTIVE_TIME >= block.timestamp) {
  says: owners inactive past the limit stop counting toward the required number, which never drops below one
  for:
  - what
- id: inactive
  source: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  file: OwnbitMultiSigImplementation.sol
  line: 37
  has: uint constant public MAX_INACTIVE_TIME = 416 days;
  says: the inactivity limit is 416 days
  for:
  - what
- id: init-once
  source: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 53
  - 64
  has: require(owners.length == 0, "Already initialized");
  says: initialize sets owners and threshold and refuses once owners exist
  for:
  - what
- id: spendcall
  source: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 110
  - 119
  has: '(bool sent,) = destination.call{value: value}(data);'
  says: a signed spend can send any value or token call to any other address
  for:
  - action
  - justification
- id: const-impl
  source: '0x4ea9872da75e204182a5011d347374ab3e50b96e'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x89e816865646d5a88a8F38518a3964a6C31ae5F4;
  says: the proxy's implementation is a constant
  for:
  - what
- id: owners
  call: '0x4ea9872da75e204182a5011d347374ab3e50b96e'
  fn: getOwners()(address[])
  is:
  - '0x4de8b15eda0534d3a8058c58eb8a0129cc37c08d'
  - '0xde0b2ee7a3b242e818ebf523fa3a9f7d24758ccc'
  says: the wallet has two owners
  for:
  - action
  - evidence-3
  - what
  - whose
- id: required-call
  call: '0x4ea9872da75e204182a5011d347374ab3e50b96e'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - what
- id: code1
  code: '0x4de8b15eda0534d3a8058c58eb8a0129cc37c08d'
  is: empty
  says: the first owner has no code
  for:
  - evidence-3
- id: code2
  code: '0xde0b2ee7a3b242e818ebf523fa3a9f7d24758ccc'
  is: empty
  says: the second owner has no code
  for:
  - evidence-3
- id: no-add
  selector: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  fn: addOwner(address)
  absent: true
  says: there is no addOwner function
  for:
  - what
- id: no-remove
  selector: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  fn: removeOwner(address)
  absent: true
  says: there is no removeOwner function
  for:
  - what
- id: no-replace
  selector: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  fn: replaceOwner(address,address)
  absent: true
  says: there is no replaceOwner function
  for:
  - what
- id: no-change
  selector: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  fn: changeRequirement(uint256)
  absent: true
  says: there is no changeRequirement function
  for:
  - what
- id: no-1271
  selector: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: replay-tx
  tx: '0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423'
  to: '0x41f8c7151af6bde5d3195eb1677a96ea6c6db8e0'
  ok: true
  says: the replayed spend is a direct call to a copy of this wallet
  for:
  - evidence-2
- id: copy-impl
  call: '0x41f8c7151af6bde5d3195eb1677a96ea6c6db8e0'
  fn: implementation()(address)
  is: '0x89e816865646d5a88a8f38518a3964a6c31ae5f4'
  says: that copy runs the same implementation
  for:
  - evidence-2
- id: replay-code
  replay: '0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423'
  run: eip8151_signer_code
  ok: false
  says: the real spend reverts under EIP-8151 when the signer has real code
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423'
  run: eip8151_signer_delegated
  ok: true
  says: the same spend passes when the signer has an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423'
  run: eip8151
  ok: true
  says: the same spend passes under EIP-8151 when nobody migrates
  for:
  - evidence-2
  - justification
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ea9872da75e204182a5011d347374ab3e50b96e'
  is: 54196581020
  says: the wallet holds 54,196.58 USDT
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ea9872da75e204182a5011d347374ab3e50b96e'
  is: 10834510000
  says: the wallet holds 10,834.51 USDC
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4ea9872d, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit 2-of-2 multisig proxy on a newer implementation (0x89e8, from Sourcify) with an inactivity
    rule: if one owner moves to real code the other can spend alone after 416 days of that owner''s inactivity;
    it locks for good only if both owners take real code. Holds 54,197 USDT and 10,835 USDC. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from both owners, set once at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts): the other spends alone only after 416 days of its inactivity; both lock the funds.

## Evidence

- [_validSignature](https://etherscan.io/address/0x89e816865646d5a88a8f38518a3964a6c31ae5f4#code) recovers each signature with ecrecover and needs distinct owners, two while both are active.
- [A real spend](https://etherscan.io/tx/0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423) on a copy of this wallet reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0x4ea9872da75e204182a5011d347374ab3e50b96e) holds 54,196.58 USDT and 10,834.51 USDC; neither owner has code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5); its constructor calls initialize, which refuses once owners are set (line 54) and is the only writer of owners and required. spend (110-119) refuses itself as destination, then _validSignature (150-168) needs at least getRequiredWithoutInactive() signatures, recovers each with ecrecover (line 159) and _distinctOwners (171-188) requires distinct owners. getRequiredWithoutInactive (128-146) lowers the count to the number of owners active within 416 days, but never below one. active() (123-126) lets an owner refresh its own timestamp as caller, but no caller path approves a spend. Under EIP-8151 ecrecover returns nothing for an owner with real code: with one such owner the other can spend alone once that owner has been inactive 416 days; with both, no valid signature exists and nothing can leave.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _validSignature and _distinctOwners have none (lines 150-188), and the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent; initialize refuses once owners are set (line 54).
- Ruled out: an upgrade: the proxy's implementation is a constant (line 5).
- Ruled out: an owner approving as caller: active() only refreshes the owner's timestamp; spend always needs signatures, and the latest spends were sent by 0xeb06b19dfb0150ac6f121a10dfe8339de5dba90e, not an owner (both owners have nonce 0).
- Ruled out: breaks under the change alone: the real spend replayed under EIP-8151 with no migration succeeds.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 159).
- Ruled out: that this card speaks for the other 15 addresses running this proxy: each has its own owners and holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
