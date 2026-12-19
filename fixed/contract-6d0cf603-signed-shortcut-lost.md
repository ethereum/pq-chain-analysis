---
id: contract-6d0cf603-signed-shortcut-lost
format: 2
title: stC2H6 holders whose accounts take real code lose permit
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
  address: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  code: bytecode
  code_url: https://etherscan.io/address/0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - justification
  - what
- id: approve-fn
  selector: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - what
- id: match
  bytecode: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  has: 6001600160a01b038116158015906107995750876001600160a01b0316816001600160a01b031614
  says: after the recovery the code requires the recovered address to be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer-text
  bytecode: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: the revert text INVALID_SIGNER follows the comparison
  for:
  - evidence-1
- id: bad-sig
  call: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature does not recover the owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an account through the legacy ERC-1271
  for:
  - what
- id: symbol
  call: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: symbol()(string)
  is: stC2H6
  says: the token's symbol is stC2H6
  for:
  - what
- id: supply
  call: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: totalSupply()(uint256)
  is: 76121815667
  says: the token has a supply at this address
  for:
  - whose
- id: underlying
  call: '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  fn: underlying()(address)
  is: '0x6ad9a31f02f1e790ff85584ea3c3d0001e45cd64'
  says: the token wraps 0x6ad9…cd64
  for:
  - what
  - whose
- id: underlying-name
  call: '0x6ad9a31f02f1e790ff85584ea3c3d0001e45cd64'
  fn: symbol()(string)
  is: C2H6
  says: the wrapped token's symbol is C2H6
  for:
  - what
- id: held
  call: '0x6ad9a31f02f1e790ff85584ea3c3d0001e45cd64'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61'
  is: 76121815667
  says: the wrapper holds C2H6 equal to its own supply, the holders' deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d0cf603, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Staked Ethane wrapper (stC2H6), Solmate-style permit: recovered signer must be non-zero
    and the owner, else INVALID_SIGNER; no ERC-1271 path; approve works directly. Its C2H6 balance equals its supply,
    the holders'' deposits. PQ-19 migration notice, INFORMATIONAL (was LOW), bytecode evidence, so a candidate.
    Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside direct approve, a PQ-19 INFORMATIONAL notice from bytecode"
  claims: "6e943fb85af315ccc37296ce3c7d838b54b93eb6e74117b62f064f7263445eec"
related: []
---

## What happens

The stC2H6 token wraps Ethane (C2H6) and lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61#code) requires the recovered signer to equal the owner, else it reverts with INVALID_SIGNER.
- [approve](https://etherscan.io/address/0x6d0cf60305a1f97538b57e91b6e102ca8a1c4d61#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from the bytecode. permit (0xd505accf) reverts with PERMIT_DEADLINE_EXPIRED past the deadline, builds the EIP-712 digest, and calls the ecrecover precompile forwarding all gas (GAS before STATICCALL). It then requires the recovered address to be non-zero and equal to the owner argument, else it reverts with INVALID_SIGNER (the same shape and strings as Solmate's ERC20 permit). A call with a made-up signature reverts with INVALID_SIGNER at the block. approve (0x095ea7b3) is beside it and returns true for any caller with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The token is a wrapper: underlying() returns Ethane (C2H6), and the wrapper holds C2H6 equal to its own total supply, which backs the holders' wrapped tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount to the precompile: the only call of the recovery's shape forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: another signed function: the scan counts one recovery in the code, and the selectors are the ERC-20 functions, permit, nonces, DOMAIN_SEPARATOR, underlying, depositFor and withdrawTo; deposit and withdrawal take no signature as far as the bytecode shows.
- Ruled out: an unused address: totalSupply() is 76,121,815,667 base units and the dossier counts 17 transactions to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
