---
id: wocta-fa704148-signed-shortcut-lost
format: 2
title: wOCTA permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa704148d516b209d52c2d75f239274c8f8eaf1a'
  name: WOCTA
  code: verified
  code_url: https://etherscan.io/address/0x001791385cd8d8b3703aaa2ecc233a2421b8a511#code
  proxy_of: '0x001791385cd8d8b3703aaa2ecc233a2421b8a511'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb338c3f8514cc5ad7cb7af14cd8e0e7718f768a1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit before moving their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x001791385cd8d8b3703aaa2ecc233a2421b8a511'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x001791385cd8d8b3703aaa2ecc233a2421b8a511'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's own allowance
  for:
  - what
  - whose
- id: no-1271
  source: '0x001791385cd8d8b3703aaa2ecc233a2421b8a511'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is plain ecrecover, with no ERC-1271 branch
  for:
  - what
- id: approve
  source: '0x001791385cd8d8b3703aaa2ecc233a2421b8a511'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: override
  source: '0x001791385cd8d8b3703aaa2ecc233a2421b8a511'
  file: contracts/WOCTA.sol
  lines:
  - 51
  - 57
  has: function _update(
  says: WOCTA overrides only _update, not approve or permit
  for:
  - notes
- id: supply
  call: '0xfa704148d516b209d52c2d75f239274c8f8eaf1a'
  fn: totalSupply()(uint256)
  is: '1173601863100000000000000'
  says: the token has 1,173,601.8631 wOCTA held by its holders
  for:
  - what
  - whose
- id: unpaused
  call: '0xfa704148d516b209d52c2d75f239274c8f8eaf1a'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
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
- who: r-fa704148, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: wOCTA proxy runs OpenZeppelin permit (ECDSA only, no ERC-1271 selector in the
    implementation); approve stays open and pause blocks only transfers. 1,173,601.86 wOCTA of holders. LOW to INFORMATIONAL;
    refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ permit by ECDSA, no 1271 selector; approve open; live: paused() false and pause gates transfers only; supply 1,173,601.86"
  claims: "f6866c5a846223ba38970775ef8369e07dfc85b5d8497fd99fc2c7b7b73040ee"
related: []
---

## What happens

wOCTA is a token with 1,173,601.8631 wOCTA in circulation that lets holders approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; a direct approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x001791385cd8d8b3703aaa2ecc233a2421b8a511#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy delegates to WOCTA, which inherits OpenZeppelin ERC20PermitUpgradeable and overrides only _update (WOCTA.sol lines 51-57), so permit and approve are the library's. permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline, hashes the EIP-712 struct with the holder's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 142) and reverts unless it equals owner, then calls _approve. approve (ERC20Upgradeable.sol lines 155-159) sets the caller's allowance with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so its permits revert; approve still works. Pause applies to _update (transfers) only, not to permit or approve; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only, and the verified sources have no isValidSignature.
- Ruled out: a closed path: paused() is false, the token is initialized and has supply at the block.
- Ruled out: a more derived approve or permit: WOCTA overrides only _update (lines 51-57); permit and approve are the OpenZeppelin ones.
- Ruled out: copies: the dossier lists none; this proxy runs implementation 0x001791385cd8d8b3703aaa2ecc233a2421b8a511.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
