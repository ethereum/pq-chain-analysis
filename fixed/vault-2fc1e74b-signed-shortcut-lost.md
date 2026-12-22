---
id: vault-2fc1e74b-signed-shortcut-lost
format: 2
title: Tholgar vault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for holders whose accounts take real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25e8df030507c6d9a4d0035831c35c016d9031c2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell thWAR holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 357
  - 359
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 172
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: name
  call: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  fn: name()(string)
  args: []
  is: Tholgar Warlord Vault
  says: the token names itself Tholgar Warlord Vault
  for:
  - what
- id: supply
  call: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  fn: totalSupply()(uint256)
  args: []
  is: '11957379413136902219912'
  says: about 11,957 vault shares exist at the block, so there are holders
  for:
  - what
- id: no-proxy
  storage: '0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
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
- who: r-2fc1e74b1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tholgar Warlord Vault share token thWAR (about 11,957 in supply): Solady permit is ecrecover only,
    no ERC-1271; approve returns true at the block: PQ-19 INFORMATIONAL notice (the old LOW came from a template).
    Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solady permit (ERC20.sol:351-359) must recover the named owner and Vault does not override it; approve (line 172) grants the same allowance; permit carries no pause guard"
  claims: "5f328dfb848e62d9bbec1e0f5305f4c4a55fd66e7ddff11af9a06c609a1dc875"
related: []
---

## What happens

The Tholgar Warlord Vault share token (thWAR) lets a holder grant an allowance by an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x2fc1e74bc8a6d15fe768c10c2ede7d6d95ec27e9#code) recovers the signer with ecrecover and reverts unless it equals the owner named; approve needs no signature.

## Reviewer notes

### Mechanism

Vault inherits Solady ERC4626, which inherits Solady ERC20; Vault does not override permit. permit (ERC20.sol lines 303-372) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 351), and reverts with InvalidPermit unless the result equals the owner argument (line 357), then sets the allowance. There is no ERC-1271 path. approve (line 172) sets the caller's allowance directly. Under EIP-8151 a holder whose account has real code gets no address back, so permit reverts for it; approve still works. totalSupply at the block is about 11,957 thWAR, so holders exist. The vault is not paused, and permit is not gated by the pause anyway.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 351), so the higher recovery price breaks nothing by itself.
- Ruled out: an ERC-1271 path: Vault's own sources contain no permit or isValidSignature; permit is Solady's unmodified one.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the scaffold found no delegatecall; the vault is its own address.
- Ruled out: copies: the dossier lists none and no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
