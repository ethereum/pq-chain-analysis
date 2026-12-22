---
id: contract-df4774fa-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose gasless permit; approve remains
status: candidate
severity: INFORMATIONAL
justification: A holder loses the gasless permit path only by moving its own account to real code; approve stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  code: bytecode
  code_url: https://etherscan.io/address/0xdf4774faf5a2625c9613b70e31019f90a2b186bf#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of permit once your account takes real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: executed
checks:
- id: token-code
  code: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  is: contract
  bytes: 21890
  says: the address runs 21,890 bytes of contract code
  for:
  - notes
- id: permit-selector
  selector: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the standard permit selector
  for:
  - what
- id: approve-selector
  selector: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: approve(address,uint256)
  says: the code dispatches the standard approve selector
  for:
  - notes
- id: permit-typehash
  bytecode: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code carries the standard permit message hash
  for:
  - evidence-1
  - what
- id: domain
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x5429a0b8755fb51da1d28981dd4e40a823280c786990b363e20a21c38f24f098'
  says: the token publishes its own signing domain
  for:
  - notes
- id: permit-ok
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  data: '0xd505accf000000000000000000000000d3865ff971251493da4776816c44aabb514ca46a000000000000000000000000d8da6bf26964af9d7eed9e03e53415d37aa960450000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd1c11571249557052ed9933874de4715e4d914a85d55637f5fe33127b717d70820ef32cf03d0758cd809ed08e016495244f8e066ecd8a2f6866095a3f8401244'
  is: 0x
  says: a permit with a valid signature over the standard message succeeds, with no sender set
  for:
  - evidence-1
  - what
- id: permit-wrong
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  data: '0xd505accf000000000000000000000000d3865ff971251493da4776816c44aabb514ca46a000000000000000000000000d8da6bf26964af9d7eed9e03e53415d37aa960450000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bebb60ccfd6af747614ac6fd0abd4a633f3499907c92a782ef40fc31cbb840f2c5d414267b98b325788dd7d143b3b198ef08c29154f58975ee12a04e599fa2d83'
  reverts_with: '0x4b800e46'
  says: the same key over a different message reverts with the error naming the recovered address and the owner
  for:
  - evidence-1
  - what
- id: permit-code
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  data: '0xd505accf000000000000000000000000d3865ff971251493da4776816c44aabb514ca46a000000000000000000000000d8da6bf26964af9d7eed9e03e53415d37aa960450000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd1c11571249557052ed9933874de4715e4d914a85d55637f5fe33127b717d70820ef32cf03d0758cd809ed08e016495244f8e066ecd8a2f6866095a3f8401244'
  override:
    '0xd3865ff971251493da4776816c44aabb514ca46a':
      code: '0x6001600155'
  is: 0x
  says: the same permit still succeeds today with real code at the holder's account
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: approve(address,uint256)(bool)
  args:
  - '0xd8da6bf26964af9d7eed9e03e53415d37aa96045'
  - 1000000000000000000
  from: '0xd3865ff971251493da4776816c44aabb514ca46a'
  is: true
  says: approve called by the holder itself returns true with no signature
  for:
  - action
  - evidence-2
  - what
- id: approve-code
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: approve(address,uint256)(bool)
  args:
  - '0xd8da6bf26964af9d7eed9e03e53415d37aa96045'
  - 1000000000000000000
  from: '0xd3865ff971251493da4776816c44aabb514ca46a'
  override:
    '0xd3865ff971251493da4776816c44aabb514ca46a':
      code: '0x6001600155'
  is: true
  says: the direct approval still returns true with real code at the caller's account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name-empty
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: name()(string)
  is: ''
  says: the token's name is empty
  for:
  - what
- id: symbol-empty
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: symbol()(string)
  is: ''
  says: the token's symbol is empty
  for:
  - notes
- id: supply-zero
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply
  for:
  - what
- id: owner-zero
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() reads the zero address
  for:
  - notes
