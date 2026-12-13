---
id: synapxtoken-3ba2dc13-signed-shortcut-lost
format: 2
title: SynapX token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  name: SynapXToken
  code: verified
  code_url: https://etherscan.io/address/0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f#code
  copies: 2
  family: e2107f46b8b14497fceea0e8cc51d1c2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - action
  - what
- id: approve-sel
  selector: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  fn: approve(address,uint256)
  says: the token has approve(address,uint256)
  for:
  - action
  - what
- id: recover
  bytecode: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  has: 60015afa
  says: permit calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  has: 5f5116801561034e570361034e57
  says: permit reverts when the recovered address is zero or differs from the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  has: 6024359033610aa456
  says: approve calls the same internal approve routine with the caller as owner
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  fn: name()(string)
  is: SynapXToken
  says: the token's name is SynapXToken
  for:
  - name
  - what
- id: supply
  call: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 units
  for:
  - evidence-2
  - what
- id: pool-bal
  call: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a'
  is: '1000000000000000000000000000'
  says: the mining pool holds the whole supply
  for:
  - evidence-2
  - what
- id: pool-token
  call: '0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a'
  fn: token()(address)
  is: '0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f'
  says: the mining pool pays out this token
  for:
  - evidence-2
  - what
- id: pool-dist
  call: '0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a'
  fn: tokensDistributed()(uint256)
  is: '0'
  says: the mining pool has distributed no tokens
  for:
  - evidence-2
  - what
- id: pool-code
  code: '0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a'
  is: contract
  says: the mining pool is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ba2dc13, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SynapX token (unverified): permit recovers with ecrecover only, no ERC-1271 path, and approve
    stays open by direct call; the mining pool holds the whole supply and can still pay out, so permit is not closed
    for good. A holder that takes real code loses only permit: INFORMATIONAL PQ-19 (re-rated from LOW), candidate
    (bytecode). The old name neuroXToken belongs to other code of the family. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified synapXToken.sol: permit (491) recovers via ecrecover (150) with no ERC-1271 path; approve (383) sets the caller's allowance; name() reads SynapXToken"
  claims: "f3b1ee388255bbb4d7b340f762813377e997e525ef0878c52cf9ac8bf70239b5"
related: []
---

## What happens

The SynapX token lets a holder approve a spender by a permit that must recover to the holder. A holder whose account takes real code loses permit and keeps approve by direct call; an EIP-7702 delegation keeps working. Its mining pool still holds the whole supply.

## Evidence

- The [token's code](https://etherscan.io/address/0x3ba2dc13acdcc37ffc53fae08e5f09a1af349d1f#code) recovers the permit signer with ecrecover and requires it to equal the owner; it has no ERC-1271 check.
- The [mining pool](https://etherscan.io/address/0xdf62d2f04f5b8d55d46817a7d91aa6ed8c51a28a) holds the whole supply and has distributed none of it.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit (0xd505accf) checks the deadline against the block time, increments the owner's nonce, builds the EIP-712 digest with a fixed domain separator, and calls the ecrecover precompile forwarding all gas (PUSH1 1, GAS, STATICCALL). It reverts when the recovered address is zero or differs from the owner argument, then calls the internal approve routine at 0x0aa4. approve (0x095ea7b3) calls the same routine with CALLER as owner, so a holder can set the same allowance by a direct call. There is no owner, pause or other guard on permit; the code has no admin and cannot be upgraded. The token's whole supply (1e27, its MAXIMUM_SUPPLY) is held by the mining pool contract 0xdf62...a28a, whose token() is this address and whose tokensDistributed() is 0, so no account other than the pool holds tokens at the block. The pool can still pay out tokens (mint, mintFlex), after which holders could use permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the selector 0x1626ba7e is absent from the bytecode, and the only STATICCALL is to the ecrecover precompile.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: not in use: the address is a standalone token, not an implementation; its supply was minted to its mining pool, which names it as its token, though nothing has been distributed yet.
- Ruled out: the other code in this family (code hash 0x233b3ff4..., verified as neuroXToken) runs at another address that this review did not locate; the dossier lists no copies of this exact code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
