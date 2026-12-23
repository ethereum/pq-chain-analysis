---
id: contract-619540e6-signed-shortcut-lost
format: 2
title: Finch Proto 6 holders whose accounts take real code lose gasless permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x619540e6ce31df890488aada3886c14873956d76'
  code: bytecode
  code_url: https://etherscan.io/address/0x619540e6ce31df890488aada3886c14873956d76#code
  copies: 7
  family: ffa5c22f9dca088e1ad9df6423eceb5c
  upgradeable: 'no'
  admin: '0x8ff3bbe0f9563cdb49f05ac4f1685d642b4ea97a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use approve directly, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0x619540e6ce31df890488aada3886c14873956d76'
  fn: name()(string)
  is: Finch Proto 6
  says: the token's on-chain name is Finch Proto 6
  for:
  - what
- id: permit-sel
  selector: '0x619540e6ce31df890488aada3886c14873956d76'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: typehash
  bytecode: '0x619540e6ce31df890488aada3886c14873956d76'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x619540e6ce31df890488aada3886c14873956d76'
  has: 82805260015afa1561057b5773ffffffffffffffffffffffffffffffffffffffff5f5116818115918215
  says: permit staticcalls the ecrecover precompile with all gas and tests the result for zero and against the owner
    argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x619540e6ce31df890488aada3886c14873956d76'
  has: 5b7f5f619be6000000000000000000000000000000000000000000000000000000005f5260045ffd
  says: the mismatch target reverts with custom error 0x5f619be6
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x619540e6ce31df890488aada3886c14873956d76'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271oz
  bytecode: '0x619540e6ce31df890488aada3886c14873956d76'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-2
  - what
- id: approve
  call: '0x619540e6ce31df890488aada3886c14873956d76'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x8ff3bbe0f9563cdb49f05ac4f1685d642b4ea97a'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x619540e6ce31df890488aada3886c14873956d76'
  fn: owner()(address)
  is: '0x8ff3bbe0f9563cdb49f05ac4f1685d642b4ea97a'
  says: the contract's owner
  for:
  - what
  - whose
- id: supply
  call: '0x619540e6ce31df890488aada3886c14873956d76'
  fn: totalSupply()(uint256)
  is: '400000000000000000000000000'
  says: the token's supply at the block
  for:
  - what
  - whose
- id: owner-bal
  call: '0x619540e6ce31df890488aada3886c14873956d76'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ff3bbe0f9563cdb49f05ac4f1685d642b4ea97a'
  is: '400000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-619540e6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Finch Proto 6 token: permit recovers an ECDSA signature that must equal the holder
    (all gas, no ERC-1271 path); direct approve works, also from accounts with code. The owner, a live account,
    holds the whole supply, so whose is operator. PQ-19 migration notice, INFORMATIONAL (was LOW), bytecode evidence,
    so a candidate. Refuter agreed; no corrections. Six other addresses run this code.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside direct approve, a PQ-19 INFORMATIONAL notice from bytecode"
  claims: "5101ac415b40b5fff433818951c27a8c55b62ab451ea5748e22a02ab8f7690fa"
related: []
---

## What happens

The Finch Proto 6 token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. Permit accepts only a signature that recovers to the holder, with no ERC-1271 path, so a holder whose account takes real code loses it; approve still works. The owner holds every token.

## Evidence

- The [contract's unverified code](https://etherscan.io/address/0x619540e6ce31df890488aada3886c14873956d76#code) recovers the permit signer and reverts unless it is the holder.
- The [code](https://etherscan.io/address/0x619540e6ce31df890488aada3886c14873956d76#code) has no ERC-1271 call; approve takes no signature.

## Reviewer notes

### Mechanism

Unverified ERC20 (name Finch Proto 6, symbol FINCH, 9,213 bytes). permit (selector 0xd505accf) checks the deadline, hashes the EIP-2612 permit typehash with owner, spender, value, the nonce from mapping slot 5 and the deadline, prefixes 0x1901 and the domain separator, and staticcalls the ecrecover precompile (address 1) forwarding all gas (PUSH1 1, GAS, STATICCALL at 0x4c8). It reverts with custom error 0x5f619be6 when the result is zero or differs from the owner argument; otherwise it bumps the nonce and writes the allowance. Under EIP-8151 the precompile returns nothing for an owner with real code, so permit reverts for that owner. approve (0x095ea7b3) sets the allowance for msg.sender with no signature. The owner EOA 0x8ff3...a97a holds all 4e26 of the supply at the block. Transfers also staticcall 0xb7db73e6... (selector 0x9603362f) as a gate; that call has no signature and is not affected.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor the shifted form 0x0b135d3f, and its only other calls are the transfer gate to 0xb7db73e6...
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a proxy: the address runs its own code; the scaffold found no implementation. Six other addresses run the same code and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