- id: nonce-zero
  call: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  fn: nonces(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the permit nonce of an unused address reads 0, where a fresh signer starts
  for:
  - notes
- id: gas-forward
  bytecode: '0xdf4774faf5a2625c9613b70e31019f90a2b186bf'
  has: '0x60015afa'
  says: the precompile call passes all remaining gas, not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df4774fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — an unnamed, unsupplied ERC-20 (no verified source anywhere, so the
    card rests on executed calls and bytecode): its EIP-2612 permit uses the standard typehash with one precompile-0x01
    ecrecover given all gas and a recovered==owner check writing the same allowance slot approve and transferFrom
    use, so a holder whose account takes real code loses permit while a direct approve keeps working; no ERC-1271
    selector and no code-size branch on the permit path, and permit with real code at the owner still passes today
    (the post-fork refusal comes from the precompile); candidate INFORMATIONAL PQ-19 migration notice, value 0,
    open questions on who holds the token and which 90-day transaction called it. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate PQ-19 migration notice on an unverified token: every claim is backed by an executed check re-run at the block (permit succeeds, wrong-signature reverts, permit and approve both succeed with code at the holder today, selectors, typehash, domain, gas forwarding), the unverified code is correctly evidence level bytecode and status stays candidate, and a migration notice is INFORMATIONAL. The open questions are disclosed, not claimed."
  claims: "6708f0b9b0bf3d11b04796f506c0bbc0bbf770015423e4a2c421451a15fd577a"
related: []
---

## What happens

This unnamed, unsupplied token lets a holder set a spending allowance by signing a permit message, not a transaction. Under the protocol change, permit's signature check fails once a holder's account takes real code, and that holder loses permit. Calling approve directly keeps working.

## Evidence

- The [code page](https://etherscan.io/address/0xdf4774faf5a2625c9613b70e31019f90a2b186bf#code) holds the standard permit message hash; a matching signature approves, a signature over another message reverts with a signer-mismatch error.
- The same [code page](https://etherscan.io/address/0xdf4774faf5a2625c9613b70e31019f90a2b186bf#code) accepts permit with real code at the holder's account today, and approve called by the holder returns true with and without code.

## Reviewer notes

### Mechanism

The runtime code (21,890 bytes, unverified; no proxy, no delegation) is an OpenZeppelin 5.x-style ERC-20 with EIP-2612 permit, burnable and ownable, compiled through IR. Dispatch sends the permit selector to a body that hashes owner, spender, value, the owner's nonce and the deadline with the standard permit typehash, mixes in the token's own domain separator, recovers the signer with the precompile, and reverts with the standard signer-mismatch error unless the recovered address equals the owner argument; on success it stores the allowance for the spender and emits Approval. Executed at the block: a fresh key's permit over the standard message succeeds; the same key over a different message reverts with the mismatch error; with real code placed at the holder's account the same permit still succeeds today; approve from the holder returns true with and without code there. The recovery call passes all remaining gas (the sequence push 1, gas, staticcall appears once in the code), so no call dies at a fixed gas cap. To reproduce the permit calls, sign the digest keccak256(0x1901 ++ DOMAIN_SEPARATOR() ++ keccak256(permit-typehash ++ owner ++ spender ++ value ++ nonce ++ deadline)) with any fresh key and call permit with the arguments and that signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 ask for owners with code: with real code placed at the holder's account, permit still succeeds today, so the code never consults the holder's contract on this path.
- Ruled out: The signed path is not already broken: a permit with a valid signature over the standard message succeeds at the block.
- Ruled out: Not a fixed-gas recovery: the precompile call receives all remaining gas (the push 1, gas, staticcall sequence appears exactly once), and no 3,000-gas constant is pushed.
- Ruled out: The permit path calls no other contract: with the one address the code calls elsewhere stubbed to revert, permit still succeeds.
- Ruled out: The direct path is real: approve from the holder returns true, also with real code at the holder's account.
- Ruled out: The scan lists no replays for this address and no traced transaction of it; the claim rests on the code and the executed calls.

### Questions

- The code has no verified source anywhere; if a source appears, re-read the permit path against it before trusting this reading.
- Whether any address holds this token, and who called it in the 90 days to the block, only event logs can say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
