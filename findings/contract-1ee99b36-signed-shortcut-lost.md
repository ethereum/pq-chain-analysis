---
id: contract-1ee99b36-signed-shortcut-lost
format: 2
title: Holders of this pair's token whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c#code
  copies: 3
  family: b1c9cdce9f13464ce76e0dc16810074c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - evidence-2
  - what
- id: recover-cmp
  bytecode: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  has: 6001600160a01b038116158015906126f15750886001600160a01b0316816001600160a01b0316145b61274257
  says: after the recovery, permit continues only if the recovered address is non-zero and equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  has: 7f556e697377617056323a20494e56414c49445f5349474e415455524500000000
  says: 'the failed comparison reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: full-gas
  bytecode: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  has: 601f1981019281900390910190855afa1580156126bb573d6000803e3d6000fd
  says: the recovery staticcall forwards all remaining gas and bubbles up a failure
  for:
  - notes
- id: approve-caller
  bytecode: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  has: 5b600061138f33848461332956
  says: approve passes the caller as owner to the same internal approve that permit reaches (0x3329), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: no-fallback
  bytecode: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  has: 63051e804d1461039d575b600080fd
  says: 'an unknown selector reverts: the address runs its own code, not a proxy''s fallback'
  for:
  - notes
- id: code
  code: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  is: contract
  bytes: 15080
  says: the address holds this 15,080-byte runtime code
  for:
  - notes
- id: supply
  call: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 units of the pair token exist at the block
  for:
  - evidence-3
  - what
- id: burned
  call: '0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 units, the minimum liquidity locked at first deposit
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ee99b36, the row's refuter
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
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; totalSupply and balanceOf(0x0) show only the minimum"
  claims: "ea9ff70f0fa656a4678b55e33341a71f6557aa1ca1e2728f78c1378f9aef4d0f"
related: []
---

## What happens

This unverified pair sets an allowance of its token on approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit, not approve. It is dormant: its only supply is the 1,000-unit minimum, held at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c#code) sets the allowance only when ECDSA recovers the holder named in the call, else it reverts.
- [approve](https://etherscan.io/address/0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c#code) sets the caller's own allowance directly, with no signature.
- [The pair](https://etherscan.io/address/0x1ee99b36528c1ff95980185f31e7e9d9cfd6126c#readContract) has a supply of 1,000 units, all at the zero address.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf, entry 0x0989, body 0x2530) checks the deadline (UniswapV2: EXPIRED), reads the stored DOMAIN_SEPARATOR (slot 3), increments nonces[owner] (slot 4), hashes the standard EIP-2612 Permit type, and staticcalls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x26a9, no fixed amount). At 0x26c9 it requires the recovered address to be non-zero and equal to the owner argument, else it reverts with UniswapV2: INVALID_SIGNATURE, then jumps to the internal approve at 0x3329, which writes allowance[owner][spender] (slot 2) and logs Approval. approve (0x095ea7b3, body 0x1382) calls the same internal approve with CALLER as owner, so a holder whose account has real code sets the same allowance by a direct call. There is no ERC-1271 branch: neither isValidSignature selector is in the code. At the block totalSupply is 1,000 and the zero address holds all 1,000: only the minimum liquidity minted at first deposit exists, so no holder can use permit today until someone adds liquidity.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a proxy: the dispatcher reverts on an unknown selector (0x030a) and there is no delegating fallback; permit and approve run in this code. Storage slot 0x19, which the study's table read as an implementation, is a delegatecall target used only on swap paths (0x0b64, 0x1744) and set by selector 0x691bd2ae, which only the address stored in slot 7 may call (0x1a2b, UniswapV2: FORBIDDEN).
- Ruled out: an ERC-1271 path for holders with real code: selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: a failure with nobody migrating: the recovery forwards all remaining gas (0x26a9); no fixed gas amount is given to the precompile.
- Ruled out: a second signed path: permit is the only recovery in the code (the scanner counts one call to the precompile, and the only INVALID_SIGNATURE revert follows it).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
