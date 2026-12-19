---
id: contract-1eeaae65-signed-shortcut-lost
format: 2
title: mortgagefi-earn-usdc-weth holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  code: bytecode
  code_url: https://etherscan.io/address/0x1eeaae657590bd8008427589490a5d8c63b3ee20#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  is: contract
  bytes: 23608
  says: the address runs 23,608 bytes of its own code, not a proxy or a delegation
  for:
  - notes
- id: permit-sel
  selector: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-3
  - justification
- id: no-1271
  selector: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  selector: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - justification
  - what
- id: ec-call
  bytecode: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  has: 60a0016020604051602081039080840390855afa
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  has: 6001600160a01b03811615801590613cb05750876001600160a01b0316816001600160a01b0316145b613ced
  says: the recovered address must be non-zero and equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer-text
  bytecode: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: the code carries the INVALID_SIGNER revert text
  for:
  - evidence-1
  - evidence-2
- id: typehash
  bytecode: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: approve-body
  bytecode: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  has: 5b3360008181526004602090815260408083206001600160a01b038716808552
  says: approve writes the caller's allowance in mapping slot 4, the one permit writes
  for:
  - evidence-3
  - justification
  - what
- id: permit-bad
  call: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: a signature that does not recover the named owner reverts with INVALID_SIGNER
  for:
  - evidence-2
- id: approve-direct
  call: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the holder approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - what
- id: name
  call: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: name()(string)
  is: mortgagefi-earn-usdc-weth
  says: the token calls itself mortgagefi-earn-usdc-weth at the block
  for:
  - what
- id: symbol
  call: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: symbol()(string)
  is: mf-e-usdc-weth
  says: the token's symbol is mf-e-usdc-weth at the block
  for:
  - notes
- id: supply
  call: '0x1eeaae657590bd8008427589490a5d8c63b3ee20'
  fn: totalSupply()(uint256)
  is: '51000000'
  says: 'tokens exist at the block: the supply is not zero'
  for:
  - what
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1eeaae65, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified token read from bytecode (candidate); supply exists at the block. Refuter agreed; card check
    ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNER unless ecrecover returns the owner, approve direct and returns true; supply 51M at the block"
  claims: "d34551450cdacf9ef9eb39b084e6963e10ce604707b859887a1d3ef99b24b2c6"
related: []
---

## What happens

The mortgagefi-earn-usdc-weth token has tokens issued at the block. Its permit sets an allowance for the address an ECDSA signature recovers, which must be the named owner. A holder whose account takes real code loses permit; approve sets the same allowance, and an EIP-7702 delegation still signs.

## Evidence

- [The code](https://etherscan.io/address/0x1eeaae657590bd8008427589490a5d8c63b3ee20#code) is unverified; permit recovers the signer with ecrecover and requires the owner named in the call.
- [The code](https://etherscan.io/address/0x1eeaae657590bd8008427589490a5d8c63b3ee20#code) reverts with INVALID_SIGNER at the block when the signature does not recover the named owner.
- [The code](https://etherscan.io/address/0x1eeaae657590bd8008427589490a5d8c63b3ee20#code) sets the caller's own allowance in approve, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (23,608 bytes). Selector 0xd505accf enters permit at 0x0872 and jumps to 0x3b18. It requires deadline >= block.timestamp (error PERMIT_DEADLINE_EXPIRED, 0x3b18-0x3b61), takes the domain separator from 0x1b18, reads and increments nonces[owner] in mapping slot 5, hashes the EIP-2612 Permit typehash 0x6e71edae... with owner, spender, value, nonce and deadline, and builds the 0x1901 digest (0x3b62-0x3c58). It calls the precompile at 0x01 (pushed at 0x3b65) with all remaining gas (GAS STATICCALL at 0x3c68-0x3c69), requires the result to be non-zero and equal to the owner argument (0x3c88-0x3cb4, error INVALID_SIGNER), then writes allowance[recovered][spender] in mapping slot 4 and emits Approval (0x3ced-0x3d43). approve (0x03b0 -> 0x0e7e) writes allowance[CALLER][spender] in the same slot 4 mapping with no other check. This is the only ecrecover site; the one DELEGATECALL (0x4feb) is reached from multicall (0xac9650d8 -> 0x39dd), which passes ADDRESS, the contract itself, as the target.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit's only check of the holder is the recovered address against the owner argument (0x3c88-0x3cb4).
- Ruled out: A fixed gas amount: the precompile gets all remaining gas (GAS STATICCALL at 0x3c68-0x3c69), so nothing fails on activation with nobody migrating; the dossier lists no replay and no recovery by this address.
- Ruled out: A signature another party holds and checks later: the permit is checked in the same call that sets the allowance.
- Ruled out: A closed or gated path: permit runs straight from the dispatcher into the deadline check, with no pause flag or role check before the recovery; a mismatched signature reaches the signer check and reverts with INVALID_SIGNER at the block.
- Ruled out: A missing direct path: approve from an address returns true at the block and writes the same allowance mapping (slot 4) that permit writes.
- Ruled out: A proxy: the address runs 23,608 bytes of its own code, and its only delegatecall targets the contract itself (multicall).
- Ruled out: Set aside as unreviewed: the dossier's scaffold reads one token held (WETH, about $0.18), so the row does not meet the no-use rule for unverified notice rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
