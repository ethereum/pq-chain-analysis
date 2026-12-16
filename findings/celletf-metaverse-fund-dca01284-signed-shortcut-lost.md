---
id: celletf-metaverse-fund-dca01284-signed-shortcut-lost
format: 2
title: CellETF Metaverse Fund permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: The signed permit stops for holders whose accounts take real code; the direct approve path stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  name: CellETF_Metaverse_Fund
  project: celletf
  code: bytecode
  code_url: https://etherscan.io/address/0xdca0128417cee1e30468296f5c1c80c02c558e06#code
  copies: 4
  family: 829650c2a7431fa7fb008942be8fe7bc
  upgradeable: 'no'
  admin: '0xaf4bc2a3c6631afab9e37f3f7329fe019755579d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops working once their accounts take real code; approve called directly still
  works.
evidence_level: bytecode
checks:
- id: code-token
  code: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  is: contract
  bytes: 5504
  says: the runtime code at the token's address, 5,504 bytes
  for:
  - notes
- id: name-call
  call: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: name()(string)
  is: CellETF Metaverse Fund
  says: the token's own name names the CellETF project
  for:
  - name
  - project
- id: supply-call
  call: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: totalSupply()(uint256)
  is: '19178388082599130739103'
  says: the fund token's total supply at the block
  for:
  - notes
- id: permit-sel
  selector: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the permit selector
  for:
  - notes
- id: approve-sel
  selector: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: approve(address,uint256)
  says: the code dispatches the approve selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-erc1271
  selector: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no final ERC-1271 selector in the code
  for:
  - notes
- id: no-erc1271-legacy
  selector: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - notes
- id: typehash
  bytecode: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code carries the EIP-2612 permit typehash constant
  for:
  - notes
- id: digest-const
  bytecode: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  has: '0xe5d314c325f9f6de0bb58291bdaa566a9db65159c59c8cb2e7da6317e92d86b9'
  says: the domain separator is one constant stored in the code, not rebuilt from state or time
  for:
  - notes
- id: digest-call
  call: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xe5d314c325f9f6de0bb58291bdaa566a9db65159c59c8cb2e7da6317e92d86b9'
  says: the domain separator call returns that stored constant
  for:
  - notes
