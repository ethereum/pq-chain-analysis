---
id: digauimplementationv2-394d14d7-signed-shortcut-lost
format: 2
title: DIGau holders whose accounts take real code lose signed delegated transfers
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves to real code, and that holder can still call transfer directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x394d14d78850e516fa5eb88f843ef43196e136b0'
  name: DIGauImplementationV2
  code: verified
  code_url: https://etherscan.io/address/0x29b358f3bf20e6a6ec95d6ba5488639427c31adb#code
  proxy_of: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x867f3fc81f3848bf8e8603aad6202c4343a0b15d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to move DIGau with transfer or approve, not signed delegated
  transfers.
evidence_level: source
checks:
- id: ecdsa
  source: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  file: DIGauImplementationV2.sol
  line: 569
  has: address _from = ecrecover(hash, v, r, s);
  says: the signed transfer takes its sender from an ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  file: DIGauImplementationV2.sol
  line: 578
  has: balances[_from] = balances[_from].sub(value.add(fee));
  says: the recovered holder's own balance is debited
  for:
  - evidence-1
  - what
  - whose
- id: whitelist
  source: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  file: DIGauImplementationV2.sol
  line: 557
  has: require(betaDelegateWhitelist[msg.sender]
  says: only whitelisted delegates can submit a signed transfer
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  file: DIGauImplementationV2.sol
  line: 228
  has: function transfer(address _to, uint256 _value) public whenNotPaused returns (bool) {
  says: a holder moves its own tokens by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  file: DIGauImplementationV2.sol
  line: 286
  has: function approve(address _spender, uint256 _value) public whenNotPaused returns (bool) {
  says: a holder can approve a spender by a direct call
  for:
  - action
- id: paused
  call: '0x394d14d78850e516fa5eb88f843ef43196e136b0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
- id: no1271
  selector: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: whitelister
  call: '0x394d14d78850e516fa5eb88f843ef43196e136b0'
  fn: betaDelegateWhitelister()(address)
  is: '0x2f610e3911574b936cea704354158bf21ba62c3b'
  says: the whitelister is the owner's account
  for:
  - notes
- id: whitelister-live
  nonce: '0x2f610e3911574b936cea704354158bf21ba62c3b'
  min: 8500
  says: the whitelister has sent transactions
  for:
  - notes
- id: setwl
  source: '0x29b358f3bf20e6a6ec95d6ba5488639427c31adb'
  file: DIGauImplementationV2.sol
  line: 647
  has: function whitelistBetaDelegate(address _addr) public onlyBetaDelegateWhitelister {
  says: the whitelister adds delegates
  for:
  - notes
- id: domain
  call: '0x394d14d78850e516fa5eb88f843ef43196e136b0'
  fn: EIP712_DOMAIN_HASH()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the domain hash is unset on the proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-394d14d7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DIGau proxy: a whitelisted delegate can move a holder''s tokens with the holder''s ECDSA signature
    (betaDelegatedTransfer); a holder with real code loses that path but keeps transfer and approve. Which delegates
    are whitelisted needs logs, so whether it is in use is open; the whitelister is a live account, so the path
    is not closed. INFORMATIONAL PQ-19, candidate. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _betaDelegatedTransfer recovers the holder by ecrecover (line 569) and debits it (578) for whitelisted delegates (557); transfer (228) remains; node: not paused, no 1271, whitelister live"
  claims: "74cb6951311b54f48fcbb2d1fdcdda4c2b84b205d3815fd8219fdf2a1f87727f"
related: []
---

## What happens

DIGau lets a whitelisted delegate move a holder's tokens on the holder's ECDSA signature; a direct transfer does the same. A holder whose account takes real code loses the signed path and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [betaDelegatedTransfer](https://etherscan.io/address/0x29b358f3bf20e6a6ec95d6ba5488639427c31adb#code) recovers the holder with ecrecover and debits that holder; only whitelisted delegates may call it.
- [transfer](https://etherscan.io/address/0x29b358f3bf20e6a6ec95d6ba5488639427c31adb#code) moves the caller's own tokens with no signature; the token is not paused.

## Reviewer notes

### Mechanism

The proxy runs DIGauImplementationV2. betaDelegatedTransfer and betaDelegatedTransferBatch call _betaDelegatedTransfer (lines 554-588): the caller must be a whitelisted delegate (line 557), the token not paused, the deadline not passed; the EIP-712 hash of (to, value, fee, seq, deadline) is recovered with ecrecover (line 569), the recovered address must hold value+fee and match its seq (line 575), and its balance is debited (line 578), the fee going to the delegate. There is no ERC-1271 path. transfer (line 228) and approve/transferFrom move the same tokens with no signature. At the block: not paused; owner, betaDelegateWhitelister, supplyController and assetProtectionRole are all 0x2f61...2c3b, an account with no code and 8,500 transactions, which can whitelist delegates (line 647). EIP712_DOMAIN_HASH reads zero on the proxy (initializeDomainSeparator, line 198, was not run there); the signed path still computes its hash with that value. Total supply is 3,000,000,000 DIGau; the proxy itself holds no priced value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation has no isValidSignature selector, and _betaDelegatedTransfer has only ecrecover (line 569).
- Ruled out: a lock: transfer (line 228) moves a holder's own tokens without a signature, so nothing is locked for a migrated holder.
- Ruled out: a break with nobody migrating: ecrecover is a plain Solidity call that forwards all gas, so no fixed gas amount is involved.
- Ruled out: a closed path: the token is not paused and the whitelister is a live account that can whitelist delegates at any time.

### Questions

- Which addresses are whitelisted delegates at block 26,438,999 (BetaDelegateWhitelisted and BetaDelegateUnwhitelisted logs of 0x394d14d78850e516fa5eb88f843ef43196e136b0), and has any BetaDelegatedTransfer been emitted? This says whether the signed path is in use or dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
