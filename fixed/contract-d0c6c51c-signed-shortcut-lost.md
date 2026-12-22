---
id: contract-d0c6c51c-signed-shortcut-lost
format: 2
title: Guard Meme holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  code: bytecode
  code_url: https://etherscan.io/address/0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452#code
  copies: 6
  family: ca7d38e467d12d7d82d910ebea8ee05d
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call; permit
  stops working for them.
evidence_level: bytecode
checks:
- id: token-name
  call: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  fn: name()(string)
  args: []
  is: Guard Meme
  says: the token's name on chain is Guard Meme
  for:
  - what
- id: supply
  call: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has a supply held by its holders
  for:
  - whose
- id: permit-sel
  selector: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-hash
  bytecode: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - what
- id: ec-target
  bytecode: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  has: 5f6001610547
  says: permit pushes address 1, the ecrecover precompile, as the call target
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  has: 5afa15801561064f573d5f5f3e3d5ffd5b5050604051601f1901519150506001600160a01b038116158015906106855750876001600160a01b0316816001600160a01b0316145b
  says: the precompile is called with all remaining gas, and the recovered address must be nonzero and equal to
    the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: a failed comparison reverts with the INVALID_SIGNER reason
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: approve-sel
  selector: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  bytecode: '0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452'
  has: 335f8181526004602090815260408083206001600160a01b0387168085529252808320859055
  says: approve stores the allowance under the caller's own address (CALLER), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0c6c51c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Guard Meme GMEME (unverified Solmate-style ERC-20, read from bytecode, stays a candidate): permit
    sends the signature to ecrecover with all gas and reverts INVALID_SIGNER unless the result is nonzero and the
    holder; no ERC-1271 selector in either form; approve stays direct. No owner, not a proxy. Migration notice under
    PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part. Five other copies are
    not covered here.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode shows permit calls precompile 1 with all gas and requires recovered==owner (INVALID_SIGNER); approve writes caller's allowance; 1626ba7e/0b135d3f absent"
  claims: "0920c60034c2df0001178e9c022eed1ceebc44f49a0aeab93ca5744c37880c5e"
related: []
---

## What happens

Guard Meme lets a holder approve a spender by signed permit or by a direct approve call. Permit accepts only an ECDSA signature that recovers the holder; it never asks an account with code. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works.

## Evidence

- The [contract code](https://etherscan.io/address/0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it equals the holder.
- The same [code](https://etherscan.io/address/0xd0c6c51c3f1ae7a0f8ae5231eddc6a96d25a8452#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode of a Solmate-style ERC-20 (name Guard Meme, symbol GMEME, fixed supply 1e27 base units, no owner or admin selectors). permit(0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), increments nonces[owner] (slot 5 mapping), hashes the EIP-2612 Permit typehash under the domain separator, and calls the ecrecover precompile (PUSH0 PUSH1 0x01 as target) with STATICCALL forwarding all remaining gas (GAS opcode). It then requires the recovered address to be nonzero and equal to owner, else reverts INVALID_SIGNER, and writes allowance[owner][spender]. approve(0x095ea7b3) writes allowance[CALLER][spender] (slot 4 mapping) and emits Approval, with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for it while approve by direct call still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither the selector 0x1626ba7e nor its shifted form 0x0b135d3f occurs in the runtime code.
- Ruled out: a fixed gas amount (rated finding): the STATICCALL to the precompile takes its gas from the GAS opcode, so all remaining gas is forwarded.
- Ruled out: a signature another party holds and the contract rechecks later: a permit is used at once by whoever submits it and only sets an allowance the holder can also set or reset directly.
- Ruled out: the 5 other addresses running this code were not read; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
