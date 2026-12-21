---
id: yearnv3vault-af71a4f5-signed-shortcut-lost
format: 2
title: SKY-1 yVault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code
  proxy_of: '0xd8063123bba3b480569244ae66bfe72b6c84b00d'
  copies: 130
  family: d80a917371b4daca2cf5920033f1a77a
  upgradeable: 'no'
value:
  usd: 32344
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
  - action
  - evidence-1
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
  code: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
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
  call: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
  fn: name()(string)
  is: SKY-1 yVault
  says: the vault's name at the block
  for:
  - what
- id: shutdown
  call: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
  fn: isShutdown()(bool)
  is: 'true'
  says: the vault is shut down
  for:
  - what
- id: idle
  call: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
  fn: totalIdle()(uint256)
  is: '608739689268181364633562'
  says: 608,739 SKY sit idle in the vault
  for:
  - what
  - whose
- id: shares
  call: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
  fn: totalSupply()(uint256)
  is: '537781660832607597258494'
  says: 537,781 shares are outstanding
  for:
  - whose
- id: shares-before
  call: '0xaf71a4f5d93fb88b24c67760bcf9688a6c3a54d4'
  fn: totalSupply()(uint256)
  at: 26348999
  is: '538423021619159201580509'
  says: the supply was higher 90,000 blocks earlier, so holders still withdraw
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (YearnV3Vault.vy:385-387) with no ERC-1271; approve (line 1880) stays open; clone and shares confirmed."
  claims: "f85915f4d6ecc87db2fd66a12a15a492ef435ea59e0789da535d8289db4fee25"
related: []
---

## What happens

This Yearn V3 vault, SKY-1 yVault, is shut down and holds 608,739 SKY of idle deposits. Holders approve spenders by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd8063123bba3b480569244ae66bfe72b6c84b00d#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

This address is a 45-byte minimal clone of the Yearn V3 vault code at 0xd806...b00d, the same code as the parent card's vault. permit calls _permit (YearnV3Vault.vy lines 357-392): it asserts ecrecover equals the owner (lines 385-387), then sets the allowance (line 389). approve (line 1880) sets msg.sender's allowance with no signature. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; approve stays open. This deployment differs from the parent: it is SKY-1 yVault with SKY as asset, shut down, no debt, all assets idle, no deposits accepted. Shares still exist and transfer, so permit still matters to holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the vault code.
- Ruled out: an address not in use: 537,781 shares are outstanding and the supply fell between blocks 26,348,999 and 26,438,999.
- Ruled out: a different product from the parent: the parent is Teller USDC with USDC lent to strategies; this one is SKY-1 yVault, shut down, with SKY asset.
- Ruled out: an upgrade: the clone's 45-byte code fixes the implementation it delegates to.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
