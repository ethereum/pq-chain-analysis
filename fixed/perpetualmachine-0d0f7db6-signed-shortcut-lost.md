---
id: perpetualmachine-0d0f7db6-signed-shortcut-lost
format: 2
title: PerpetualMachine token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for holders who move to real code, and they can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  name: PerpetualMachine
  code: verified
  code_url: https://etherscan.io/address/0x0d0f7db6aa805dcc5db838690474a7a987da2509#code
  copies: 7
  family: 88ee345f25707506f43e2d284ce689be
  upgradeable: 'no'
  admin: '0x95379e705198c4ba8e9d3d3a79c96f36dc399809'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not a signed permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  file: contracts/lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: permit-ecrecover
  source: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  file: contracts/lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-eq
  source: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  file: contracts/lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-sel
  selector: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: approve
  source: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  file: contracts/lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call for the same allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  file: contracts/lib/solady/src/tokens/ERC20.sol
  lines:
  - 202
  - 203
  has: mstore(0x00, caller())
  says: approve writes the allowance of the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-sel
  selector: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - what
- id: supply
  call: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the whole supply of one billion tokens exists
  for:
  - what
- id: bal-self
  call: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  is: '558'
  says: the token holds 558 wei of itself
  for:
  - what
- id: bal-pool
  call: '0x0d0f7db6aa805dcc5db838690474a7a987da2509'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '999999999999999999999999442'
  says: one other address holds the rest of the supply
  for:
  - what
- id: pool-code
  code: '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: contract
  says: the address that holds the rest of the supply is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r46-0d0f7db6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PerpetualMachine (Solady ERC20): permit is ECDSA-only, approve direct. PQ-19, INFORMATIONAL from
    LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit reverts unless ecrecover equals owner (ERC20.sol 454), no 1271; approve direct; supply split read at the block"
  claims: "0ba1727eec2ee74ccff15976b0a53b030a0e684d9bc2afd32949cfe6d46f0c4e"
related: []
---

## What happens

The PerpetualMachine token accepts a signed permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps permit working. At the block one other contract holds all the supply but the token's own 558 wei.

## Evidence

- [permit](https://etherscan.io/address/0x0d0f7db6aa805dcc5db838690474a7a987da2509#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x0d0f7db6aa805dcc5db838690474a7a987da2509#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

PerpetualMachine (PunkStrategy.sol) is a Solady ERC20 with an owner; it does not override permit. Solady's permit (ERC20.sol, lines 389-467) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals the owner argument (line 454); there is no ERC-1271 branch and no flag that turns permit on or off, so no one can close or open it. approve (lines 186-206) writes the allowance of msg.sender directly. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; approve and transfer by direct call stay open. At block 26,438,999 totalSupply is 1e27; the token itself holds 558 wei and 0x000000000004444c5dc75cb358380d2e3de08a90 holds the rest, so no other account holds the token at the block, though anyone who acquires it later can use permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: Solady permit has none (lines 389-467), and PerpetualMachine defines no permit of its own.
- Ruled out: a fixed gas amount: the recovery call forwards gas() (line 448), so nothing fails with nobody migrating.
- Ruled out: a closed path: permit has no pause or switch; it runs for any holder with a valid signature before the deadline.
- Ruled out: unused implementation: the address is not a proxy and has its own state (owner, hook address set, full supply minted).
- Ruled out: Permit2: the token fixes Permit2's allowance at infinity; Permit2's own signature checks run at Permit2, not at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
