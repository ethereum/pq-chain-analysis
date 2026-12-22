---
id: upgrademodule-46547fbf-rotate-signer-before-migrating
format: 2
title: 'UpgradeModule: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Upgrades are switched off. If the owner turns them on, a signer with real code breaks them; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  name: UpgradeModule
  code: verified
  code_url: https://etherscan.io/address/0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc5e38233cc0d7cff9340e6139367aba498ec9b18'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  file: contracts/UpgradeModule.sol
  line: 144
  has: ECDSA.recover(message, sig) == signVerifier,
  says: upgradeDroid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  file: contracts/UpgradeModule.sol
  line: 72
  has: function setSignVerifier
  says: setSignVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active-condition
  source: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  file: '/contracts/UpgradeModule.sol'
  line: 122
  has: 'require(_isUpgradeActive, "Upgrade not active");'
  says: 'An upgrade runs only while upgrades are active'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: inactive
  call: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  fn: 'getUpgradeState()(bool)'
  is: false
  says: 'Upgrades are off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: active-setter
  source: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  file: '/contracts/UpgradeModule.sol'
  lines:
  - 67
  - 68
  has: 'function flipUpgradeState() external onlyOwner {'
  says: 'The owner can turn upgrades on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02'
  fn: 'owner()(address)'
  is: '0xc5e38233cc0d7cff9340e6139367aba498ec9b18'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xc5e38233cc0d7cff9340e6139367aba498ec9b18'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xc5e38233cc0d7cff9340e6139367aba498ec9b18'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: upgradeDroid requires ECDSA.recover == stored signVerifier (UpgradeModule.sol:144), no 1271 selector in code; owner-only setSignVerifier (line 72) rotates it, owner is a live EOA."
  claims: "ea850138d86d4b4494ed198e575984953b123284772a684b287a375b70f67cc7"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: upgradeDroid checks ECDSA against signVerifier (UpgradeModule.sol:144); upgrades off; owner EOA can flipUpgradeState and setSignVerifier (:67,:72); no 1271"
  claims: "e57417490745347211524e1938fccb9c96708fa1a501e48b1f8c4775224173d6"
related: []
---

## What happens

UpgradeModule's droid upgrade, its only signed function, is switched off. The owner can turn it on; then upgrades need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [upgradeDroid](https://etherscan.io/address/0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02#code) runs only while upgrades are active and checks an ECDSA signature against the stored signer.
- [flipUpgradeState and setSignVerifier](https://etherscan.io/address/0x46547fbf891fbcdcd2cd565260e6273bfe6a6f02#code) turn upgrades on and replace the signer; only the owner can call them.
- Upgrades are off; the owner is [0xc5e3…9b18](https://etherscan.io/address/0xc5e38233cc0d7cff9340e6139367aba498ec9b18), an account without code.

## Reviewer notes

### Mechanism

upgradeDroid (contracts/UpgradeModule.sol, line 113) recovers a signer on line 144 and tests it on line 144 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignVerifier (contracts/UpgradeModule.sol, line 72) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getUpgradeState() is false and upgradeDroid (line 122) needs it true. The owner, an account without code that has sent transactions, can turn it on with flipUpgradeState (line 67); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states upgrades switched off and the owner's flipUpgradeState that turns them on; migration notice and rating stand.
