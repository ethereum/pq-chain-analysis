---
id: contract-1fc93ee8-signed-shortcut-lost
format: 2
title: Squeek holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only gasless permit approvals stop for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  code: bytecode
  code_url: https://etherscan.io/address/0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6f8a0a77695a9dcda1589e2a86e9c3d1abb24ca'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b0fbe1609fd8d9cf3228ce5880c2480ebd76660df94bf60f73a809d29987f139b685d04e23b08dd3a118493a9e7a702abac99c77d97788ec46429849913079dd1'
  is: 0x
  says: permit succeeds for a permit that the key of 0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c signed for its own
    address
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-bad
  call: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b0fbe1609fd8d9cf3228ce5880c2480ebd76660df94bf60f73a809d29987f139b685d04e23b08dd3a118493a9e7a702abac99c77d97788ec46429849913079dd1'
  reverts_with: '0x4b800e4600000000000000000000000062332d175e3c91277adcc6360694974680ba82a2000000000000000000000000000000000000000000000000000000000000dead'
  says: permit compares the recovered address with the owner and reverts with ERC2612InvalidSigner when they differ
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  has: 855afa158015612402
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - what
- id: no-1271
  selector: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - action
  - evidence-2
  - what
- id: approve-direct
  call: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: true
  says: a holder can set an allowance by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  fn: totalSupply()(uint256)
  is: '210000000000000000000000000'
  says: 210 million SQK are in circulation, held by the token's holders
  for:
  - whose
- id: name
  call: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  fn: name()(string)
  is: Squeek
  says: the token's on-chain name is Squeek
  for:
  - what
- id: symbol
  call: '0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc'
  fn: symbol()(string)
  is: SQK
  says: the token's symbol is SQK
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1fc93ee8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Squeek (SQK) token, unverified: permit checks an ECDSA signature against the holder (a throwaway-key
    permit passes, the same signature for another owner reverts with ERC2612InvalidSigner), with no ERC-1271 path;
    a holder whose account takes real code loses permit, while a direct approve works. Re-rated LOW to INFORMATIONAL
    PQ-19; a candidate on bytecode evidence. Refuter agreed; correction: added the refuter''s name and symbol calls
    to back the token''s name, which no author check backed.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: a throwaway-key permit succeeds and the same signature for another owner reverts with ERC2612InvalidSigner, no ERC-1271 selector, direct approve works, name and symbol read Squeek/SQK. Candidate on bytecode; INFORMATIONAL PQ-19 fits."
  claims: "385eeea6ea3e9aa4732201f3371eff1e0f505cd73b9e14249d6010a4d27c14a2"
related: []
---

## What happens

The Squeek (SQK) token lets a holder grant an allowance with a permit signature that it checks with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- The [token's code](https://etherscan.io/address/0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc#code) accepts a permit signed by the holder and reverts with ERC2612InvalidSigner when the signer is another address.
- The [same code](https://etherscan.io/address/0x1fc93ee8f8d9f4476792fe8dfa7a05ad57983fcc#code) has a direct approve and no ERC-1271 call for holders with code.

## Reviewer notes

### Mechanism

Unverified bytecode with OpenZeppelin-style ERC20Permit selectors (permit, nonces, DOMAIN_SEPARATOR, eip712Domain) and the Permit typehash. permit builds the EIP-712 digest, recovers the signer through the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x23f2) and reverts with ERC2612InvalidSigner(recovered, owner) when they differ. A permit signed by a fresh key for its own address succeeds in a call at the block; the same signature with another owner reverts with that error. There is no isValidSignature path, so a holder whose account takes real code gets no allowance by signature under EIP-8151; approve(address,uint256) called by the holder still sets the allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS then STATICCALL).
- Ruled out: the direct path being missing: approve called from the holder's own address returns true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
