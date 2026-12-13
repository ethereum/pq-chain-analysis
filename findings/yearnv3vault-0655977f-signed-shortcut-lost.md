---
id: yearnv3vault-0655977f-signed-shortcut-lost
format: 2
title: Savings crvUSD vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code
  proxy_of: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  copies: 130
  family: d80a917371b4daca2cf5920033f1a77a
  upgradeable: 'no'
value:
  usd: 18535554
  whose: users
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
  says: a valid permit sets the owner's allowance for the spender
  for:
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
  code: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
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
- id: name
  call: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
  fn: name()(string)
  is: Savings crvUSD
  says: the vault's name at the block
  for:
  - what
- id: asset
  call: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
  fn: asset()(address)
  is: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  says: the vault's asset is crvUSD
  for:
  - what
- id: shares
  call: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
  fn: totalSupply()(uint256)
  is: '16683865189166512443057844'
  says: shares are outstanding
  for:
  - what
  - whose
- id: open-deposit
  call: '0x0655977feb2f289a4ab78af67bab0d17aab84367'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: any address may deposit
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (YearnV3Vault.vy:385-387) beside direct approve (line 1880); no ERC-1271 selectors; fits PQ-19; the other card is a different address."
  claims: "a4697e993068cc0db656967d48a98f95fa90e556cd7159bb62be1f15b89655fb"
related: []
---

## What happens

This Yearn V3 vault, Savings crvUSD, holds crvUSD for its share holders; a holder sets a spender's allowance by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code at 0xd806...b00d, named Savings crvUSD, asset crvUSD. _permit (YearnV3Vault.vy lines 357-392) asserts ecrecover equals the owner named in the call (lines 385-387), then sets the allowance (line 389). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; a 7702 delegation still recovers. approve (line 1880) sets msg.sender's allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the vault code.
- Ruled out: an upgrade: the clone's 45-byte code fixes its implementation address.
- Ruled out: an address not in use: it has shares outstanding and idle assets at the block; this address is its own deployment (name and asset differ from the filed Teller USDC copy).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
