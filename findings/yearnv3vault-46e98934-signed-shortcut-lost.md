---
id: yearnv3vault-46e98934-signed-shortcut-lost
format: 2
title: Sturdy USDC vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46e9893422b9ae9246793489433f72c548cb2455'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code
  proxy_of: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  copies: 130
  family: d80a917371b4daca2cf5920033f1a77a
  upgradeable: 'no'
value:
  usd: 2911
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
  code: '0x46e9893422b9ae9246793489433f72c548cb2455'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0x46e9893422b9ae9246793489433f72c548cb2455'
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
  - what
- id: name
  call: '0x46e9893422b9ae9246793489433f72c548cb2455'
  fn: name()(string)
  is: Sturdy USDC-taoUSD bridge vault
  says: the vault's name at the block
  for:
  - what
- id: idle
  call: '0x46e9893422b9ae9246793489433f72c548cb2455'
  fn: totalIdle()(uint256)
  is: '2912102670'
  says: 2,912 USDC sit idle in the vault
  for:
  - what
- id: supply-now
  call: '0x46e9893422b9ae9246793489433f72c548cb2455'
  fn: totalSupply()(uint256)
  is: '2912102670'
  says: shares outstanding at the block
  for:
  - what
- id: supply-old
  call: '0x46e9893422b9ae9246793489433f72c548cb2455'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '2912102670'
  says: the same share supply at block 26,000,000
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (YearnV3Vault.vy:385-387) with no ERC-1271; approve (1880) stays direct, which is PQ-19; no other card at this address."
  claims: "bdb9cf6d57baf11e389ad5f1b394136372666a4b811cbc9f895b79fb1849d4ac"
related: []
---

## What happens

This vault, Sturdy USDC-taoUSD bridge vault, holds 2,912 USDC idle; a holder approves a spender of its shares by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works. Its share supply has not moved since block 26,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code at 0xd806...b00d. _permit (YearnV3Vault.vy lines 357-392) hashes the EIP-2612 struct and asserts ecrecover equals the owner (385-387), then sets the allowance (389). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts; approve (1880) sets msg.sender's allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the vault code.
- Ruled out: an upgrade: the clone's 45-byte code fixes the implementation it delegates to.
- Ruled out: a fixed gas amount on the recovery: _permit calls the ecrecover builtin with no constant gas.
- Ruled out: the parent card's vault (Teller USDC): this address has its own name, supply and idle USDC; the parent's state is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
