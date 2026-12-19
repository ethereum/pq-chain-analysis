---
id: yearnv3vault-89e93172-signed-shortcut-lost
format: 2
title: Savings USDaf vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code
  proxy_of: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  copies: 130
  family: d80a917371b4daca2cf5920033f1a77a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  file: YearnV3Vault.vy
  lines:
  - 385
  - 387
  has: ) == owner, "invalid signature"
  says: permit asserts that the ecrecover result equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  file: YearnV3Vault.vy
  line: 389
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance
  for:
  - justification
  - what
- id: approve-direct
  source: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  file: YearnV3Vault.vy
  line: 1880
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: clone
  code: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  bytes: 45
  says: the address is a 45-byte minimal clone
  is: contract
  for:
  - notes
- id: clone-target
  bytecode: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  has: d8063123bba3b480569244ae66bfe72b6c84b00d
  says: the clone delegates to the Yearn V3 vault code at 0xd806...b00d
  for:
  - notes
- id: no-1271
  bytecode: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  has: 1626ba7e
  absent: true
  says: the vault code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  has: 20c13b0b
  absent: true
  says: the vault code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the vault code
  for:
  - notes
- id: name
  call: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  fn: name()(string)
  says: the vault's name at the block
  is: Savings USDaf
  for:
  - what
- id: shares
  call: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  fn: totalSupply()(uint256)
  says: 4,631 shares are outstanding
  is: '4631953189867120376523'
  for:
  - what
- id: debt
  call: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  fn: totalDebt()(uint256)
  says: 2,193 USDaf are lent to strategies
  is: '2193661565899309847487'
  for:
  - what
- id: idle
  call: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  fn: totalIdle()(uint256)
  says: 2,783 USDaf sit idle in the vault
  is: '2783483886521175677493'
  for:
  - what
- id: not-shutdown
  call: '0x89e93172aef8261db8437b90c3dcb61545a05317'
  fn: isShutdown()(bool)
  says: the vault is not shut down
  is: 'false'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (YearnV3Vault.vy:385-387) with no ERC-1271 path; approve (line 1880) sets msg.sender's allowance directly, matching PQ-19."
  claims: "36b423146c20e679bc5e4d99d2d6e9f8cc8666f801ebc2dd7afeeff87a28fb78"
related: []
---

## What happens

This Yearn V3 vault, Savings USDaf, holds 4,977 USDaf for its share holders, who approve a spender by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code (3.0.4) at 0xd806...b00d, named Savings USDaf. permit calls _permit, which asserts ecrecover equals the owner (lines 385-387), then sets the allowance (line 389). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; a 7702 delegation still recovers. approve (line 1880) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector is in the vault code.
- Ruled out: an upgrade: the clone's 45-byte code fixes the implementation address.
- Ruled out: not the parent card's vault (Teller USDC): this one has its own name, asset (USDaf), supply and balances, and maxDeposit(0xdead) reads 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
