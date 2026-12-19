---
id: brs-00000062-rotate-signer-before-migrating
format: 2
title: BRS's attested mint and burn refuse a key that moves to real code
status: candidate
severity: INFORMATIONAL
justification: Mint and burn need an attester key's signature; a key that takes real code stops counting, so replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000006238e3c7797ae71827da303560bae1b125'
  name: BRS
  code: verified
  code_url: https://etherscan.io/address/0x55540408f327636c7e16994fd10ee5b46c0825d1#code
  proxy_of: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the attester role to a new key before the current attester's account takes real code.
evidence_level: source
checks:
- id: mint-sig
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  lines:
  - 173
  - 174
  has: require(hasRole(ATTESTER_ROLE, attester), NotAuthorizedAttester(attester));
  says: the mint path requires the recovered attester to hold the attester role
  for:
  - evidence-1
  - justification
  - what
- id: burn-sig
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  lines:
  - 196
  - 197
  has: require(hasRole(ATTESTER_ROLE, attester), NotAuthorizedAttester(attester));
  says: the burn path requires the recovered attester to hold the attester role
  for:
  - evidence-1
  - what
- id: recover
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  lines:
  - 260
  - 261
  has: .recover(_attestation);
  says: the attestation is recovered over the encoded payload with ECDSA
  for:
  - what
- id: ecrecover
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no other scheme tried
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: grant-role
  selector: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  fn: grantRole(bytes32,address)
  says: the deployed code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-role
  selector: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  fn: revokeRole(bytes32,address)
  says: the deployed code has revokeRole
  for:
  - evidence-2
- id: grant-admin
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  lines:
  - 141
  - 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole may only be called by the role's admin
  for:
  - what
- id: role-admin
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the attester role's admin is DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - what
- id: admin-is-owner
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/OwnableAccessControlUpgradeable.sol
  lines:
  - 62
  - 65
  has: return account != address(0) && account == owner();
  says: DEFAULT_ADMIN_ROLE resolves to the owner alone
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: owner()(address)
  is: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  says: the owner at the block is 0xaaaa...b125
  for:
  - action
  - evidence-2
  - what
- id: safe-version
  call: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe multisig, version 1.4.1
  for:
  - evidence-2
- id: safe-threshold
  call: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs 3 owner signatures
  for:
  - evidence-2
- id: safe-nonce
  call: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  fn: nonce()(uint256)
  is: 11
  says: the owner Safe has executed transactions, so it is live
  for:
  - evidence-2
- id: paused
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: limits
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: limitConfig()(uint256,uint256,uint256,uint256)
  is:
  - 10000000000000
  - 10000000000000
  - 5000000
  - 500000000000
  says: the global, whitelister and per-mint limits are set above zero
  for:
  - notes
- id: mint-to
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  line: 133
  has: _mint(_to, _amount);
  says: minted tokens go to the whitelisted recipient
  for:
  - notes
- id: burn-sender
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  line: 200
  has: _burn(msg.sender, _amount);
  says: a burn takes the caller's own tokens
  for:
  - notes
- id: owner-balance
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  is: 0
  says: the owner holds none of the token at the block
  for:
  - notes
- id: supply
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: totalSupply()(uint256)
  is: 346111164
  says: the token has a supply at the block
  for:
  - notes
