---
id: contract-d714d91a-signed-shortcut-lost
format: 2
title: BLACK holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd714d91a169127e11d8fab3665d72e8b7ef9dbe2'
  project: blackhole
  label: 'BLACKHOLE PROTOCOL: BLACK Token'
  code: bytecode
  code_url: https://etherscan.io/address/0xd714d91a169127e11d8fab3665d72e8b7ef9dbe2#code
  proxy_of: '0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e'
  copies: 2
  family: 2b19da0a07755d8618fcb6aeffb71279
  upgradeable: 'yes'
  admin: '0x1be390550ab68c61403bbeebca31fe3a57664286'
value:
  usd: 2859
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - evidence-2
  - what
- id: typehash
  call: '0xd714d91a169127e11d8fab3665d72e8b7ef9dbe2'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the standard EIP-2612 Permit struct
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e'
  has: 5afa158015611974573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906119aa5750886001600160a01b0316816001600160a01b0316145b6119c657
  says: permit calls ecrecover with all gas and requires a non-zero result equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  bytecode: '0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e'
  has: 5b600061084561083e611b2d565b8484611b31565b
  says: approve calls the internal approve routine with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xd714d91a169127e11d8fab3665d72e8b7ef9dbe2'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xd714d91a169127e11d8fab3665d72e8b7ef9dbe2'
  fn: symbol()(string)
  is: BLACK
  says: the token's symbol is BLACK
  for:
  - what
- id: name
  call: '0xd714d91a169127e11d8fab3665d72e8b7ef9dbe2'
  fn: name()(string)
  is: BlackHole.BLACK Governance Token
  says: the token names itself BlackHole's governance token on chain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d714d91a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BLACK governance token behind a proxy (unverified implementation): permit requires a non-zero
    recovered signer equal to the owner, no ERC-1271 or code-size path; approve uses the same internal routine directly:
    migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. A second signed path (the bridge receive
    with signatory quotas) is outside this row and may need its own. Bytecode evidence, a candidate; the refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile and requires signer == owner argument (recover bytecode); approve uses the caller as owner (approve-body); no 1626ba7e or 20c13b0b in the implementation."
  claims: "dcb50508d668461efb2c840b5bb040d9e9a74979788b36a6f9a5b64e05b02d34"
related: []
---

## What happens

The BLACK token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2d38cfb152ea77bec0bea131b4c4105c0f1d0a8e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation is unverified, so this is read from bytecode. permit (selector d505accf) checks the deadline against the block time (0x1869), increments the holder's nonce, hashes the struct with the EIP-2612 Permit typehash (0x18bd) and the domain separator, and calls the ecrecover precompile with all remaining gas (0x1962). It requires the recovered address to be non-zero and equal to the owner argument (0x1982-0x19a9), then calls the internal approve routine (0x1b31). approve (selector 095ea7b3) calls the same routine with the caller as owner (0x0831-0x0844). Neither isValidSignature selector is in the code, so a holder whose account has real code is never asked. Under EIP-8151 the recovery returns no address for such an account and permit reverts; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs to the precompile pass GAS (0x1437 and 0x1962), all remaining gas.
- Ruled out: an unused copy: totalSupply() at this address is 1e26 base units (the cap), and the dossier counts 11 calls in the 90 days to the block.
- Ruled out: a second signed path, left to its own row: the bridge function receive (selector a653d60c) recovers each signatory's signature over the receive typehash (0x10f7, 0x1325, recovery at 0x1437) and spends that signatory's authorisation quota (authQuotaOf, increaseAuthQuota, decreaseAuthQuota). Who sets the quotas was not settled here; it is a separate stored-signer issue, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
