---
id: vaultv0-17fd8c3d-signed-shortcut-lost
format: 2
title: Vault share holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  name: VaultV0
  code: verified
  code_url: https://etherscan.io/address/0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00aa367b7692be05e47b9c461ff35410208158b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to switch integrations to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  file: contracts/VaultV0.sol
  line: 23
  has: contract VaultV0 is ERC4626, Ownable, OFTCore
  says: The vault inherits the share-token implementation.
  for:
  - what
- id: shares
  source: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  file: node_modules/solmate/src/mixins/ERC4626.sol
  line: 10
  has: abstract contract ERC4626 is ERC20
  says: Vault shares inherit the Solmate ERC20 implementation.
  for:
  - what
- id: permit
  source: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  file: node_modules/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: Permit requires ECDSA recovery of the holder and sets allowance without a contract-signature alternative.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  file: node_modules/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: Direct approve sets the caller's allowance without signature or vault-phase checks.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: construction
  source: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  file: contracts/VaultV0.sol
  lines:
  - 114
  - 133
  has: startEpoch(dateDeposits, dateTrading, dateEnd);
  says: The constructor configures this deployment and starts its first epoch.
  for:
  - notes
- id: supply
  call: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  fn: totalSupply()(uint256)
  is: 0
  says: The share supply is 0 at the block, without implying permanent closure.
  for:
  - notes
- id: epoch
  call: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  fn: getCurrentEpoch()(uint256)
  is: 1
  says: The deployment has epoch state at the block.
  for:
  - notes
- id: name
  call: '0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2'
  fn: name()(string)
  is: dgnDRV TEST
  says: This deployment has its own share-token name.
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
- who: r-17fd8c3d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19: migration to real code removes the ECDSA approval shortcut, while the same
    holder retains direct approve. Prepare integrations for direct calls. The reader checked concrete inheritance
    and the complete shared allowance path; the refuter agrees and no correction was needed.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The configured vault inherits Solmate permit and approve unchanged; only permit needs holder recovery, and neither approval path depends on vault phases or supply."
  claims: "1b317c9bc936c4d090dfbec320c37ae67dae88fd25e5b99ff648a80a097da5fe"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The configured vault inherits Solmate permit and approve unchanged; only permit needs holder recovery, and neither approval path depends on vault phases or supply."
  claims: "1b317c9bc936c4d090dfbec320c37ae67dae88fd25e5b99ff648a80a097da5fe"
related: []
---

## What happens

VaultV0 accepts signed share approvals through permit. Under EIP-8151, holders whose accounts take real code lose permit but keep direct approve. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2#code) recovers the holder and writes its allowance.
- [approve](https://etherscan.io/address/0x17fd8c3d1e0379cf6b1dace21750e624eb9573c2#code) writes the caller's allowance without a signature.

## Reviewer notes

### Mechanism

VaultV0 inherits ERC4626 and its Solmate ERC20. Neither permit nor approve is overridden. ERC20 permit checks the deadline, hashes the domain, owner, spender, value, nonce and deadline, recovers the owner, requires a matching non-null recovery, then sets allowance. No ERC-1271 fallback exists. EIP-8151 prevents that recovery after the holder adopts real code, but approve writes the same allowance for msg.sender. Neither approval function depends on the vault's funding, custody, whitelist or supply guards. At the block totalSupply is 0 and getCurrentEpoch is 1; zero supply is not evidence of non-use or permanent closure. The constructor configures the vault directly. This assessment concerns share approvals, not deposits, redemption availability or the underlying asset's own permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: the complete permit body has none.
- Ruled out: Permanent closure: permit and approve have no vault phase or whitelist guard; approval does not require a share balance.
- Ruled out: Implementation-only removal: this is constructor-configured code, with its own name and epoch state; supply alone does not establish retirement.
- Ruled out: A funds-locking claim: direct approve remains available; no claim is made about immediate redeemability.
- Ruled out: A rated replay claim: the dossier contains no replay, and no execution reproduction is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
