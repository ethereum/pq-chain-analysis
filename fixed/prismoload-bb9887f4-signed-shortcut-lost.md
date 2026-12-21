---
id: prismoload-bb9887f4-signed-shortcut-lost
format: 2
title: Prismo Load holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; approve stays open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  name: PrismoLoad
  code: bytecode
  code_url: https://etherscan.io/address/0xbb9887f41f4a3181bc216da0844f880a03901b11#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to set allowances with approve, not permit, once they move their accounts to real code.
evidence_level: executed
checks:
- id: name
  call: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  fn: name()(string)
  is: Prismo Load
  says: the token names itself Prismo Load
  for:
  - name
  - what
- id: permit-ok
  call: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2811c7d4240f7d04b67f4ab3b93a5de02bf9ac3edc67de9924059808f5d8e92b345b8da20a82528e138b9c23eabbf41dda701be24c17434b8a14ad390ec698ef'
  is: 0x
  says: permit accepts a holder's valid ECDSA signature at the block (max deadline, nonce 0)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-call
  call: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001271000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf46db71940ab60b21cde6b7a606d489efc2ca214b2351e7dc0422451e579db4d6fae287b45e16adf4a89d3295ed1e06ecd6cdc8366767f6ce93a723a5ac75d3b'
  override:
    '0x0000000000000000000000000000000000001271':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts_with: '0x4b800e46000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: 'an owner whose code approves every signature through ERC-1271 is refused: permit only compares the ECDSA-recovered
    address'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-sel
  selector: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - what
- id: approve
  call: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder sets an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  fn: pause()
  absent: true
  says: the token has no pause function
  for:
  - what
- id: no-paused
  selector: '0xbb9887f41f4a3181bc216da0844f880a03901b11'
  fn: paused()
  absent: true
  says: the token has no paused flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bb9887f4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Prismo Load (PRL), unverified, judged from calls at the block: permit accepts only the holder''s
    ECDSA signature (a wallet approving every ERC-1271 call is refused), no ERC-1271 path; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (no pause; only mint is role-gated).
    Refuter agreed. After verify_card I dropped one unbacked clause (that the deployer renounced the admin role).'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok passes and no-1271-call reverts ERC2612InvalidSigner for an ERC-1271 owner; approve works directly; no pause/paused selectors, so the card's 'live' state holds"
  claims: "0e9244d18fae8a171f6d63abc37844eebb0e37e6fc4872018e90f0f9fb23cdf4"
related: []
---

## What happens

Prismo Load (PRL) permit sets an allowance from the holder's ECDSA signature; it never asks a wallet through ERC-1271. Permit is live: no pause, only the signer's deadline and nonce. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xbb9887f41f4a3181bc216da0844f880a03901b11#code) accepts a valid ECDSA signature and rejects a wallet contract that approves through ERC-1271.
- [approve](https://etherscan.io/address/0xbb9887f41f4a3181bc216da0844f880a03901b11#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

The code is unverified; it is an OpenZeppelin-style ERC20Permit token with AccessControl (name Prismo Load, symbol PRL, 18 decimals, 1,000 PRL supply). permit (0xd505accf) hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer with ecrecover and reverts ERC2612InvalidSigner (0x4b800e46) when it is not the owner argument. A call at the block with a fresh key's signature, max deadline and nonce 0 succeeds; the same call for an owner whose code answers isValidSignature with 0x1626ba7e reverts ERC2612InvalidSigner, so no ERC-1271 path exists. approve(address,uint256) sets the allowance for msg.sender with no signature. No pause()/paused() selector exists, so the only guards on permit are the deadline and the nonce the signer chooses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: a stub owner returning 0x1626ba7e is refused, and the selector 0x1626ba7e is absent from the code.
- Ruled out: a pause or switch on permit: pause() and paused() selectors are absent.
- Ruled out: a proxy or upgrade: no EIP-1967 implementation, the scanner saw no delegatecall; the tool reads the token as not upgradeable.
- Ruled out: a rated issue: no fixed-gas call or recheck of a held signature; recovery uses ecrecover through a plain staticcall in permit only.
- Ruled out: who holds it: the whole 1,000 PRL supply sits at 0xb6f289768b02db5983e41d2bea04e23e356feba4, a contract with real code; MINTER_ROLE is held by 0xd5f96b7419511025f7a3a2c001f43551d71013a4 and the admin role by 0x755290b23711a7cb550da6377778bd44f467dace, both contracts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
