---
id: contract-60a083ad-signed-shortcut-lost
format: 2
title: ANO token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  code: bytecode
  code_url: https://etherscan.io/address/0x60a083ad9b6b8b18970141e5bbf711cf0db67be2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4bf6cf945573fb7388a61f7f478baed59a436259'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  fn: symbol()(string)
  is: ANO
  says: the token at this address has the symbol ANO
  for:
  - what
- id: permit-ok
  call: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  data: '0xd505accf0000000000000000000000004484d0e7461ff0abc58da4764ab4a2a91226ade8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b03f660445b3765baa85fe32ee5aa5fc149f01959798da158cdaa8c7216049beb5031e2aded8d2e6f724ddc602b5a7451dc58df759c4d3f4d081b485fb63af1d2'
  is: 0x
  says: permit succeeds with an ECDSA signature by a fresh key 0x4484D0E7461FF0AbC58Da4764AB4a2A91226ADE8
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b03f660445b3765baa85fe32ee5aa5fc149f01959798da158cdaa8c7216049beb5031e2aded8d2e6f724ddc602b5a7451dc58df759c4d3f4d081b485fb63af1d2'
  reverts_with: '0x4b800e46'
  says: 'the same signature naming another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x4484D0E7461FF0AbC58Da4764AB4a2A91226ADE8'
  is: true
  says: a holder approves a spender by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: owner
  call: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  fn: owner()(address)
  is: '0x4bf6cf945573fb7388a61f7f478baed59a436259'
  says: the token's owner is 0x4bf6cf945573fb7388a61f7f478baed59a436259
  for:
  - whose
- id: owner-balance
  call: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4bf6cf945573fb7388a61f7f478baed59a436259'
  is: 753860739014858431874
  says: the owner holds about 753.86 ANO
  for:
  - whose
- id: supply
  call: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  fn: totalSupply()(uint256)
  is: 1006000000000000000010
  says: the supply is about 1,006 ANO, so others hold about 252
  for:
  - whose
- id: no-proxy
  storage: '0x60a083ad9b6b8b18970141e5bbf711cf0db67be2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60a083ad, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ANO token (unverified, OpenZeppelin 5 ERC20Permit pattern): permit accepts only ECDSA, with no ERC-1271
    path, so a holder whose account takes real code loses the signed permit but can still approve directly. PQ-19,
    INFORMATIONAL, a candidate on bytecode evidence. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a fresh-key permit succeeds and the same signature for another owner reverts ERC2612InvalidSigner; direct approve returns true; no ERC-1271 selectors"
  claims: "f323a04dec2afd4dcd2608ea34d392bca679c6393c196ae819c2c6f33f8f799f"
related: []
---

## What happens

This anointed (ANO) token accepts an ECDSA-signed permit to approve a spender, and checks that the recovered address is the owner. A holder whose account takes real code loses the signed permit; an EIP-7702 delegation keeps working. Direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x60a083ad9b6b8b18970141e5bbf711cf0db67be2#code) accepts a fresh key's ECDSA signature and rejects one whose signer is not the owner; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x60a083ad9b6b8b18970141e5bbf711cf0db67be2#code) works when the holder calls it directly, without a signature.

## Reviewer notes

### Mechanism

Unverified code with the selector set and custom errors of an OpenZeppelin 5.x ERC20 with Permit and Ownable (eip712Domain, mint, owner, transferOwnership, renounceOwnership; revert ERC2612InvalidSigner 0x4b800e46 carrying the recovered address and the owner). permit recovers the signer of the EIP-2612 digest with ecrecover and requires it to equal owner, then approves. Simulated at the block: a permit signed by a fresh key without code succeeds; the same signature naming another owner reverts with ERC2612InvalidSigner. approve called from the holder's own address succeeds. The owner is an EOA with an EIP-7702 delegation and holds about 753.86 of the 1,006 ANO supply; the rest is held by others.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 1626ba7e, its shifted form 0b135d3f, nor the legacy 20c13b0b is in the runtime code.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no upgrade function.
- Ruled out: a rated issue: the study's scan found no fixed gas amount for the recovery and lists no replay of this code.
- Ruled out: a path closed for good: the code has no pause function and permit succeeds in a simulation at the block.
- Ruled out: verified source: none is recorded for this address, so the card rests on bytecode and simulated calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
