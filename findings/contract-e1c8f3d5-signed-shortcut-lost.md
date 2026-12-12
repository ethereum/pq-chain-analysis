---
id: contract-e1c8f3d5-signed-shortcut-lost
format: 2
title: ELK holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals and vote delegations stop for such holders; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  code: bytecode
  code_url: https://etherscan.io/address/0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell ELK holders to approve and delegate by direct call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6364d4cae58df01aba2b47845a1ebda5731c9c181b9d4f1fa6d68b5b2d1952e75296c28c65acc81ec1cb8075ec70682f2831805e16d3e233561f85cea484a06c'
  is: 0x
  says: permit runs to the end with a signature from a test key whose address is the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-holder
  call: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  data: '0xd505accf000000000000000000000000c20752024c3288efafda4d93f5dbd0df25eb0631000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6364d4cae58df01aba2b47845a1ebda5731c9c181b9d4f1fa6d68b5b2d1952e75296c28c65acc81ec1cb8075ec70682f2831805e16d3e233561f85cea484a06c'
  reverts_with: 'ELK::permit: unauthorized'
  says: 'the same signature with another owner named reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - justification
  - what
- id: dbs-ok
  call: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ccb2877c7c3a6f007904ff78415018715dbb0d4979cdc4a58c97f9c5458bed4e77fa44949b034d6506b14ac13e0b591f93669dc6d92f7c1f3b6720cba77c43bcd'
  is: 0x
  says: delegateBySig runs to the end with a signature from a test key, delegating that key's votes
  for:
  - what
- id: sig-unauth
  bytecode: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  has: 454c4b3a3a7065726d69743a20756e617574686f72697a6564
  says: 'the code holds the revert reason ELK::permit: unauthorized'
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  from: '0xc20752024c3288efafda4d93f5dbd0df25eb0631'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  is: true
  says: the holder approves a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  from: '0xc20752024c3288efafda4d93f5dbd0df25eb0631'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the holder delegates its votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  fn: totalSupply()(uint256)
  is: '4242424000000000000000000'
  says: the total supply is 4,242,424 ELK
  for:
  - what
- id: holder-bal
  call: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc20752024c3288efafda4d93f5dbd0df25eb0631'
  is: '4242424000000000000000000'
  says: one account holds the whole supply
  for:
  - what
- id: holder-code
  code: '0xc20752024c3288efafda4d93f5dbd0df25eb0631'
  is: empty
  says: that account has no code
  for:
  - what
- id: no-1271
  selector: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call is made
  for:
  - notes
- id: gas-all
  bytecode: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  has: 5afa
  says: the recovery is a STATICCALL given all remaining gas
  for:
  - notes
- id: no-owner
  selector: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  fn: owner()
  absent: true
  says: no owner function
  for:
  - notes
- id: no-pause
  selector: '0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c'
  fn: paused()
  absent: true
  says: no pause flag
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1c8f3d5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap-style governance token Elk (ELK), read from bytecode and simulated calls:
    permit and delegateBySig recover the holder''s ECDSA signature (all gas); no ERC-1271, owner, pause or proxy.
    A holder whose account takes real code loses those two signed shortcuts but keeps approve and delegate by direct
    call: migration notice, LOW to INFORMATIONAL, same pattern. The deployer, a codeless account, holds the whole
    4,242,424 ELK supply, and nothing called the contract in 90 days; both signed paths are live at the block. Refuter
    agreed; no corrections. whose left empty: the 0.007 ETH it holds has no established owner.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A test-key permit and delegateBySig run at the block, the same permit for another owner reverts 'ELK::permit: unauthorized', and the holder's direct approve and delegate succeed"
  claims: "c0ddd41d19b7f5578ff732c9f3c29e649d2019e1f62cf37d6f95a57ba061b7d7"
related: []
---

## What happens

This ELK token lets a holder approve a spender or delegate votes with an ECDSA signature, or by a direct call. The signed paths are live at the block; one account without real code holds the whole supply. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c#code) reverts "ELK::permit: unauthorized" unless the ECDSA signer is the owner named in the call.
- [approve and delegate](https://etherscan.io/address/0xe1c8f3d529bea8e3fa1fac5b416335a2f998ee1c#code) work by a direct call from the holder's own account, with no signature.

## Reviewer notes

### Mechanism

Unverified code (8,524 bytes) of a Uniswap-style governance token named Elk (ELK), 18 decimals, fixed supply of 4,242,424 ELK minted at creation (block 13,445,846) to 0xc207...0631, which still holds all of it and has no code. permit(owner,spender,value,deadline,v,r,s) builds an EIP-712 digest over the token's domain and nonces[owner], recovers the signer with ecrecover (STATICCALL to 0x01 with all gas) and reverts 'ELK::permit: unauthorized' unless it equals owner; a signature from a test key with owner set to that key's address passes. delegateBySig recovers the signer, checks its nonce and expiry and delegates the signer's votes. approve(spender,amount) and delegate(delegatee) do the same for msg.sender with no signature. The code has no owner, pause, mint or upgrade function among its 21 selectors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no isValidSignature selector and no CALL opcode, so a holder with real code is never asked another way.
- Ruled out: a fixed gas amount for the recovery: both recoveries pass all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a proxy, an owner or a pause: the tool read no proxy and no admin, and the selectors owner() and paused() are absent.
- Ruled out: use: no call in the 90 days to the block (dossier lead); the dossier lists no copy of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
