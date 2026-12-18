---
id: stolas-ab4c5bb0-signed-shortcut-lost
format: 2
title: stOLAS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  name: stOLAS
  code: verified
  code_url: https://etherscan.io/address/0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: permit-body
  source: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: deadline
  source: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's first guard is the deadline the signer chose
  for:
  - what
- id: nonce
  source: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 143
  has: nonces[owner]++,
  says: the signed digest consumes the holder's nonce
  for:
  - what
- id: recover
  source: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: set
  source: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets an allowance over the holder's own shares
  for:
  - whose
- id: approve-body
  source: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  fn: symbol()(string)
  is: stOLAS
  says: the token's symbol is stOLAS
  for:
  - what
- id: supply
  call: '0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b'
  fn: totalSupply()(uint256)
  is: '3798175522843946610307084'
  says: 'holders have about 3.8 million stOLAS shares at this address: it is in use'
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ab4c5bb0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: stOLAS in use (3,798,175.52 shares): permit takes only an ECDSA signature, with no ERC-1271 path
    and no pause; approve still works directly. Confirmed INFORMATIONAL PQ-19, live. whose users: it holds 3,513,280.9
    OLAS backing holders'' shares. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solmate permit (ERC20.sol:116-156) recovers with ecrecover and requires owner, no 1271 or pause, approve (line 68) remains; stOLAS.sol overrides neither; path stated live"
  claims: "18a4ca7fe6e1edbb26adfe15d974162e4baca63369bf87e5345b3dff8ea15cd4"
related: []
---

## What happens

The stOLAS token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit is live: no pause, only the signer's own deadline and nonce. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xab4c5bb0797ca25e93a4af2e8fecd7fcac0f2c9b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

stOLAS inherits solmate's ERC20. permit (ERC20.sol, line 116) requires the deadline (line 125), recovers the signer with ecrecover over the EIP-712 digest that consumes nonces[owner] (lines 130-152), requires the recovered address to be nonzero and equal to the holder (line 154), then sets the holder's allowance (line 156). approve (line 68) sets the caller's own allowance. stOLAS.sol overrides neither. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and permit has no such branch (lines 116-160).
- Ruled out: a pause or owner switch on permit: no pause() or paused() selector; stOLAS.sol adds no guard to permit.
- Ruled out: not in use: totalSupply() is about 3.8 million shares at the block and the treasury and depository are set.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover, so nothing breaks under EIP-8151 with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
