---
id: marrystrgtvault-1d50f44b-signed-shortcut-lost
format: 2
title: Vault share permits stop for holders migrating to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder migrating to real code loses signed approval, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  name: MarryStrgtVault
  code: verified
  code_url: https://etherscan.io/address/0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975#code
  copies: 4
  family: b9a2a104c17dfa7fc814397775eb00ee
  upgradeable: 'no'
  admin: '0x4bfa154b86d4a1854af6547684129561c852fbdc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to switch integrations to direct approve before migrating their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  file: solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: Permit checks deadline and nonce-bound ECDSA recovery before setting allowance; no ERC-1271 fallback or
    supply guard.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  file: solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: Direct approve sets the caller's allowance without signature recovery or other guards.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherit
  source: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  file: contracts/MarryStrgtVault.sol
  lines:
  - 15
  - 16
  has: contract MarryStrgtVault is ERC4626, Owned
  says: This deployed vault inherits the share-token implementation through ERC4626.
  for:
  - what
- id: base
  source: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  file: solmate/src/mixins/ERC4626.sol
  line: 10
  has: abstract contract ERC4626 is ERC20
  says: ERC4626 inherits the ERC20 share token's permit and approve.
  for:
  - notes
- id: supply
  call: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  fn: totalSupply()(uint256)
  is: 0
  says: No vault shares are outstanding at the block.
  for:
  - what
- id: assets
  call: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  fn: totalAssets()(uint256)
  is: 0
  says: The vault's accounting reports zero totalAssets, not a complete asset inventory.
  for:
  - notes
- id: direct
  call: '0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: A read-only direct approve call succeeds at the block.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1d50f44b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MarryStrgtVault inherits the share-token permit and direct approval without overrides. Zero shares
    and accounting assets do not gate allowance writes and imply no complete asset inventory. PQ-19 INFORMATIONAL
    depends on holder migration; prepare direct approve. No correction or replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The vault inherits the checked permit and direct approve without overrides; both write allowance independently of supply and underlying asset accounting."
  claims: "ba36fdda5fbf500f8926d09d24aafa9730a15d73ffa8bb64797c36166dc5cd27"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The vault inherits the checked permit and direct approve without overrides; both write allowance independently of supply and underlying asset accounting."
  claims: "ba36fdda5fbf500f8926d09d24aafa9730a15d73ffa8bb64797c36166dc5cd27"
related: []
---

## What happens

This vault has no shares outstanding at the block. Its share permit checks the holder's ECDSA signature; under EIP-8151, holders moving to real code lose permit but retain direct approve. An EIP-7702 delegation keeps the signed path.

## Evidence

- [permit](https://etherscan.io/address/0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975#code) requires recovery of the holder before setting an allowance.
- [approve](https://etherscan.io/address/0x1d50f44b26f91cbd6958ef8abfbffedd12bcd975#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

MarryStrgtVault inherits ERC4626, which inherits ERC20. Neither overrides permit or approve. ERC20 permit checks the deadline and hashes the domain, holder, spender, value and holder nonce; it recovers an ECDSA address and requires a nonzero match to the holder before assigning allowance. There is no ERC-1271 fallback. Under EIP-8151 a holder taking real code cannot satisfy this recovery, whereas approve assigns the same allowance for msg.sender without recovery. Permit has no pause, role, balance or supply guard and calls no external contract other than recovery. Supply and totalAssets both read 0 at the block; these do not gate approvals. This notice concerns share allowances, not the underlying asset's permit or deposit/withdrawal availability.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 fallback: absent throughout the complete permit body.
- Ruled out: Permanent closure: permit is not gated by supply, vault assets, an administrator or a pause. Direct approve returned true in a read-only call at the block.
- Ruled out: A stored operator signer: permit instead checks the holder supplied in each call.
- Ruled out: A rated signature recheck: the allowance can also be changed directly by its holder through approve.
- Ruled out: No replay was supplied in this dossier; no executed EIP-8151 failure or sender-gas finding is claimed. No claim that the vault holds no assets is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
