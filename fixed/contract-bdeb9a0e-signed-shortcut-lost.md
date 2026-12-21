---
id: contract-bdeb9a0e-signed-shortcut-lost
format: 2
title: HOOKMIND holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; it then loses permit but can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdeb9a0e513d549073e0877521e6baac191fd84b'
  code: bytecode
  code_url: https://etherscan.io/address/0xbdeb9a0e513d549073e0877521e6baac191fd84b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 138
impact: liveness
action: Tell holders to set allowances with a direct approve call once their accounts take real code; an EIP-7702
  delegation keeps permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xbdeb9a0e513d549073e0877521e6baac191fd84b'
  fn: symbol()(string)
  is: MIND
  says: the token's symbol is MIND (its name() is HOOKMIND)
  for:
  - what
- id: permit-ok
  call: '0xbdeb9a0e513d549073e0877521e6baac191fd84b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x421fa01ba56ec326c036845e72d1739392541f06'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 99999999999
  - 28
  - '0x6af0b12796f0e377538ff21bc586293027d3c8e0948bf9fa3450e75560335d65'
  - '0x3d1f24373e64d6a62c395c252648af15f483477998d2d67f8b135bbc5e5ae979'
  from: '0x000000000000000000000000000000000000dead'
  is: []
  says: a permit signed with ECDSA by the holder 0x421f…1f06 and submitted by another address succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-bad
  call: '0xbdeb9a0e513d549073e0877521e6baac191fd84b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 99999999999
  - 28
  - '0x6af0b12796f0e377538ff21bc586293027d3c8e0948bf9fa3450e75560335d65'
  - '0x3d1f24373e64d6a62c395c252648af15f483477998d2d67f8b135bbc5e5ae979'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x4b800e46'
  says: with a holder (here a contract) other than the recovered address, permit reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbdeb9a0e513d549073e0877521e6baac191fd84b'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0xbdeb9a0e513d549073e0877521e6baac191fd84b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: true
  says: a holder, even a contract, sets an allowance by calling approve itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbdeb9a0e513d549073e0877521e6baac191fd84b'
  is: 0
  says: the token contract holds no ETH; what permit moves are holders' own token balances
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdeb9a0e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HOOKMIND (unverified OZ v5-style ERC20Permit): permit accepts only the holder''s ECDSA signature,
    direct approve stays open; INFORMATIONAL PQ-19, candidate on bytecode. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit with the holder's ECDSA signature succeeds and with another holder reverts ERC2612InvalidSigner; no ERC-1271 selector; approve succeeds by direct call (approve-direct)"
  claims: "11f85b6a03a087f7ee1f78d988298893cea24e253caaf56fc88a79d5229dea8e"
related: []
---

## What happens

HOOKMIND (MIND) is a token whose permit lets anyone submit a holder's ECDSA signature to approve a spender. The recovered address must equal the holder named in the call, so a holder whose account takes real code loses permit. A direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0xbdeb9a0e513d549073e0877521e6baac191fd84b#code) accepts a holder's signature and reverts with ERC2612InvalidSigner when the recovered address is not the named holder.
- [The code](https://etherscan.io/address/0xbdeb9a0e513d549073e0877521e6baac191fd84b#code) has no ERC-1271 isValidSignature call, and approve sets an allowance by a direct call.

## Reviewer notes

### Mechanism

Unverified code; its selectors, errors (ERC2612InvalidSigner 0x4b800e46, ERC2612ExpiredSignature 0x62791302, ECDSAInvalidSignature 0xf645eedf) and eip712Domain match an OpenZeppelin v5 ERC20Permit token named HOOKMIND (MIND). permit(owner, spender, value, deadline, v, r, s) hashes the EIP-712 Permit message with the owner's nonce, recovers the signer through the ecrecover precompile (STATICCALL forwarding all remaining gas, offset 0xd25), and reverts with ERC2612InvalidSigner(recovered, owner) unless the two are equal; then it sets the allowance. A permit signed by a fresh key and submitted by another address succeeds at the block; the same signature with a different owner reverts with ERC2612InvalidSigner. The code holds no ERC-1271 selector, so an owner with real code has no signed path under EIP-8151, while approve(spender, value) from the owner itself still sets the allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL (offset 0xd25) is preceded by GAS, so it forwards all gas and nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and upgradeTo(address) is absent; the code has no owner or transferOwnership selector either.
- Ruled out: a replay showing a break under EIP-8151 alone: the dossier lists no replays and no traced recoveries for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
