---
id: contract-67644fc1-signed-shortcut-lost
format: 2
title: Digital Shield token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  code: bytecode
  code_url: https://etherscan.io/address/0x67644fc14208659b755870f19b7f58bf3ebd5cca#code
  copies: 5
  family: a9c898ce75c762cc9793f361178f28ba
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  fn: name()(string)
  is: Digital Shield v1.3
  says: the token's on-chain name is Digital Shield v1.3
  for:
  - what
- id: permit-sel
  selector: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  has: 60015afa156102d157
  says: permit staticcalls the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-msg
  bytecode: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  has: 534849454c443a207369676e6572
  says: 'the code holds the revert reason SHIELD: signer'
  for:
  - evidence-1
- id: good-permit
  call: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c9d98ee062e2ce3fbc9effe9bfda3217674b8fec777da478975f13b6bd69cc88900b4cf8e5d261581e6a817e7f601311e66db70751aec52d1f378cc80bb643839'
  is: 0x
  says: a permit signed with ECDSA by the holder's own key is accepted
  for:
  - evidence-1
  - what
- id: bad-signer
  call: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c9d98ee062e2ce3fbc9effe9bfda3217674b8fec777da478975f13b6bd69cc88900b4cf8e5d261581e6a817e7f601311e66db70751aec52d1f378cc80bb643839'
  reverts_with: 'SHIELD: signer'
  says: 'the same signature for another holder is refused: the recovered address must equal the holder'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271-legacy
  bytecode: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271oz
  bytecode: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-2
  - what
- id: approve
  call: '0x67644fc14208659b755870f19b7f58bf3ebd5cca'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67644fc1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Digital Shield (SHIELD) token: permit recovers with all gas and requires a non-zero
    signer equal to the owner, else reverts SHIELD: signer; no ERC-1271 path; approve works directly. PQ-19 migration
    notice, INFORMATIONAL (was LOW), bytecode evidence, so a candidate. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside direct approve, a PQ-19 INFORMATIONAL notice from bytecode"
  claims: "9cedd6ed4b373518046286c4634918ca6beb62dd69cd470c95db626d77d9038b"
related: []
---

## What happens

The Digital Shield token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts only a signature that recovers to the holder, with no ERC-1271 path, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's unverified code](https://etherscan.io/address/0x67644fc14208659b755870f19b7f58bf3ebd5cca#code) recovers the permit signer and reverts with "SHIELD: signer" unless it is the holder.
- The [code](https://etherscan.io/address/0x67644fc14208659b755870f19b7f58bf3ebd5cca#code) has no ERC-1271 call; approve takes no signature.

## Reviewer notes

### Mechanism

Unverified ERC-20 (name Digital Shield v1.3, symbol SHIELD, 21,000,000 supply). permit (selector 0xd505accf) checks the deadline (else 'SHIELD: deadline'), bumps the owner's nonce, builds the EIP-712 Permit digest with the stored domain separator and staticcalls the ecrecover precompile (address 1) forwarding all gas. The recovered address must be nonzero and equal the owner argument, else it reverts 'SHIELD: signer'; then it writes the allowance through the same internal approve as approve(). A permit signed by key 1 for its own address succeeds in an eth_call at the block; the same signature with another owner reverts 'SHIELD: signer'. approve (0x095ea7b3) sets the caller's own allowance with no signature and no external call. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e, 0x20c13b0b nor the shifted 0x0b135d3f.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: another signed function: the only staticcall to address 1 is in permit; the two other staticcalls (in transfer and transferFrom) go to the address stored in slot 6 (0x456274c0a3033efb4618c8fc0593fba13c813401), not to the precompile.
- Ruled out: a proxy or upgrade path: no delegatecall in the code, and the scaffold found no proxy; the 4 other addresses with this code are their own rows.
- Ruled out: whose: who holds the 21,000,000 supply needs transfer logs, which this review cannot read, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
