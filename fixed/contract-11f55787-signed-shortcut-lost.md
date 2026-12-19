---
id: contract-11f55787-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  code: bytecode
  code_url: https://etherscan.io/address/0x11f55787b320f7c44f99bc6be0e189c175bd80dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6dd1e15a5fa16943e65b5eb29e2a974bdf239cf2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: selpermit
  selector: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - evidence-1
  - what
- id: selapprove
  selector: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit type
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a STATICCALL to the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: permit
  bytecode: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  has: 896001600160a01b0316816001600160a01b031614610cbc576040516325c0072360e11b81526001600160a01b0380831660048301528b166024820152604401610bb8565b610cc78a8a8a610d1a56
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals owner, then calls the internal
    approve step at 0x0d1a
  for:
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  has: 5f3361050e818585610d1a56
  says: approve calls the same internal approve step at 0x0d1a with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x11f55787b320f7c44f99bc6be0e189c175bd80dd'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11f55787, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''Call approve directly instead of signing a permit'' is addressed to holders, yet the
    action field is for the contract''s team and the card shows it as ''What the team can do''. It should read as
    the other permit notices do: ''Tell holders that permit stops once their account takes real code; a direct approve
    call keeps working.'' Every other part holds. (the card was edited after this answer)'
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit reverts unless ecrecover returns the owner and then
    runs the same approval step approve runs for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter disagreed with the action, which was
    addressed to holders; the reader corrected it to address the team.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ecrecover equals owner then uses the approve step (ecrec, permit); approve passes the caller (approve); no ERC-1271 (no1271)"
  claims: "1c4cff0ab22f812f8966472d8bf3744caba7bee48719646c7596e09336127765"
related: []
---

## What happens

This token sets an allowance when the holder calls approve, or when an ECDSA signature given to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x11f55787b320f7c44f99bc6be0e189c175bd80dd#code) sets a permit allowance only when the ECDSA-recovered address equals the holder named in the call.
- Its [approve](https://etherscan.io/address/0x11f55787b320f7c44f99bc6be0e189c175bd80dd#code) sets the caller's own allowance through the same internal step, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) checks the deadline, increments the holder's nonce, hashes the EIP-2612 Permit struct with the domain separator, and recovers the signer through the ecrecover precompile with all remaining gas. If the recovered address differs from the owner argument it reverts with ERC2612InvalidSigner; otherwise it calls the internal approve step, which writes the allowance and emits Approval. approve (0x095ea7b3) calls the same internal step with the caller as owner. The internal approve step checks only that owner and spender are non-zero; it reads no other flag. Transfers (including transferFrom that spends an allowance) pass a hook that, for callers other than the stored owner, checks a stored time and a stored flag; that hook applies equally to allowances set by permit or approve, so it does not change this notice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A fixed gas amount for the recovery: the call to the precompile forwards all remaining gas (GAS right before STATICCALL).
- Ruled out: A signature checked later after another party relied on it: permit uses the signature in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
