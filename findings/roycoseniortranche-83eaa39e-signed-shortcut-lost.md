---
id: roycoseniortranche-83eaa39e-signed-shortcut-lost
format: 2
title: Senior tranche holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83eaa39ea8b8120e42bc7db3acd0950e1f7c19d5'
  name: RoycoSeniorTranche
  code: verified
  code_url: https://etherscan.io/address/0x1211700871090a2e0e133657c3f0a075791f3d16#code
  proxy_of: '0x1211700871090a2e0e133657c3f0a075791f3d16'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch integrations from permit to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: proxy
  storage: '0x83eaa39ea8b8120e42bc7db3acd0950e1f7c19d5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001211700871090a2e0e133657c3f0a075791f3d16'
  says: The proxy selects the reviewed implementation.
  for:
  - notes
- id: supply
  call: '0x83eaa39ea8b8120e42bc7db3acd0950e1f7c19d5'
  fn: totalSupply()(uint256)
  is: 1252295330956
  says: This proxy has shares issued at the pinned block.
  for:
  - what
- id: name
  call: '0x83eaa39ea8b8120e42bc7db3acd0950e1f7c19d5'
  fn: name()(string)
  is: Royco Senior Tranche srRoyUSDC
  says: The proxy identifies its senior tranche shares.
  for:
  - notes
- id: domain
  call: '0x83eaa39ea8b8120e42bc7db3acd0950e1f7c19d5'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x8f59b04a7bd4c885af0758dd438819ceff55785076742e1a898e205c03221aa6'
  says: The proxy exposes the permit domain separator.
  for:
  - notes
- id: inherit
  source: '0x1211700871090a2e0e133657c3f0a075791f3d16'
  file: src/tranches/base/RoycoVaultTranche.sol
  line: 25
  has: abstract contract RoycoVaultTranche is IRoycoVaultTranche, RoycoBase, ERC20BurnableUpgradeable, ERC20PermitUpgradeable
  says: Tranche shares inherit the permit extension.
  for:
  - what
- id: permit
  source: '0x1211700871090a2e0e133657c3f0a075791f3d16'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit checks deadline and nonce-bound signature against owner then sets allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1211700871090a2e0e133657c3f0a075791f3d16'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 185
  - 205
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses ecrecover and rejects a failed recovery, without ERC-1271.
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1211700871090a2e0e133657c3f0a075791f3d16'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approve writes the caller's allowance without signature validation.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x1211700871090a2e0e133657c3f0a075791f3d16'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 309
  has: $._allowances[owner][spender] = value;
  says: Allowance writes check addresses, not pause status or the kernel hook.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: context
  source: '0x1211700871090a2e0e133657c3f0a075791f3d16'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/ContextUpgradeable.sol
  lines:
  - 23
  - 25
  has: return msg.sender;
  says: Direct approval identifies its caller as msg.sender.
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
- who: r-83eaa39e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Royco senior tranche proxy has issued shares and inherits permit beside direct approve. Both update
    allowances without the kernel transfer hook or a pause modifier. INFORMATIONAL PQ-19; holders should prepare
    direct approvals before migration to real code. Author and refuter agree; no correction or executed replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy target and issued shares match the tranche; inherited permit and direct approve write allowance without invoking the kernel transfer hook."
  claims: "9e752db6e724b646605f27e4e13219a2cfbea4cb88626cfeef6beca9ef417ebb"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy target and issued shares match the tranche; inherited permit and direct approve write allowance without invoking the kernel transfer hook."
  claims: "9e752db6e724b646605f27e4e13219a2cfbea4cb88626cfeef6beca9ef417ebb"
related: []
---

## What happens

This senior tranche has shares issued and accepts signed approvals through permit. Under EIP-8151, holders whose accounts take real code lose permit but retain direct approve. EIP-7702 delegations keep the signed path.

## Evidence

- [permit](https://etherscan.io/address/0x1211700871090a2e0e133657c3f0a075791f3d16#code) recovers the holder's signature and sets an allowance.
- [approve](https://etherscan.io/address/0x1211700871090a2e0e133657c3f0a075791f3d16#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot selects RoycoSeniorTranche, which inherits RoycoVaultTranche and ERC20PermitUpgradeable. permit checks the deadline, consumes the owner's nonce, hashes the EIP-712 message and calls ECDSA.recover. It requires the recovered signer to equal the supplied owner before _approve writes the allowance. ECDSA rejects an empty recovery. There is no ERC-1271 branch. approve uses msg.sender and reaches the same allowance write. Neither approval path invokes _update, the kernel screening hook, restricted, or a pause modifier. The permit path has no sale phase, supply cap or external guard. This proxy has totalSupply 1252295330956 at the pinned block. Source-based migration assessment only; no fork execution is claimed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Unused implementation: the reviewed address is the proxy; its implementation slot, token name, domain separator and issued supply were read independently at the pinned block.
- Ruled out: Direct path absent: inherited approve and _approve are not overridden; _msgSender returns msg.sender. The kernel's screening hook affects balance updates, not allowance writes.
- Ruled out: Stored operator key or delayed voucher: permit compares recovery with the owner argument and sets the allowance in the same call. This is a holder shortcut, not an operator rotation notice.
- Ruled out: ERC-1271 fallback: the entire permit/recover path has none. EIP-7702 delegation remains exempt under the study's EIP-8151 specification.
- Ruled out: Activation gas finding: source uses Solidity ecrecover without an explicit fixed gas budget; the dossier supplies no replay of this address. No sender-gas failure is asserted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
