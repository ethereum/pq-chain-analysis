---
id: launchpad-70fe790e-rotate-signer-before-migrating
format: 2
title: 'Launchpad: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Only the owner, who signs, may launch. If it opens launches, a signer with real code breaks them; replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  name: Launchpad
  code: verified
  code_url: https://etherscan.io/address/0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x038c66bda2e892559295599c32d2c5831a448385'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setPriceSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  file: src/Launchpad.sol
  line: 520
  has: if (digest.recover(priceSignature) != priceSigner) revert BadPriceSignature();
  says: _verifyPrice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  file: src/Launchpad.sol
  line: 131
  has: function setPriceSigner
  says: setPriceSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  fn: priceSigner()(address)
  is: '0x038c66bda2e892559295599c32d2c5831a448385'
  says: The signer it keeps in storage is 0x038c66bda2e892559295599c32d2c5831a448385 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x038c66bda2e892559295599c32d2c5831a448385'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: only-factory
  source: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  file: src/Launchpad.sol
  line: 201
  has: 'onlyFactory'
  says: launch, which runs the price check, may be called only by the factory
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: factory
  call: '0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c'
  fn: factory()(address)
  is: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  says: The factory is 0x6392ec4e49cb786b1dc77848e580c90ce2c1de60
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: factory-launch
  source: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  file: src/TokenFactory.sol
  line: 183
  has: 'external payable canLaunch'
  says: createAndLaunch, the factory function that calls launch, needs canLaunch
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: launch-gate
  source: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  file: src/TokenFactory.sol
  line: 83
  has: 'if (!(publicLaunchEnabled || launchWhitelist[msg.sender])) revert LaunchNotAllowed();'
  says: Only a whitelisted caller may launch while public launch is off
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: public-off
  call: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  fn: publicLaunchEnabled()(bool)
  is: 'false'
  says: Public launch is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: owner-listed
  call: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  fn: launchWhitelist(address)(bool)
  args:
  - '0x038c66bda2e892559295599c32d2c5831a448385'
  is: 'true'
  says: The owner, who is also the signer, is whitelisted
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: whitelist-log
  logs: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  topic: '0xa78c56560de061737f73a0e71ef7683cb3ebb04a79a96719393627e03185e120'
  from: 25909281
  to: 25909281
  count: 1
  has: '038c66bda2e892559295599c32d2c5831a448385'
  says: At deployment the factory whitelisted the owner
  for:
  - notes
- id: public-setter
  source: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  file: src/TokenFactory.sol
  line: 124
  has: 'function setPublicLaunchEnabled(bool enabled) external onlyOwner'
  says: The factory owner can turn public launch on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: whitelist-setter
  source: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  file: src/TokenFactory.sol
  line: 129
  has: 'function setLaunchWhitelist(address account, bool allowed) external onlyOwner'
  says: The factory owner can whitelist other launchers
  for:
  - what
  - action
  - evidence-2
  - notes
- id: factory-owner
  call: '0x6392ec4e49cb786b1dc77848e580c90ce2c1de60'
  fn: owner()(address)
  is: '0x038c66bda2e892559295599c32d2c5831a448385'
  says: The factory owner is the launchpad owner and signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x038c66bda2e892559295599c32d2c5831a448385'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x038c66bda2e892559295599c32d2c5831a448385'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: launch onlyFactory (Launchpad.sol:201); factory gate needs publicLaunchEnabled (false) or whitelist (owner/signer only); _verifyPrice:520 the only recover"
  claims: "e0ea3d7342eb0985055364e2ebcdad7e218c0d240cb5bedee614ea9df22265ac"
related: []
---

## What happens

launch, which checks the price signature, is dormant for users: only the factory may call it, and the factory lets only whitelisted callers launch; just the owner, also the signer, is listed. If the owner opens launches, they need the signer's ECDSA signature and fail once it takes real code.

## Evidence

- [launch](https://etherscan.io/address/0x70fe790e16fa96a9cc74b90d5b5e917965a74b0c#code) runs only for its factory, then checks an ECDSA price signature against the stored signer.
- [setPublicLaunchEnabled and setLaunchWhitelist](https://etherscan.io/address/0x6392ec4e49cb786b1dc77848e580c90ce2c1de60#code) on the factory open launches; only its owner can call them.
- Public launch is off on factory [0x6392…de60](https://etherscan.io/address/0x6392ec4e49cb786b1dc77848e580c90ce2c1de60); its owner, the signer [0x038c…8385](https://etherscan.io/address/0x038c66bda2e892559295599c32d2c5831a448385), has no code.

## Reviewer notes

### Mechanism

_verifyPrice (src/Launchpad.sol, line 509) recovers a signer on line 520 and tests it on line 520 against the signer it keeps in storage (priceSigner() returns 0x038c66bda2e892559295599c32d2c5831a448385). Neither isValidSignature selector is in the code, so that account is never asked. setPriceSigner (src/Launchpad.sol, line 131) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: launch is onlyFactory (line 201); the factory 0x6392ec4e49cb786b1dc77848e580c90ce2c1de60 calls it only from createAndLaunch (line 183), gated at line 83 by publicLaunchEnabled (false) or launchWhitelist. Its one LaunchWhitelistUpdated, at deployment (block 25,909,281), lists the owner, who is the signer and the only launcher. The owner, an account without code that has sent transactions, can call setPublicLaunchEnabled (line 124) or setLaunchWhitelist (line 129); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that only the owner, who signs, may launch through the factory, and the factory setters that open launches; migration notice and rating stand.
