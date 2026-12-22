---
id: monclaim-80b290f2-fixed-signer
format: 2
title: MonClaim claims fail if its fixed signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; no function replaces it, and claimants cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  name: MonClaim
  code: verified
  code_url: https://etherscan.io/address/0x80b290f2e968ad2fcf1cb7a25f7a79814840a964#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: ecdsa
  source: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  file: MonClaim.sol
  line: 46
  has: ecrecover(digest, v, r, s) == signer,
  says: claim requires that the signature recovers to the signer
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  file: MonClaim.sol
  line: 19
  has: address public immutable signer =
  says: the signer is an immutable, which no function can change
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  file: MonClaim.sol
  line: 20
  has: address(0xBf1B0912F22bc74C23Da8bC3A297C7251536c1D5);
  says: the signer's address is written in the code
  for:
  - evidence-1
  - what
- id: sender
  source: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  file: MonClaim.sol
  line: 43
  has: keccak256(abi.encode(CLAIM_HASH_TYPE, msg.sender, amount))
  says: the signed message names the caller, who sends the claim with the signer's signature
  for:
  - justification
  - what
- id: once
  source: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  file: MonClaim.sol
  line: 39
  has: 'require(!claimLog[msg.sender], "MonClaim: claimed");'
  says: each caller claims once
  for:
  - what
- id: pay
  source: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  file: MonClaim.sol
  line: 52
  has: monToken.transfer(msg.sender, amount);
  says: a valid claim transfers the amount of MON to the caller
  for:
  - what
- id: signer
  call: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  fn: signer()(address)
  is: '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  says: the deployed contract checks this signer
  for:
  - evidence-1
- id: embedded
  bytecode: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  has: bf1b0912f22bc74c23da8bc3a297c7251536c1d5
  says: the signer address is part of the runtime code
  for:
  - evidence-1
- id: signercode
  code: '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - evidence-2
- id: counter
  call: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  fn: counter()(uint256)
  is: 979
  says: 979 claims have been paid
  for:
  - evidence-3
  - what
- id: token
  call: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  fn: monToken()(address)
  is: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  says: the token claims pay out
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  fn: symbol()(string)
  is: MON
  says: the token's symbol is MON
  for:
  - evidence-3
- id: bal
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  is: 0
  says: the contract holds no MON at the block
  for:
  - evidence-3
  - what
- id: dry
  call: '0xcacc19c5ca77e06d6578decac80408cc036e0499'
  from: '0x80b290f2e968ad2fcf1cb7a25f7a79814840a964'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: a payout of any positive amount from the contract reverts at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80b290f2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MonClaim pays claims only on a signature recovering to the signer fixed in its code (lines 19-20,
    46); 979 claims made, 0 MON held, so it is dormant until refunded; the admin-only withdraw is the only other
    path out. PQ-17 INFORMATIONAL notice, unfixed third-party per the 2026-12-19 ruling on claims. Refuter agreed.
    Reader correction after the refuter: confirmed changed to candidate, adding the question of who holds the signer
    key and admin role and whose the MON was, since whose and action are empty with no check behind them.'
- who: "reader-195"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable signer in code, ecrecover-only claim by the caller, 979 claims, zero MON balance as read."
  claims: "bea25ed4c8fbc29f96f7eb2cfbc25110c9b535f37053206656eb2ab3fead8116"
related: []
---

## What happens

MonClaim pays MON once to each caller who sends a claim signed by one key fixed in its code. No function replaces that key; if its account takes real code, claims fail. An EIP-7702 delegation keeps working. After 979 claims it holds no MON, so a claim pays again only once someone refills it.

## Evidence

- [claim](https://etherscan.io/address/0x80b290f2e968ad2fcf1cb7a25f7a79814840a964#code) accepts only a signature that recovers to an immutable signer set in the code.
- The [signer key](https://etherscan.io/address/0xbf1b0912f22bc74c23da8bc3a297c7251536c1d5) has no code and has sent no transaction.
- The [MON token](https://etherscan.io/token/0xcacc19c5ca77e06d6578decac80408cc036e0499) balance of the contract is zero, after 979 claims.

## Reviewer notes

### Mechanism

claim(amount, v, r, s) (MonClaim.sol, lines 33-55) rejects a caller that already claimed (line 39), builds an EIP-712 digest of the caller's address and the amount (lines 41-44), and requires that ecrecover of the signature equals the immutable signer 0xBf1B0912F22bc74C23Da8bC3A297C7251536c1D5 (lines 19-20, 45-48). It then marks the caller, increments counter and transfers amount MON to the caller (lines 50-52). The signer is an immutable with an initializer in the code, and the contract has no setter and is not a proxy, so only a new deployment changes it. The claimant sends the transaction and submits the signer's signature, so under the amended EIP-8151 the signer's account would have to vouch inside each claimant's transaction, which claimants cannot make it do. withdraw (lines 57-64) lets the DEFAULT_ADMIN_ROLE holder take the whole MON balance. At the block the contract holds no MON and a transfer of 1 unit from it reverts on balance, so claims of a positive amount revert until someone sends it MON; anyone can do that by a plain token transfer, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: claim compares the raw ecrecover result with the signer and has no other path (lines 45-48).
- Ruled out: a key that is unset or already real code: signer() returns 0xbf1b…c1d5, which has no code and nonce 0 at the block.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards all gas; nothing fails with nobody migrating.
- Ruled out: a signature others relied on (rechecked later): a claimant gives nothing to this contract for the voucher; the claim is a one-way payout checked in the same call.
- Ruled out: a closed path: the MON balance is zero, but any transfer of MON to the contract reopens claims, and no flag or window guards claim.
- Ruled out: who holds DEFAULT_ADMIN_ROLE and the signer key is not read: role holders are only in event logs, so the card names no admin and gives no action.

### Questions

- Who holds the signer key and the admin role, and whose MON the contract paid out: no check shows the key holder or who funded it, so whose and action are left empty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
