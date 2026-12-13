---
id: contract-1e2fd842-signed-shortcut-lost
format: 2
title: Ethereum Pro holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Holders who move to real code lose permit but keep approve by a direct call; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  code: bytecode
  code_url: https://etherscan.io/address/0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; permit stops working for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  fn: symbol()(string)
  is: ETHPRO
  says: the token's symbol is ETHPRO
  for:
  - what
- id: permitsel
  selector: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: typehash
  bytecode: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit struct
  for:
  - what
- id: ecrec
  bytecode: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  has: 60606084602037602060006080600060015afa
  says: permit copies v, r, s from calldata and calls precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  has: 156000519081151790841415176103f157
  says: permit reverts unless the call succeeded and the recovered address is nonzero and equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  has: 5b60243560043560601b60601c33828260821b607e1c8260821b600e171755
  says: approve stores an allowance keyed by the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  bytecode: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  has: 5b338060601b600f17805460243580821061
  says: 'transfer debits the caller''s own balance: balances belong to their holders'
  for:
  - whose
- id: tokname
  call: '0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7'
  fn: name()(string)
  is: Ethereum Pro
  says: the token's name is Ethereum Pro
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e2fd842, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate on unverified code. Refuter agreed; I added a name() check
    for ''Ethereum Pro''.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode checks: permit hashes the EIP-2612 struct, calls precompile 1 with all gas and reverts unless the result is the named owner; approve stores the caller's allowance with no signature; transfer debits the caller; name and symbol read Ethereum Pro and ETHPRO. It stays a candidate on unverified code."
  claims: "bfc1d2a369cc66399063dc1cb49f75824f92ce24f4b0df0d0186101233a382be"
related: []
---

## What happens

Ethereum Pro (ETHPRO) is a token whose permit sets an allowance when an ECDSA signature recovers to the holder named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7#code) calls the recovery precompile with all remaining gas and reverts unless the result is the owner named in the call.
- [approve](https://etherscan.io/address/0x1e2fd842190e59f36c94bab98f0a9faec6ebb6b7#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

Unverified 1,494-byte hand-written ERC-20 with 12 selectors. permit (0xd505accf, jump 0x230) reverts past the deadline, builds the EIP-712 digest with the EIP-2612 Permit typehash and the owner's nonce, copies v, r, s from calldata and STATICCALLs precompile 0x01 with GAS (all remaining gas). It reverts with InvalidSignature unless the call succeeded, the result is nonzero and it equals the owner taken from calldata 0x04; then it increments the nonce and stores the allowance. approve (0x095ea7b3, jump 0x1e1) stores the allowance for CALLER with no signature. Under EIP-8151 the precompile returns nothing for an owner with real code; memory 0 then still holds the digest, which does not equal a 160-bit owner, so permit reverts for that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is given GAS, all remaining gas (bytes 60015afa at 0x38e).
- Ruled out: an ERC-1271 path for owners with code: the only STATICCALL in the code is the one to precompile 0x01.
- Ruled out: an upgrade or owner path: the code has no DELEGATECALL and its dispatch has only the 12 ERC-20 and permit selectors.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
