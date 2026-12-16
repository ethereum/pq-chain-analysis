---
id: contract-ed4ed7c8-signed-shortcut-lost
format: 2
title: Staked ThUSD share holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed4ed7c8358d6c72a43cbe633dabef22695a4430'
  code: bytecode
  code_url: https://etherscan.io/address/0xed4ed7c8358d6c72a43cbe633dabef22695a4430#code
  proxy_of: '0x7d24669ec58ef3d2ba9433d4e0d182058eeaabbe'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeeaecade6a7fbfdc46c3cd7fc659fe9772270c89'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts move to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xed4ed7c8358d6c72a43cbe633dabef22695a4430'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7d24669ec58ef3d2ba9433d4e0d182058eeaabbe'
  says: the proxy's EIP-1967 slot names the implementation
  for:
  - notes
- id: name
  call: '0xed4ed7c8358d6c72a43cbe633dabef22695a4430'
  fn: name()(string)
  is: Staked ThUSD
  says: the share token is named Staked ThUSD
  for:
  - what
- id: permit-sel
  selector: '0x7d24669ec58ef3d2ba9433d4e0d182058eeaabbe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x7d24669ec58ef3d2ba9433d4e0d182058eeaabbe'
  has: 60015afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x7d24669ec58ef3d2ba9433d4e0d182058eeaabbe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 check
  for:
  - evidence-1
  - justification
  - what
- id: permit-signer
  call: '0xed4ed7c8358d6c72a43cbe633dabef22695a4430'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b0f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b75'
  reverts_with: '0x4b800e46000000000000000000000000b969776fa7fff50140f9e9b78af731a067b743c50000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer and reverts ERC2612InvalidSigner when it is not the holder named
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0xed4ed7c8358d6c72a43cbe633dabef22695a4430'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can set an allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: unpaused
  call: '0xed4ed7c8358d6c72a43cbe633dabef22695a4430'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ed4ed7c8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Staked ThUSD vault proxy, unverified implementation: permit reverts ERC2612InvalidSigner
    for another key, no ERC-1271; approve stays open; not paused. PQ-19 INFORMATIONAL, a candidate (bytecode evidence).
    Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit with another key reverts ERC2612InvalidSigner(recovered, owner); no ERC-1271 selector; approve returns true; not paused at the block"
  claims: "e665c724f65a9b0ae3a02cbb59806109d9826be88c435be24134f24743bcdc49"
related: []
---

## What happens

This vault share token, Staked ThUSD, lets a holder approve a spender by a signed permit or by calling approve. Permit recovers the signer with ECDSA and requires it to be the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x7d24669ec58ef3d2ba9433d4e0d182058eeaabbe#code) has permit and an ecrecover call, and no ERC-1271 check.
- A permit signed by another key reverts with the recovered address and the holder named in the [proxy](https://etherscan.io/address/0xed4ed7c8358d6c72a43cbe633dabef22695a4430#code).

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot names 0x7d24669e (unverified, 13,030 bytes). The implementation has permit (0xd505accf), nonces (0x7ecebe00), the EIP-2612 permit typehash, and a STATICCALL to precompile 1; there is no ERC-1271 selector (0x1626ba7e). An eth_call of permit with a valid signature from an unrelated key, deadline far ahead, reverts with ERC2612InvalidSigner(recovered, owner): the recovered address is compared with the owner argument. A past deadline reverts with ERC2612ExpiredSignature. paused() is false at the block. approve from any address returns true, so the same allowance can be set by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a pause blocking the signed path: paused() is false at the block.
- Ruled out: a rated issue: the recovery is called with all remaining gas (GAS before STATICCALL), so EIP-8151's higher price breaks nothing by itself.

### Questions

- The implementation is not verified; is it the OpenZeppelin ERC20Permit/ERC4626 code its selectors and errors suggest, and does a pause guard permit?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
