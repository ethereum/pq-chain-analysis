---
id: projecttoken-1eab1984-signed-shortcut-lost
format: 2
title: Uncap token accounts that take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit and delegateBySig; direct approve and delegate
  still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  name: ProjectToken
  code: verified
  code_url: https://etherscan.io/address/0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898#code
  proxy_of: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  copies: 2
  family: a43f3c1886e6bbb1c846c927eba75d6f
  upgradeable: 'yes'
  admin: '0x30391925ab782008febe2fbf05ea043ec966831c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: call approve and delegate directly before moving your account to real code; permit and delegateBySig
  then stop working.'
evidence_level: source
checks:
- id: permit-recover
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with OpenZeppelin ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets that owner's allowance through the same _approve that approve calls
  for:
  - what
- id: bysig-recover
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 153
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer of the delegation with OpenZeppelin ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-nonce
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 154
  - 155
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig checks the recovered signer's nonce before delegating that signer's votes
  for:
  - notes
- id: bysig-delegate
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 155
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: _approve(owner, spender, amount);
  says: approve takes the caller as owner and sets the allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 134
  has: _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegation with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-path
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: contracts/token/ProjectToken.sol
  lines:
  - 183
  - 190
  has: validateTokenOperation(owner, spender);
  says: the token's _approve applies the pause and allowlist checks to approve and permit alike
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA calls the ecrecover precompile directly, with all remaining gas
  for:
  - notes
- id: no-1271
  selector: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  fn: name()(string)
  is: Uncap
  says: the token's name is Uncap
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  fn: symbol()(string)
  is: UNCP
  says: the token's symbol is UNCP
  for:
  - evidence-3
  - what
- id: supply
  call: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has zero supply at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  fn: owner()(address)
  is: '0x30391925aB782008FEBE2fbf05Ea043ec966831c'
  says: the owner is 0x30391925aB782008FEBE2fbf05Ea043ec966831c at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x30391925ab782008febe2fbf05ea043ec966831c'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: fixed-supply
  call: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  fn: isFixedSupply()(bool)
  is: false
  says: the supply is not fixed, so the owner can mint more tokens
  for:
  - evidence-3
  - what
- id: mint-owner
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: contracts/token/ProjectToken.sol
  lines:
  - 141
  - 142
  has: public onlyOwner { require(!isFixedSupply, "Minting is restricted");
  says: mintBatch is onlyOwner and only requires that the supply is not fixed
  for:
  - evidence-3
  - what
- id: allowlist
  call: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  fn: isTransferAllowlisted()(bool)
  is: true
  says: the transfer allowlist is on at the block
  for:
  - notes
- id: implementation
  storage: '0x1eab1984dd0281e389f8c948c31d1c12965d3f09'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  says: the proxy points to implementation 0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898
  for:
  - notes
- id: impl-init
  source: '0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898'
  file: contracts/token/ProjectToken.sol
  lines:
  - 34
  - 36
  has: _disableInitializers();
  says: the implementation disables its own initializers in its constructor
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns a recovered address only when its code is empty or an EIP-7702 delegation indicator
  for:
  - action
  - justification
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
- who: r-1eab1984, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProjectToken (Uncap, UNCP) at 0x1eab1984dd0281e389f8c948c31d1c12965d3f09: permit and delegateBySig
    recover with ecrecover and no ERC-1271 path; approve and delegate set the caller''s own state directly. LOW
    -> INFORMATIONAL PQ-19, liveness: an account whose address takes real code loses the signed shortcuts; direct
    calls still work. totalSupply is 0 at block 26,438,999, not paused, allowlist on, and the owner (no code) can
    mint. The proxy''s implementation is 0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898. The refuter agreed with no
    objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit and delegateBySig recover via ECDSA, direct approve and delegate set the caller's own state, the token has zero supply, is not paused, has an EOA owner who can mint, and the implementation has no ERC-1271 selectors. Header facts match the node."
  claims: "73168e750f7bb323ae090ba2c9ed34662013e22ad0d61d557dbcfd7b74cdd141"
related: []
---

## What happens

Uncap (UNCP) has zero supply at the block and is not paused; its owner can mint. It sets allowances by ECDSA permit and delegates votes by ECDSA delegateBySig. An account whose address takes real code loses both; approve and delegate do the same directly, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898#code) and [delegateBySig](https://etherscan.io/address/0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898#code) recover the signer with ECDSA and never ask the signer's account.
- [approve](https://etherscan.io/address/0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898#code) sets the caller's allowance and [delegate](https://etherscan.io/address/0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898#code) sets the caller's delegation with no signature.
- The [Uncap token](https://etherscan.io/address/0x1eab1984dd0281e389f8c948c31d1c12965d3f09#readContract) has zero supply at the block, is not paused, and its owner can mint.

## Reviewer notes

### Mechanism

The proxy 0x1eab1984dd0281e389f8c948c31d1c12965d3f09 delegates to verified implementation 0x625e4e97f6ef89b1afa2272d0a4fa19ea8a4a898 (ProjectToken), an OpenZeppelin 4.x upgradeable ERC20 with ERC20Permit and ERC20Votes. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) recovers the signer with ECDSAUpgradeable.recover (line 71), requires signer == owner (line 72), and calls _approve(owner, spender, value) (line 74). delegateBySig (ERC20VotesUpgradeable.sol, lines 139-156) recovers the signer with ECDSAUpgradeable.recover (lines 148-153), checks the nonce (line 154), and calls _delegate (line 155). ECDSAUpgradeable calls the ecrecover precompile (ECDSAUpgradeable.sol, line 171); under the change it returns nothing for an account with real code, so recover reverts. There is no ERC-1271 branch; the implementation bytecode has neither isValidSignature selector. approve (ERC20Upgradeable.sol, lines 141-145) calls _approve for _msgSender(), and delegate (ERC20VotesUpgradeable.sol, lines 132-134) calls _delegate for _msgSender(). ProjectToken overrides _approve (ProjectToken.sol, lines 183-190) with whenNotPaused and validateTokenOperation, so approve and permit face the same checks; paused() is false and isTransferAllowlisted() is true. At the block name() is Uncap (UNCP), totalSupply() is 0, owner() is 0x30391925aB782008FEBE2fbf05Ea043ec966831c (an account with no code), and isFixedSupply() is false, so the owner can call mintBatch (ProjectToken.sol, lines 141-147).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for accounts with real code: permit and delegateBySig call ECDSA recover only, and the implementation bytecode has neither isValidSignature selector.
- Ruled out: a fixed gas amount: the only recovery is the ecrecover precompile inside OpenZeppelin ECDSA, which forwards all gas; no gas limit is fixed in this code.
- Ruled out: another signed path: the verified source has no recovery other than permit and delegateBySig; mintBatch, pause, the allowlist and upgrade are owner-only.
- Ruled out: the implementation as the address in use: its constructor disables initializers, and this proxy is initialized (name Uncap, owner set).
- Ruled out: a rated issue: no signature another party already holds is re-checked later; each signed function acts in the call that presents the signature.
- Ruled out: holders' funds at stake today: totalSupply is 0 at the block; the owner can still mint and both signed paths stay callable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
