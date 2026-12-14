---
id: baskettoken-b4869556-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit on this basket token
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; holders keep approve, and an EIP-7702 delegation keeps permit working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb486955681df1baa18227074d7790fb339032b5e'
  name: BasketToken
  code: verified
  code_url: https://etherscan.io/address/0x1f8ffa682d43a8c07dbcfeaf9c6a48ae6cdd76b3#code
  proxy_of: '0x1f8ffa682d43a8c07dbcfeaf9c6a48ae6cdd76b3'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve instead of permit before or after moving an account to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1f8ffa682d43a8c07dbcfeaf9c6a48ae6cdd76b3'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 68
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1f8ffa682d43a8c07dbcfeaf9c6a48ae6cdd76b3'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init
  call: '0xb486955681df1baa18227074d7790fb339032b5e'
  fn: name()(string)
  is: Cove Production_BasketToken_USD
  says: the clone was initialized as a Cove basket token with its own name
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b4869556, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cove BasketToken clone: OpenZeppelin permit is ECDSA only, beside approve for the caller; initialized.
    Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the owner (permit-recover); approve direct (approve); clone initialized (init)"
  claims: "2a5c4ea6af0fd0d560c698752eb1b759f51490fa3920e16e3b574184bd3e994c"
related: []
---

## What happens

This basket token lets a holder approve a spender by a signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x1f8ffa682d43a8c07dbcfeaf9c6a48ae6cdd76b3#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the BasketToken implementation, which inherits OpenZeppelin ERC20PermitUpgradeable 5.1.0. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the EIP-712 message with the owner's nonce, recovers the signer with ECDSA.recover (the ecrecover precompile, ECDSA.sol line 148, all gas forwarded) and reverts unless the signer equals owner, then calls _approve. approve (ERC20Upgradeable.sol, lines 150-154) sets the same allowance for msg.sender. No pause, cap or phase guards permit; only the deadline and the per-owner nonce. initialize sets the name with the prefix Cove; name() at the block returns Cove Production_BasketToken_USD, so this clone was initialized and runs as its own token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable.sol, lines 49-72).
- Ruled out: the permit2 wrapper (BasketToken.sol, lines 1140-1153) forwards a signature to another token's permit or to Permit2; the recovery there belongs to those contracts, not this one.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
