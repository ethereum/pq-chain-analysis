---
id: contract-8ad830b3-signed-shortcut-lost
format: 2
title: KLSN holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  code: bytecode
  code_url: https://etherscan.io/address/0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  fn: symbol()(string)
  is: KLSN
  says: the token's symbol at the block is KLSN
  for:
  - what
- id: permit-sel
  selector: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve-sel
  selector: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
- id: permit-recover
  bytecode: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  has: 60015afa156103c257
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  bytecode: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  has: 73ffffffffffffffffffffffffffffffffffffffff8451168203610364
  says: the recovered address must equal the permit's owner, else it jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: bad-hand
  bytecode: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  has: 4b656c736f6e2f6261642d68616e64
  says: the revert reason Kelson/bad-hand for a signer that is not the owner
  for:
  - evidence-1
- id: approve
  bytecode: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  has: 335f52600560205260405f208282165f526020528260405f2055
  says: approve stores the amount at allowance[caller][spender] in mapping slot 5, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: tokname
  call: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  fn: name()(string)
  is: Kelson
  says: the token's name is Kelson
  for:
  - what
- id: toksym
  call: '0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e'
  fn: symbol()(string)
  is: KLSN
  says: the token's symbol is KLSN
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ad830b3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate. Refuter agreed; afterwards I added name() and symbol() checks.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode checks and simulated calls: permit recovers through precompile 1 with all gas and requires the named owner, no ERC-1271 selector is present, approve sets the caller's allowance with no signature, and name and symbol read Kelson and KLSN. It stays a candidate on unverified code."
  claims: "0c914908c63103df7e515e5c11e4a3587c7f9560a9ae60ef3552dfd6c404efb2"
related: []
---

## What happens

The Kelson (KLSN) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e#code) recovers the permit signer with ECDSA and reverts with "Kelson/bad-hand" unless it is the owner.
- Its [approve](https://etherscan.io/address/0x8ad830b307b8b9ada1d9e18142fdbc7ab595565e#code) writes the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (0xd505accf) refuses a zero owner (Kelson/no-holder) and a passed deadline (Kelson/permit-stale), increments the owner's nonce, builds the EIP-712 digest with the stored domain separator, and calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL, all remaining gas). It requires the recovered address to equal the owner, else reverts Kelson/bad-hand, then writes allowance[owner][spender] in mapping slot 5. approve (0x095ea7b3) writes allowance[caller][spender] in the same mapping with no other condition. So a holder whose account has real code loses permit and keeps approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the recovery staticcall forwards all remaining gas, so nothing fails at activation without a migration.
- Ruled out: An ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the code.
- Ruled out: A second recovery: the other staticcall (in transfers) goes to the immutable address 0x879e934f5d40ffdacc5ed27fa025dd2d26912d5c with selector 0x354d0b53, not to the precompile; it gates transfers for both paths alike.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
