---
id: nori-fadedfe8-signed-shortcut-lost
format: 2
title: NORI holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves its own account to real code; approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfadedfe89b5a530c0a7f69be442e190751a13093'
  name: NORI
  code: verified
  code_url: https://etherscan.io/address/0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a#code
  proxy_of: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x84a26ceb37762ea30db5a0837ecc8ad0ada180ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and to use approve then.
evidence_level: source
checks:
- id: name
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: contracts/NORI.sol
  line: 40
  has: '__ERC20_init_unchained({name_: "NORI", symbol_: "NORI"});'
  says: the token is named NORI
  for:
  - what
- id: recover
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, with no gas amount fixed in the code
  for:
  - notes
- id: permit-sets
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - what
- id: approve-twin
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-guard
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: contracts/ERC20Preset.sol
  line: 82
  has: ) internal virtual override whenNotPaused {
  says: _approve, used by permit and approve, runs only while not paused
  for:
  - what
- id: pause-role
  source: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  file: contracts/AccessPresetPausable.sol
  lines:
  - 37
  - 51
  has: onlyRole(PAUSER_ROLE)
  says: pause and unpause need PAUSER_ROLE
  for:
  - what
- id: paused
  call: '0xfadedfe89b5a530c0a7f69be442e190751a13093'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - what
- id: pauser-count
  call: '0xfadedfe89b5a530c0a7f69be442e190751a13093'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  is: 2
  says: two accounts hold PAUSER_ROLE, which can unpause the token
  for:
  - what
- id: no-1271
  bytecode: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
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
- who: r-fadedfe8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the NORI token proxy''s permit checks ECDSA
    only against the owner; approve does the same directly. Dormant: the token is paused, which also stops approve;
    two accounts hold the pauser role that can unpause it. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:71-74) requires the ECDSA signer to equal owner; approve (ERC20Upgradeable.sol:141-143) uses the caller; NORI overrides neither; the token is paused and the card says so"
  claims: "9309ce265dd2d374bd9685d5b49e5c94948f8f24bc82a8bf306e952e672be161"
related: []
---

## What happens

NORI's permit sets an allowance from the holder's ECDSA signature; approve sets the same allowance by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Both are paused at the block until a pauser unpauses the token.

## Evidence

- [permit](https://etherscan.io/address/0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller as owner.

## Reviewer notes

### Mechanism

The proxy delegates to the NORI implementation. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, consumes the owner's nonce, recovers the signer of the EIP-712 digest with ECDSAUpgradeable.recover and requires it to equal owner, then calls _approve. approve (ERC20Upgradeable.sol, lines 141-145) calls _approve with the caller as owner. _approve is whenNotPaused (ERC20Preset.sol, line 82), so both stop while paused. paused() is true at the block, so the signed path is dormant; unpause needs PAUSER_ROLE (AccessPresetPausable.sol, lines 37-51), which two accounts hold. The signature is checked when the permit is used, so a permit signed before migrating fails after it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: permit has none (lines 56-75), and the implementation's code holds neither 0x1626ba7e nor its shifted form.
- Ruled out: The implementation 0x792d9a8528a6a75cfdd0fa77cbcb8fc543a7049a as the address in use: its own row was settled as removed; this proxy is the address that runs it.
- Ruled out: A rated issue: the recovery forwards all gas through Solidity's ecrecover, no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
