---
id: contract-26f748c9-signed-shortcut-lost
format: 2
title: tUSDC holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x26f748c98aba63b3ea59527ba2bab45bae28f6ae#code
  proxy_of: '0x37cbb5fad0b23627a0e402ebf1e9e8d57a59d4cd'
  copies: 7
  family: 326ff135724ff663059106db5ef67f0e
value:
  usd: 3270
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to approve spenders by direct call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x37cbb5fad0b23627a0e402ebf1e9e8d57a59d4cd'
  says: the proxy runs the implementation 0x37cb…d4cd
  for:
  - notes
- id: name
  call: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  fn: name()(string)
  is: tUSDC
  says: the token's on-chain name is tUSDC
  for:
  - what
- id: underlying
  call: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: tUSDC is a deposit token for USDC
  for:
  - what
  - whose
- id: supply
  call: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  fn: totalSupply()(uint256)
  is: '4946334952'
  says: depositors hold 4,946.33 tUSDC at the block
  for:
  - whose
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  is: '3270394276'
  says: the address holds 3,270.39 USDC of its depositors
  for:
  - what
  - whose
- id: permit-sel
  selector: '0x37cbb5fad0b23627a0e402ebf1e9e8d57a59d4cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has an EIP-2612 permit function
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x37cbb5fad0b23627a0e402ebf1e9e8d57a59d4cd'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: permit-ok
  call: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  data: '0xd505accf000000000000000000000000b1b869d15d89d047ba636514c303997da084f789000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f4240ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bcae5403dd993ca38817039ef784b6fa8710df2ac6c6b31753242e0ffe008b01d6188c91567c11640246809453c249beb55f76619aa60f7ea2584fa2b459c866e'
  is: 0x
  says: permit succeeds for a signature that ECDSA-recovers the owner named in the call (a throwaway key)
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f4240ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bcae5403dd993ca38817039ef784b6fa8710df2ac6c6b31753242e0ffe008b01d6188c91567c11640246809453c249beb55f76619aa60f7ea2584fa2b459c866e'
  reverts_with: INVALID_SIGNATURE
  says: 'the same signature for another owner reverts: permit requires the recovered address to be the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x26f748c98aba63b3ea59527ba2bab45bae28f6ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  from: '0xb1B869d15D89d047bA636514c303997DA084F789'
  is: true
  says: approve by direct call sets the caller's allowance without a signature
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
- who: r-26f748c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. tUSDC, an Aave v2-style
    deposit token proxy, has a permit whose only ecrecover forwards all gas and compares the result with the owner
    (a throwaway-key permit for the real owner passes; another owner reverts INVALID_SIGNATURE), with no ERC-1271
    path; approve works directly. It holds 3,270 USDC of depositors''. Project empty. The refuter agreed, with no
    objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node calls settle it: permit passes for a signature recovering the named owner and reverts INVALID_SIGNATURE for another owner; approve returns true by direct call; no 0x1626ba7e."
  claims: "e0f9f07535c0f5f78d133fd41e2d0ea511b359cf61c10a61be82c655562837c9"
related: []
---

## What happens

tUSDC, a lending deposit token holding 3,270 USDC, lets a holder approve a spender by signed permit, accepted only if the signature recovers that holder. A holder whose account takes real code loses permit; a direct approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x37cbb5fad0b23627a0e402ebf1e9e8d57a59d4cd#code) accepts a signature that recovers the named owner and reverts with INVALID_SIGNATURE for any other owner.
- [approve](https://etherscan.io/address/0x37cbb5fad0b23627a0e402ebf1e9e8d57a59d4cd#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (Aave-style immutable-admin proxy, verified) whose implementation 0x37cb…d4cd is unverified Aave v2-style aToken code (permit selector 0xd505accf, _nonces, EIP-2612 PERMIT_TYPEHASH, revert strings INVALID_SIGNATURE and INVALID_EXPIRATION). A simulated permit at the block, signed with a throwaway key for owner 0xb1b8…f789 (nonce 0) to spender 0x…dead, returns successfully; the same signature with owner 0x…beef reverts INVALID_SIGNATURE, so permit compares the recovered address with the owner argument. approve(spender, amount) from the same throwaway address returns true with no signature. Under EIP-8151 a holder whose account has real code can no longer pass permit; an EIP-7702 delegation still recovers. Every external call in the implementation forwards GAS (opcode 0x5a right before each CALL/STATICCALL), so no fixed gas amount breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation's bytecode, and a wrong owner reverts INVALID_SIGNATURE.
- Ruled out: breaks by itself: each CALL/STATICCALL in the implementation is preceded by GAS, so the recovery gets all remaining gas; the dossier lists no replays.
- Ruled out: unused implementation: this address is the initialized proxy itself (name() is tUSDC, totalSupply() is 4,946.33 tUSDC, it holds 3,270.39 USDC).
- Ruled out: a pause closing the path: the pool 0xd61a…b9a4 answers paused() false; permit and approve do not need the pool.
- Ruled out: the 7 copies of this code: their state is their own; this card is about this address only.
- Ruled out: project: the implementation is unverified and its pool's addresses provider names no market id, so no team is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
