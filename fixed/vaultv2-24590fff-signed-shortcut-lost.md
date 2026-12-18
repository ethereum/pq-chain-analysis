---
id: vaultv2-24590fff-signed-shortcut-lost
format: 2
title: Vault share permits stop for holders moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses signed approvals, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x24590fffe922bb0756964209e8cb9226069ee3b6#code
  copies: 2
  family: 9f0ab1cfba3d35be50d544bd09c8687e
  admin: '0xf48c0d820bb546fc6c8ee0f5f28598b2baba3e0a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to switch integrations to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 827
  - 841
  has: require(recoveredAddress != address(0) && recoveredAddress == _owner, ErrorsLib.InvalidSigner());
  says: The deadline and nonce-bound permit requires ECDSA recovery of the holder and then writes its allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 820
  - 824
  has: allowance[msg.sender][spender] = shares;
  says: Direct approve sets the caller's share allowance without signature validation or gates.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: A read-only simulation of direct approve returns true at the pinned block.
  for:
  - action
  - evidence-2
- id: supply
  call: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  fn: totalSupply()(uint256)
  is: 0
  says: There are no outstanding shares at the pinned block.
  for:
  - what
- id: owner
  call: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  fn: owner()(address)
  is: '0xf48c0d820bb546fc6c8ee0f5f28598b2baba3e0a'
  says: The deployment returns its configured owner.
  for:
  - notes
- id: asset
  call: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: The deployment's immutable asset is USDC.
  for:
  - notes
- id: construction
  source: '0x24590fffe922bb0756964209e8cb9226069ee3b6'
  file: lib/vault-v2/src/VaultV2.sol
  lines:
  - 253
  - 263
  has: owner = _owner;
  says: The constructor assigns the asset and owner directly to this deployment.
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
- who: r-24590fff, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-150, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: VaultV2 share permits depend on holder recovery while direct approve sets the same allowance. Pinned
    supply is absent but neither path has a supply or share gate. INFORMATIONAL PQ-19; use direct approve before
    moving to real code. The refuter agrees. Removed the unnecessary multicall assertion from the mechanism because
    its check was not included.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constructor and pinned asset identify this deployment; permit and direct approve write the same allowance without a supply or share gate."
  claims: "04a85aafb5f2df50f7c4a7df8158699c6deb8925cb536bd20bc9723e28b23467"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constructor and pinned asset identify this deployment; permit and direct approve write the same allowance without a supply or share gate."
  claims: "04a85aafb5f2df50f7c4a7df8158699c6deb8925cb536bd20bc9723e28b23467"
related: []
---

## What happens

VaultV2 sets share allowances through signed permits. Under EIP-8151, a holder moving to real code loses permit but keeps direct approve; an EIP-7702 delegation keeps working. The vault has no outstanding shares at the block.

## Evidence

- [Permit](https://etherscan.io/address/0x24590fffe922bb0756964209e8cb9226069ee3b6#code) requires ECDSA recovery to match the holder before setting its allowance.
- [Approve](https://etherscan.io/address/0x24590fffe922bb0756964209e8cb9226069ee3b6#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

permit checks the caller-supplied deadline, increments the holder's nonce and hashes the holder, spender, shares, nonce and deadline with the chain-specific vault domain. It requires ecrecover to return the holder before updating allowance. EIP-8151 rejects recovery for a holder with real code. approve updates the same allowance for msg.sender without recovery. Neither allowance setter invokes a share gate or depends on a balance or supply threshold. totalSupply is 0 at the pinned block; this does not disable either allowance setter. The constructor configures this deployment directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the complete permit body has no contract-signature branch or external validation call.
- Ruled out: Permanently closed path: permit has a per-request deadline and nonce, not a global pause, cap or sale phase. No stored operator signer is used.
- Ruled out: Direct-path refutation: approve provides the same allowance update, confirming the migration-notice classification rather than a locked exit.
- Ruled out: Unused implementation: constructor assigns the owner and asset here; pinned calls return the configured owner and USDC asset. This is not a proxy template requiring initialization.
- Ruled out: Fixed gas or activation-only evidence: source uses Solidity ecrecover without an explicit gas budget; the dossier contains no replay or transaction evidence to establish a separate sender-gas issue.
- Ruled out: No claims about all asset holdings, other copies, historical use or successful signed transactions are made. The supply read does not establish any such claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
