---
id: contract-007e6768-signed-shortcut-lost
format: 2
title: Few wrapped DAI holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  code: bytecode
  code_url: https://etherscan.io/address/0x007e676887a88dec28d83ca767ffea8052fc1422#code
  copies: 4
  family: 2fad1f16cb9a555bc1bd66e142d5ca12
  upgradeable: 'no'
  admin: '0xee8967fa3edccf6fca80c7453a1f5f3a7e8505ec'
value:
  usd: 527
  whose: users
  basis: held
activity:
  txs_90d: 239
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  has: 5afa158015610c76573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590610cac5750886001600160a01b0316816001600160a01b0316145b610cf657
  says: the recovery gets all remaining gas, and the recovered address must be non-zero and equal to the owner argument,
    else it jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: permit-str
  bytecode: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  has: 4665773a20494e56414c49445f5349474e4154555245
  says: 'the revert reason after the comparison is ''Few: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000beef'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Few: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the holder is refused with the signature error
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-call
  call: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any address can approve a spender by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: underlying
  call: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  fn: token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the wrapped token is DAI
  for:
  - evidence-3
- id: dai-held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x007e676887a88dec28d83ca767ffea8052fc1422'
  is: '527594017114685888866'
  says: the DAI the token holds
  for:
  - evidence-3
  - whose
- id: supply
  call: '0x007e676887a88dec28d83ca767ffea8052fc1422'
  fn: totalSupply()(uint256)
  is: '527594017114685888866'
  says: the wrapped supply equals the DAI held, so the DAI backs the holders' tokens
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-007e6768, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Few Wrapped DAI (unverified code, read from the bytecode): permit forwards all remaining gas
    to the recovery and reverts ''Few: INVALID_SIGNATURE'' unless it returns the owner, with no ERC-1271 path, and
    approve is a direct call. A holder whose account takes real code loses only permit: a migration notice (PQ-19),
    re-rated from the old LOW to INFORMATIONAL. In use: 239 transactions in 90 days; the 527 DAI held back its supply
    (users). Three other addresses run this code (family 2fad1f16); the dossier does not name them, so no rows were
    added. A candidate: unverified code. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder by ECDSA (an eth_call with a holder-signed permit passes, a bad one reverts INVALID_SIGNATURE) and approve stays open by direct call, as PQ-19 says"
  claims: "97d3c91cd83e7ea7c31d823f13c7c48a94f8b67709d7b874790a303b0ef3d636"
related: []
---

## What happens

This wrapped DAI token lets a holder approve a spender by signing a permit, which it checks with ECDSA against the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x007e676887a88dec28d83ca767ffea8052fc1422#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0x007e676887a88dec28d83ca767ffea8052fc1422#code) is a direct call any holder can make without a signature.
- It holds [DAI](https://etherscan.io/token/0x6b175474e89094c44da98b954eedeac495271d0f?a=0x007e676887a88dec28d83ca767ffea8052fc1422) equal to its whole wrapped supply, which belongs to its holders.

## Reviewer notes

### Mechanism

Unverified code (solc 0.6.6), read from the bytecode. permit (0xd505accf) builds the EIP-2612 digest with PERMIT_TYPEHASH 0x6e71edae... and DOMAIN_SEPARATOR, calls the ecrecover precompile with all remaining gas (GAS then STATICCALL at offset 0xc64), then requires the recovered address to be non-zero and equal to the owner argument, else reverts with 'Few: INVALID_SIGNATURE'; on success it sets the allowance. It is the code's only recovery. approve (0x095ea7b3) sets the caller's allowance with no signature. token() is DAI; DAI held equals totalSupply exactly, so the DAI backs holders' wrapped tokens (wrap/unwrap/wrapTo/unwrapTo move it). mint and burn are gated by a minter or burner role ('CoreRef: Caller is not a minter'), not by a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has one STATICCALL of the recovery's shape and no isValidSignature selector (0x1626ba7e absent from its selectors).
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), no constant.
- Ruled out: a closed path: permit runs at the block (a bad signature reverts with the signature error, not a pause or expiry), and the token is called (239 transactions in the 90 days to the block, per the study's data).
- Ruled out: another signed act: mint and burn need a role held by an address, not a signature; wrap and unwrap are direct calls.
- Ruled out: copies: the study counts 3 more addresses running this code; the dossier lists none, and their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
