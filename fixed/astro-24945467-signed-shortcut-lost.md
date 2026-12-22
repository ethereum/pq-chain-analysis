---
id: astro-24945467-signed-shortcut-lost
format: 2
title: ASTRO holders whose accounts take real code lose permit and claim
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve and transfer
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  name: ASTRO
  code: verified
  code_url: https://etherscan.io/address/0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e#code
  copies: 1
  admin: '0xe26eb6da3050fb4e8e8792d75e7a0c87ccc783fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell ASTRO holders whose accounts will take real code to use approve and transfer; permit and claim stop
  working for them.
evidence_level: source
checks:
- id: recover-permit
  source: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the typed permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-permit
  source: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  lines:
  - 54
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit sets the allowance only when the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-claim
  source: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  line: 74
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: claim recovers the signer of the same typed permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-claim
  source: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  file: contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  lines:
  - 75
  - 77
  has: _transfer(owner, spender, value);
  says: claim moves the holder's tokens to the spender only when the recovered address is the holder
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  file: contracts/token/ERC20/ERC20.sol
  lines:
  - 131
  - 132
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  file: contracts/token/ERC20/ERC20.sol
  lines:
  - 112
  - 113
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer sends the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-guard
  source: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  file: contracts/ASTRO.sol
  lines:
  - 23
  - 25
  has: whenNotPaused
  says: every token transfer, claim included, stops while the token is paused
  for:
  - what
- id: no-1271
  bytecode: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the token has a supply at this address, so it is in use here
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24945467, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ASTRO: permit and claim accept only an ECDSA signature of the owner, beside approve and transfer;
    not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no
    correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and claim accept only ecrecover equal to the owner (recover-permit, match-permit, recover-claim, match-claim); approve and transfer direct (approve, transfer); not paused (paused)"
  claims: "42ffff46abbec98ebb970648f362d1380b4eb79a1a6e18a984da24d69ac1f3e8"
related: []
---

## What happens

ASTRO sets an allowance or moves tokens on an ECDSA signature of the holder (permit, claim), or when the holder calls approve or transfer. A holder whose account takes real code loses permit and claim, not approve or transfer; an EIP-7702 delegation still works. The token is not paused at the block.

## Evidence

- [permit and claim](https://etherscan.io/address/0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e#code) act only when ECDSA recovers the holder named in the call; the code never asks the holder's account.
- [approve and transfer](https://etherscan.io/address/0x24945467c4bb17ee9fbb97f60b7c078ea3b7552e#code) let the holder set an allowance or send tokens directly, with no signature.

## Reviewer notes

### Mechanism

ASTRO (contracts/ASTRO.sol) inherits a modified ERC20Permit (draft-ERC20Permit.sol). permit (lines 38-57) checks the deadline (0 means none), hashes the EIP-712 Permit with a nonce kept per holder and spender, recovers the signer with ECDSA.recover (line 53), requires it to equal the owner argument (line 54) and sets that allowance. claim (lines 59-78) does the same over the same typed data and nonce (lines 74-75) and then moves the tokens from the holder to the spender with _transfer. ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 170). No ERC-1271 branch exists. approve (ERC20.sol lines 131-134) and transfer (lines 112-115) do the same acts for the caller with no signature. The owner can pause transfers through _beforeTokenTransfer (ASTRO.sol lines 23-29), which stops claim and transfer alike but not permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit and claim have none (draft-ERC20Permit.sol lines 38-78) and the runtime code lacks the isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 170).
- Ruled out: checkPermit (lines 80-102) recovers too, but is a view that changes no state.
- Ruled out: an unused address: the supply minted by the constructor is at this address, which is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