- id: nonce-call
  call: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: nonces(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the per-address nonce counter exists and reads zero for an unused address
  for:
  - notes
- id: deadline-run
  bytecode: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  has: '0x4284101561094e5760405162461bcd60e51b81526004016104c19061132056'
  says: permit first compares its deadline with the block timestamp and reverts when it has passed
  for:
  - notes
- id: recover-eq
  bytecode: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  has: '0x855afa158015610a61573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590610a975750896001600160a01b0316816001600160a01b0316145b610ab35760405162461bcd60e51b81526004016104c1906113c5565b610abe8a8a8a610b23'
  says: the recovery is a staticcall with all remaining gas; the returned address must equal the owner argument
    before the allowance write
  for:
  - evidence-1
  - what
  - whose
- id: approve-body
  bytecode: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  has: '0x5b6000610449338484610b23'
  says: the approve entry passes the caller itself, not a recovered address, into the allowance write
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sim-ok
  call: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4d097a819e6b5bf054dd2d449fd0c3af9fd6f368'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 99999999999
  - 27
  - '0x660c5ab165332dc69dc499367961fd7dd16a2eafdd475071961bd8d80a30f19c'
  - '0x25e7ab9ffc3110814bb3f727c0ac8f2c0d02d7a963e8008db62ea393bfe8489f'
  says: a permit signed by a fresh key (nonce 0, deadline far ahead) simulated at the block does not revert
  is: null
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: sim-wrong
  call: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4d097a819e6b5bf054dd2d449fd0c3af9fd6f368'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit with a signature from another key reverts with the invalid-signature message
  is: null
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: direct-ok
  call: '0xdca0128417cee1e30468296f5c1c80c02c558e06'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x4d097a819e6b5bf054dd2d449fd0c3af9fd6f368'
  is: true
  says: a direct approve from a fresh address succeeds with no signature
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dca01284, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — CellETF Metaverse Fund token (unverified 5,504-byte bytecode): a
    holder approves a spender by an EIP-2612 permit whose single recovery must equal the permit''s owner argument,
    or by a direct approve that passes the caller into the same internal allowance write; no ERC-1271 selector or
    second validation path in the code. INFORMATIONAL PQ-19 migration notice: nothing breaks unless a holder''s
    own account takes real code, approve keeps working, and an EIP-7702 delegation recovers permit (fix: approve
    directly or keep the delegation); the address holds nothing priced (0 wei, unpriced own token) and shows no
    permit use on record. Kept a candidate: evidence is bytecode plus executed calls (a valid permit succeeds, a
    foreign signature reverts), and the row stands for 4 same-code addresses the study''s data leaves unnamed —
    each other copy in use gets its own row; the refuter checked that this copies handling follows the rules.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the code is a 5,504-byte contract with the EIP-2612 permit typehash, a stored domain separator that equals the recomputed EIP-712 hash of the token's name, version, chainId 1 and this address (constant and DOMAIN_SEPARATOR() call agree), a per-address nonce counter, and a recovery staticcall with all remaining gas whose returned address must be nonzero and equal the owner argument before the allowance write; a fresh-key permit simulates without reverting, the same call signed by another key reverts with ERC20Permit: invalid signature, both isValidSignature selectors are absent, and a direct approve passes the caller into the same allowance write and succeeds. The address holds nothing priced and shows no permit use on record, so whose is empty at value 0. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. The card is rightly a candidate on bytecode evidence with its three open questions (the other three same-code copies, any permit use ever, the two deployer relationships) keeping it from confirmed. No other card is filed for this contract."
  claims: "5699fb2d91342ed7e788fa73d5c783adc1d6c0966a6c77d0f5847247a5da32b9"
related: []
---

## What happens

A holder can grant an allowance with a signed permit; the code recovers the signer and requires it to equal the owner the permit names. A holder whose account takes real code loses permit (a delegation keeps working); approve called directly still works, so no right is lost.

## Evidence

- [permit](https://etherscan.io/address/0xdca0128417cee1e30468296f5c1c80c02c558e06#code) recovers the signer and requires the recovered address to equal the permit's owner; a mismatch reverts with ERC20Permit: invalid signature.
- [A permit](https://etherscan.io/address/0xdca0128417cee1e30468296f5c1c80c02c558e06#code) signed by a fresh key (nonce 0, deadline far ahead) succeeds in a simulation of the block; the same call signed by another key reverts.
- [approve](https://etherscan.io/address/0xdca0128417cee1e30468296f5c1c80c02c558e06#code) writes the same allowance straight from the caller with no signature; simulated, it succeeds where permit needs one.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) requires the deadline to be ahead of the block timestamp, reads the holder's nonce from a mapping at slot 5, and builds the digest from the Permit typehash and a domain separator stored as the constant 0xe5d314c325f9f6de0bb58291bdaa566a9db65159c59c8cb2e7da6317e92d86b9. That constant equals the standard EIP-712 hash of name 'CellETF Metaverse Fund', version '1', chainId 1 and this address, recomputed from the values the checks read, so a signature made today is well-formed. The signature values go to the recovery precompile at address 0x01 through a staticcall preceded by GAS, so the call keeps all its remaining gas. The recovered address must be nonzero and must equal the owner argument the permit names; anything else reverts with ERC20Permit: invalid signature. On a match the code writes the allowance keccak(spender, keccak(owner, slot 2)) and increments the nonce. approve (selector 0x095ea7b3) reaches the same allowance write with the caller's own address and no signature. Under the change, the recovery returns nothing for an owner whose account holds real code, so permit reverts for that holder; approve is untouched. The row stands for four addresses of this code; the dossier names none but this one.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: No ERC-1271 fallback: the code from the recovery's staticcall to the owner comparison holds no call to the recovered account, and both isValidSignature selectors are absent from the runtime code.
- Ruled out: No fixed-gas failure: the recovery is a staticcall preceded by GAS, so it runs with the remaining gas of the call; no constant gas amount is set on that path.
- Ruled out: The domain constant is not stale: it equals the standard EIP-712 hash of the name, version '1', chainId 1 and this address, so the loss comes from the recovery itself.
- Ruled out: The address is the token itself, not implementation code behind a proxy: its own runtime code holds the dispatcher, the recovery and the allowance write.
- Ruled out: Nothing fails with nobody migrating: the simulated permit and approve succeed under today's rules, and the study holds no replay of this family.
- Ruled out: Permit compares against the owner argument, not the stored admin, so the admin can neither grant nor block a holder's permit.

### Questions

- Which are the other three addresses of this code? The dossier names none but this one, so this card does not speak for them.
- Has any holder ever used permit here? No successful recovery by this address appears in the study's tables, and logs were not read.
- Two deployed contracts hold this address in their code (the study's count); which are they, and does any relay a holder's permit?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