- id: mint-reachable
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: mint(address,address,uint256,bytes32,uint256,bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '5000000'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 0x
  reverts_with: '0x930f94c4'
  says: a mint with a random whitelister reverts on the whitelister role check, so the function runs
  for:
  - notes
- id: attester-zero
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero, which a failed recovery returns, holds no attester role
  for:
  - notes
- id: attester-role
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  - '0xebf5b6638958535162bfaadcfc38c70b660ad771'
  is: true
  says: the account granted ATTESTER_ROLE at initialize still holds it at the block
  for:
  - evidence-3
  - what
- id: attester-code
  code: '0xebf5b6638958535162bfaadcfc38c70b660ad771'
  is: empty
  says: the attester account has no code at the block
  for:
  - evidence-3
  - what
- id: attester-grant-log
  logs: '0x0000006238e3c7797ae71827da303560bae1b125'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  from: 25893539
  to: 25893539
  min: 1
  has: ebf5b6638958535162bfaadcfc38c70b660ad771
  says: the deployment block granted ATTESTER_ROLE to 0xebf5...ad771
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000062, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''BRS mint and burn stop if its attester key takes real code'' claims the attested mint
    and burn halt, which holds only if the migrating key is the only ATTESTER_ROLE holder; the card itself records
    that which accounts hold the role cannot be read, so the title should say the migrating key''s attestations
    are refused, or that the halt needs no other attester.; what-3: ''its attestations are refused until another
    key is granted'' presumes the migrating key is the only attester; if another accou (the card was edited after
    this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BRS 0x0000006238 (130-byte proxy, verified 23,079-byte implementation 0x55540408): mint and burn
    take an ECDSA attestation and require the recovered account to hold ATTESTER_ROLE; grantRole and revokeRole
    are gated on DEFAULT_ADMIN_ROLE, which the contract binds to owner(), a live Safe 1.4.1 with threshold 3. The
    deployment attester 0xebf5b6638958535162bfaadcfc38c70b660ad771 still holds the role and has no code; the owner
    can grant the other roles the path needs. PQ-17 INFORMATIONAL candidate: grant the role to a replacement key
    before the attester''s account takes real code. Corrections after the refuter: the title and what no longer
    claim mint and burn halt (other role holders cannot be enumerated); the deployment attester and its grant log
    are now checks, and the question is narrowed to other holders. Refuter''s mechanism checks all held.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and burn recover with ECDSA and require ATTESTER_ROLE; the role's admin is owner(), a live 3-of-5 Safe; the deployment attester still holds the role and has no code."
  claims: "ae1abfe7b89923532bb85bc71e2178b962e11e38488316f04753348578713902"
related: []
---

## What happens

Mint and burn take an ECDSA attestation from an ATTESTER_ROLE holder. A key whose account takes real code stops counting: its attestations are refused. An EIP-7702 delegation keeps working. The path is open: the deployment attester still holds its role, and the owner Safe can grant the other roles.

## Evidence

- [mint](https://etherscan.io/address/0x55540408f327636c7e16994fd10ee5b46c0825d1#code) and burn recover the attestation with ECDSA and require an attester-role holder; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x55540408f327636c7e16994fd10ee5b46c0825d1#code) lets the owner replace the attester key; the owner at the block is a live Safe with threshold 3.
- The [attester](https://etherscan.io/address/0x0000006238e3c7797ae71827da303560bae1b125#code) granted at deployment, 0xebf5b6638958535162bfaadcfc38c70b660ad771, still holds the role at the block and has no code.

## Reviewer notes

### Mechanism

BRS runs behind an ERC-1967 proxy on the verified implementation 0x5554...25d1 (src/BRS.sol). mint (line 121) and permissionedMint (line 145, also onlyRole(MINTER_ROLE)) call _validateMint, which asks _getSigner (lines 251-261) to hash (operation, chainid, whitelister, to, amount, referenceId, expiresAt) and recover it with ECDSA.recover; burn (line 186) does the same for msg.sender. _validateMint line 174 and burn line 197 then require hasRole(ATTESTER_ROLE, attester). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 190); there is no ERC-1271 branch. ATTESTER_ROLE's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin), and the override at OwnableAccessControlUpgradeable lines 62-65 makes that role resolve to owner() alone, so grantRole and revokeRole replace the key. The owner is a Safe 1.4.1 with threshold 3; paused() is false and limitConfig is set, so the path is live and the owner can install another attester. Under EIP-8151 ecrecover returns nothing for an account with real code, so an attester that takes real code can no longer sign; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: neither isValidSignature selector is in the implementation's code, and _getSigner only calls ECDSA.recover.
- Ruled out: A path closed for good: paused() is false, the mint limits are set, and the owner is a live Safe that can grant the role or upgrade.
- Ruled out: A fixed gas amount on the way to the precompile (a different root issue): ecrecover is reached through Solidity's builtin with all gas forwarded; no gas cap is set.
- Ruled out: A second mint path without an attestation: the LayerZero bridge credit mints through _credit, a different authority.
- Ruled out: The owner's clawback permissionedBurn (line 208, onlyOwner, frozen accounts only) burns without an attestation; it is not the holder's burn.
- Ruled out: The holders' permit: a separate root issue here, filed as brs-00000062-signed-shortcut-lost.
- Ruled out: Not a signature another party already acted on (a different root issue): it is checked in the same call that mints or burns, and its reference id and expiry are set at signing.
- Ruled out: A replay of a real transaction: the dossier lists none for this address, so the card rests on source and state reads.
- Ruled out: The mint entry at the block: a call with a random whitelister reverts with NotWhitelister, so the function runs; address zero holds no attester role.

### Questions

- Which other accounts hold ATTESTER_ROLE, and which hold WHITELISTER_ROLE, at block 26,438,999? Role grants show only in events, and the role mappings cannot be enumerated, so the card names the deployment attester alone and does not say whether the attested path has been used recently.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
