---
id: contract-5ca107ff-signed-shortcut-lost
format: 2
title: Zora USDC token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost for an account with real code; approve() by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  code: bytecode
  code_url: https://etherscan.io/address/0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14#code
  copies: 2
  family: 46b71b8759d9d13f9bac2029468d4924
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve spenders by a direct approve() call instead of permit once your account has real code.'
evidence_level: bytecode
checks:
- id: name
  call: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  fn: name()(string)
  args: []
  is: Zora USDC
  says: the token calls itself Zora USDC
  for:
  - what
- id: typehash
  call: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  fn: PERMIT_TYPEHASH()(bytes32)
  args: []
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit type hash is the EIP-2612 Permit(owner,spender,value,nonce,deadline)
  for:
  - what
- id: recover-owner
  bytecode: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  has: 1614158015610ab857508073ffffffffffffffffffffffffffffffffffffffff168973ffffffffffffffffffffffffffffffffffffffff1614
  says: after the ecrecover call the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-path
  bytecode: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  has: 610efb8787878787878761082d565b610f06878787610f97
  says: permit runs the signature check and then the internal approve that sets the allowance
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  has: 6000610447338484610f97
  says: approve() calls the same internal approve with the caller as owner, without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shift
  bytecode: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5ca107ff, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. The unverified Zora USDC
    wrapper token accepts an ECDSA-signed permit whose recovered address must equal the owner, with no ERC-1271
    path; a direct approve reaches the same allowance code, so only the signed path is lost. Its supply is 0 at
    the block and it holds none of its underlying, so the old value does not hold and whose is left empty; anyone
    who deposits the underlying can mint, so the path is open. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover must equal owner then _approve 0xf97, approve() reaches the same 0xf97 with CALLER, and 0x1626ba7e is absent: bytecode checks pass on the node"
  claims: "88dbc68c4dc7f322f998bfddd4ed3a0d09a1ab460f1a9b1a1e99c56070c2d98c"
- who: "skylenet:T-01a2633e-06a3-75ad-983c-ed17f7faef1c, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's recovered address must equal the owner then the shared _approve runs, approve() reaches the same code with CALLER, and the bytecode holds no ERC-1271 selector literal or shifted"
  claims: "938b9ddc8be77ab74933116c1d511bb7abbf257309df1674777bcf9bd7d40f43"
related: []
---

## What happens

This Zora USDC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve() call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The token has no supply at this block.

## Evidence

- [permit](https://etherscan.io/address/0x5ca107ffd260ce74d39e915c70c3ee703cf7ec14#code) recovers the signer with ECDSA, requires it to be the owner, then sets the allowance; there is no ERC-1271 path.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf) jumps to an internal check (also exposed as selector 0x2997f119) that requires the deadline to be zero or in the future, the owner non-zero and the value above zero, builds the EIP-2612 digest with PERMIT_TYPEHASH 0x6e71edae... and a per-owner nonce in slot 7, calls the ecrecover precompile with all gas, and requires the result to be non-zero and equal to the owner. permit then calls the same internal _approve (offset 0xf97) that approve() calls with CALLER as the owner. The code has no ERC-1271 selector, so an owner with real code has no signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code, literal or built by a shift.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards GAS.
- Ruled out: a proxy or upgrade: the scaffold found no proxy slot, no DELEGATECALL and no upgrade selector; the card is about this address alone.
- Ruled out: funds at stake: totalSupply is 0, and the contract holds no ETH and none of the token at usdcAddress() at this block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: added the shifted-form absence check beside the selector check (the OpenZeppelin 5.x compiled form that
  a selector scan misses); both re-ran clean at the block (task #1649).
