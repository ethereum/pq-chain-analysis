---
id: contract-3787b809-signed-shortcut-lost
format: 2
title: Algola Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: A holder moving its account to real code loses only permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  code: bytecode
  code_url: https://etherscan.io/address/0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe#code
  copies: 3
  family: 2f9bc150e836181ac8f7e7ee02fc0f21
  upgradeable: 'no'
  admin: '0xddd88727c2b5f37497232ab5906e9d6edde62072'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders by a direct call once their accounts take real code; permit will refuse
  them.
evidence_level: bytecode
checks:
- id: name
  call: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  fn: symbol()(string)
  is: ALO
  says: the token's symbol is ALO
  for:
  - what
- id: permit
  selector: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  fn: approve(address,uint256)
  says: the code has approve, which a holder calls directly
  for:
  - action
  - justification
  - what
- id: ecdsa-error
  bytecode: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  has: f645eedf
  says: the code holds the ECDSAInvalidSignature error of OpenZeppelin's ECDSA recovery
  for:
  - what
- id: invalid-signer
  bytecode: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error that permit reverts with when the recovered address is not
    the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-pause
  selector: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3787b809, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3b7c628378345820bc057cf84ad490ef09c49d34e84f26f09524cb383796268f"
related: []
---

## What happens

Algola Token (ALO) lets a holder approve a spender by a direct call or by an ECDSA-signed permit. Permit needs the recovered address to be the holder and never asks the account, so it refuses holders whose accounts take real code; EIP-7702 delegations still work. Permit is live: there is no pause.

## Evidence

- The [unverified code](https://etherscan.io/address/0x3787b80907ff66e5f9d4c34a3c6ade9328407ebe#code) has permit, reverts with ERC2612InvalidSigner on a wrong signer, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

The runtime code is an OpenZeppelin v5 style ERC20 with ERC20Permit, Ownable2Step and metadata setters (decompiled reading). permit(owner, spender, value, deadline, v, r, s) checks the deadline (ERC2612ExpiredSignature), increments nonces[owner], builds the EIP-712 digest with a cached domain separator, recovers the signer with OpenZeppelin ECDSA (ECDSAInvalidSignature, ECDSAInvalidSignatureLength, ECDSAInvalidSignatureS errors) through the ecrecover precompile, and reverts with ERC2612InvalidSigner unless the recovered address equals owner; then it sets the allowance. There is no ERC-1271 fallback. approve(spender, value) sets the caller's allowance without a signature. The owner functions only set metadata and socials URIs and transfer ownership; there is no mint, pause or upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a pause or switch that makes permit dormant: pause() and paused() selectors are absent; permit's only guards are the deadline and the signature.
- Ruled out: an upgrade path: the address is not a proxy and the code has no upgrade function (decompiled reading); the scaffold reads it as not upgradeable.
- Ruled out: a fixed gas amount for the recovery: the code forwards the remaining gas to the precompile (GAS before STATICCALL, decompiled reading), so no rated gas finding applies.
- Ruled out: copies: two other addresses run the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
