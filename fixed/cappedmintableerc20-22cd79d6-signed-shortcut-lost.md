---
id: cappedmintableerc20-22cd79d6-signed-shortcut-lost
format: 2
title: Recycle holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses permit, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22cd79d6d91155fb739bca7a91f41bb7e2f7359d'
  name: CappedMintableERC20
  code: verified
  code_url: https://etherscan.io/address/0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e#code
  proxy_of: '0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e'
  copies: 2
  family: c0ceedd601e6a30a4f6f5059e41be60a
  upgradeable: 'no'
  admin: '0xd406056470a454513946b05980e330aa3822c0cf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch integrations to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x22cd79d6d91155fb739bca7a91f41bb7e2f7359d'
  has: 363d3d373d3d3d363d73f7e55cdbfc0807bac883ca2e9ebb574d0074016e5af43d82803e903d91602b57fd5bf3
  says: The clone runtime delegates to the reviewed implementation.
  for:
  - notes
- id: name
  call: '0x22cd79d6d91155fb739bca7a91f41bb7e2f7359d'
  fn: name()(string)
  is: Recycle
  says: The token identifies itself as Recycle.
  for:
  - what
- id: supply
  call: '0x22cd79d6d91155fb739bca7a91f41bb7e2f7359d'
  fn: totalSupply()(uint256)
  is: 24000000000000000000
  says: The clone has issued token supply at the pinned block.
  for:
  - notes
- id: domain
  call: '0x22cd79d6d91155fb739bca7a91f41bb7e2f7359d'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x8e4e31f535bf8314e5265155cec92e490a4b3486765b538ce291c41833f311d5'
  says: The clone exposes its permit domain at the pinned block.
  for:
  - notes
- id: permit
  source: '0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e'
  file: '@openzeppelin/minter_contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit checks the deadline, nonce-bound digest and recovered holder before writing an allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 128
  - 179
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses ecrecover and rejects an invalid recovery without consulting a signer contract.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e'
  file: '@openzeppelin/minter_contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approve writes the caller's allowance without recovering a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e'
  file: '@openzeppelin/minter_contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 275
  - 309
  has: $._allowances[owner][spender] = value;
  says: The shared approval writer validates the addresses and stores the allowance without a balance or cap check.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: context
  source: '0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e'
  file: '@openzeppelin/minter_contracts-upgradeable/utils/ContextUpgradeable.sol'
  lines:
  - 23
  - 25
  has: return msg.sender;
  says: The direct approval caller is msg.sender.
  for:
  - evidence-2
- id: template
  source: '0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e'
  file: contracts/minter_contracts/templates/CappedMintableERC20.sol
  lines:
  - 9
  - 39
  has: contract CappedMintableERC20 is Initializable, ERC20CappedUpgradeable, ERC20PermitUpgradeable, OwnableUpgradeable
  says: The implementation inherits permit and direct approvals without overriding them.
  for:
  - notes
- id: direct-call
  call: '0x22cd79d6d91155fb739bca7a91f41bb7e2f7359d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: A read-only direct approval call succeeds at the pinned block.
  for:
  - evidence-2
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
- who: r-22cd79d6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Recycle permit uses holder recovery while direct approve writes the same allowance. Source inheritance,
    clone code and pinned token state support an INFORMATIONAL PQ-19 notice; the mint cap does not guard approvals.
    Integrations should use direct approval before holders migrate to real code. The refuter agrees; no correction
    or replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone code, supply and domain identify the token; inherited permit and direct approve share an allowance writer with no supply or cap guard."
  claims: "81b3ab121343a39e6ca3bf52f627bc14ee591846fd7128049986afe83bccd5a3"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone code, supply and domain identify the token; inherited permit and direct approve share an allowance writer with no supply or cap guard."
  claims: "81b3ab121343a39e6ca3bf52f627bc14ee591846fd7128049986afe83bccd5a3"
related: []
---

## What happens

Recycle lets holders approve token spending by signature. Under EIP-8151, holders moving to real code lose permit but can still call approve directly. An EIP-7702 delegation keeps the signed path.

## Evidence

- [permit](https://etherscan.io/address/0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e#code) recovers the holder's signature before setting an allowance.
- [approve](https://etherscan.io/address/0xf7e55cdbfc0807bac883ca2e9ebb574d0074016e#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The 45-byte clone delegates to CappedMintableERC20. Its inherited permit checks the deadline, consumes the holder's nonce, hashes the EIP-712 domain and permit fields, recovers with ECDSA and compares the result to the owner argument before _approve. ECDSA rejects a failed recovery. EIP-8151 therefore rejects signatures of holders with real code, but not EIP-7702 delegations. Direct approve uses msg.sender and the same allowance writer. That writer checks the two addresses and writes the allowance; neither balance nor mint cap gates approval. The clone has a token name, domain and nonzero supply at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: the complete permit and ECDSA path has none; unrelated interfaces in the source bundle are not inherited here.
- Ruled out: Unused implementation: this address is the clone, with its own token name and supply; its runtime embeds the implementation address.
- Ruled out: Permanent closure: permit has a caller-supplied deadline and a per-holder nonce, but no pause, sale phase or supply gate. The cap applies to minting, not approvals.
- Ruled out: Signature-only exit or later recheck: permit writes an allowance in the same call, while approve provides the direct alternative.
- Ruled out: Fixed recovery gas: the signature library uses Solidity ecrecover rather than an explicit fixed-gas assembly call. The dossier supplies no transaction replay to support a separate sender-gas claim.
- Ruled out: Asset ownership is not asserted: the scaffold's priced holdings do not establish ownership of every asset. No family-wide claim is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
