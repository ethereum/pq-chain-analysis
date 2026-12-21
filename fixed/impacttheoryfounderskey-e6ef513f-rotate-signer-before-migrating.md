---
id: impacttheoryfounderskey-e6ef513f-rotate-signer-before-migrating
format: 2
title: 'ImpactTheoryFoundersKey: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Its public sale is off. If the owner turns it on, a signer with real code stops mints; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  name: ImpactTheoryFoundersKey
  code: verified
  code_url: https://etherscan.io/address/0xe6ef513f7429d92cb54ebd4c14026aeb90849a78#code
  copies: 1
  upgradeable: 'no'
  admin: '0x681ea99a65e6f392f0f5276af396ae8cad140e6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 100
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  file: ImpactTheoryFoundersKey.sol
  line: 2690
  has: return signerAddress == _hash.recover(_signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  file: ImpactTheoryFoundersKey.sol
  line: 2555
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4a2034e724034f31b46117d918e789c42ebe0cf2'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  file: ImpactTheoryFoundersKey.sol
  lines:
  - 2034
  - 2038
  has: owner() == _msgSender() || publicSaleActive,
  says: mint runs for anyone but the owner only while the public sale is active, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-guard
  source: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  file: ImpactTheoryFoundersKey.sol
  line: 2328
  has: ') public payable whenOwnerOrPublicSaleActive {'
  says: mint carries that guard
  for:
  - what
  - evidence-1
  - notes
- id: sale-off
  call: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  fn: publicSaleActive()(bool)
  is: 'false'
  says: the public sale is not active at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  file: ImpactTheoryFoundersKey.sol
  line: 2090
  has: function togglePublicSaleActive() external onlyOwner {
  says: the owner can turn the public sale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xe6ef513f7429d92cb54ebd4c14026aeb90849a78'
  fn: owner()(address)
  is: '0x681ea99a65e6f392f0f5276af396ae8cad140e6d'
  says: the owner can turn the sale on and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x681ea99a65e6f392f0f5276af396ae8cad140e6d'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x681ea99a65e6f392f0f5276af396ae8cad140e6d'
  min: 1
  says: the owner has sent transactions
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is guarded by whenOwnerOrPublicSaleActive (2034-2038), publicSaleActive false; owner can toggle it on and setSignerAddress; no 1271"
  claims: "2c044990c4c165de8ac2b8b982d4a53ebbdc46d588a8b791f4c58c4aa8d61e86"
related: []
---

## What happens

ImpactTheoryFoundersKey's signed mint is dormant: buyers mint only while the public sale is on, and it is off. Once the owner turns it on, mints need the stored signer's ECDSA signature and fail if that signer takes real code; EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xe6ef513f7429d92cb54ebd4c14026aeb90849a78#code) runs for buyers only while the public sale is active, then checks an ECDSA signature against the stored signer.
- [togglePublicSaleActive and setSignerAddress](https://etherscan.io/address/0xe6ef513f7429d92cb54ebd4c14026aeb90849a78#code) turn the sale on and replace the signer; only the owner can call them.
- The public sale is off; the owner is [0x681e…0e6d](https://etherscan.io/address/0x681ea99a65e6f392f0f5276af396ae8cad140e6d), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (ImpactTheoryFoundersKey.sol, line 2685) recovers a signer on line 2690 and tests it on line 2690 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (ImpactTheoryFoundersKey.sol, line 2555) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleActive is false, so whenOwnerOrPublicSaleActive (line 2034) refuses mint for every caller but the owner, whose own mints do not replace the buyers' path. The owner, an account without code that has sent transactions, can turn the sale on with togglePublicSaleActive (line 2090); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the public sale switched off and the owner's togglePublicSaleActive that reopens it; migration notice and rating stand.
