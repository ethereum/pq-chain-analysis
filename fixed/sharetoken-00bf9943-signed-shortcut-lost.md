---
id: sharetoken-00bf9943-signed-shortcut-lost
format: 2
title: ShareToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  name: ShareToken
  code: verified
  code_url: https://etherscan.io/address/0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell ShareToken holders whose accounts will take real code to set allowances with approve; permit stops
  for them.
evidence_level: source
checks:
- id: share-permit
  source: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  file: src/ShareToken.sol
  lines:
  - 180
  - 189
  has: super.permit(owner, spender, value, deadline, v, r, s);
  says: ShareToken's permit passes the holder's signature to OpenZeppelin's ERC20Permit
  for:
  - evidence-1
  - what
- id: recover
  source: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  file: src/ShareToken.sol
  lines:
  - 169
  - 174
  has: return super.approve(spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x48ca14e70e32d81332754a4bd93389c4aea59636'
  is: true
  says: a direct approve succeeds at the block, pause or not
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: paused
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - evidence-3
  - what
- id: transfer-paused
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0x48ca14e70e32d81332754a4bd93389c4aea59636'
  reverts_with: '0xd93c0665'
  says: a transfer reverts with EnforcedPause at the block
  for:
  - evidence-3
  - what
- id: pause-update
  source: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Pausable.sol
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: every balance change is refused while the token is paused
  for:
  - what
- id: unpause
  source: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  file: src/ShareToken.sol
  lines:
  - 217
  - 219
  has: function unpause() public onlyRole(PAUSER_ROLE) {
  says: only a PAUSER_ROLE holder can lift the pause
  for:
  - evidence-3
  - what
- id: pauser-role
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x48ca14e70e32d81332754a4bd93389c4aea59636'
  is: true
  says: 0x48ca… holds PAUSER_ROLE at the block
  for:
  - what
- id: pauser-code
  code: '0x48ca14e70e32d81332754a4bd93389c4aea59636'
  is: empty
  says: the pauser is a plain key account with no code
  for:
  - what
- id: pauser-nonce
  nonce: '0x48ca14e70e32d81332754a4bd93389c4aea59636'
  is: 21
  says: the pauser key has sent 21 transactions
  for:
  - notes
- id: admin-role
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xab87fdef84fe1eaf32f7ea4fe63c091011632342'
  is: true
  says: 0xab87… holds DEFAULT_ADMIN_ROLE at the block and can grant or revoke roles
  for:
  - notes
- id: admin-code
  code: '0xab87fdef84fe1eaf32f7ea4fe63c091011632342'
  is: empty
  says: the admin is a plain key account with no code
  for:
  - notes
- id: admin-nonce
  nonce: '0xab87fdef84fe1eaf32f7ea4fe63c091011632342'
  is: 126
  says: the admin key has sent 126 transactions
  for:
  - notes
- id: role-logs
  logs: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22521547
  to: 22521547
  count: 3
  says: three RoleGranted events at deployment grant the admin, pauser and minter roles
  for:
  - notes
- id: supply
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no SHR has been minted or migrated into this token at the block
  for:
  - notes
- id: prev
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: prevShareToken()(address)
  is: '0xd98F75b1A3261dab9eEd4956c93F33749027a964'
  says: the previous SHR token is 0xd98f…
  for:
  - notes
- id: prev-supply
  call: '0xd98f75b1a3261dab9eed4956c93f33749027a964'
  fn: totalSupply()(uint256)
  is: '349724042845'
  says: the previous SHR token has about 3.5 billion tokens (2 decimals) outstanding
  for:
  - notes
- id: balance-prev
  source: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  file: src/ShareToken.sol
  lines:
  - 69
  - 74
  has: return super.balanceOf(owner) + _prevBalance(owner);
  says: a holder's balance here includes its balance in the previous SHR token until migrated
  for:
  - whose
- id: holder-bal
  call: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48ca14e70e32d81332754a4bd93389c4aea59636'
  is: '112782750000000000000000'
  says: an account holds about 112,783 SHR here through its previous balance
  for:
  - whose
- id: no-proxy
  storage: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00bf9943, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShareToken (SHR): permit is ECDSA-only, approve stays open. Paused, supply 0, and a live pauser can
    lift it. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open; the pause and zero supply are read at the block: PQ-19, INFORMATIONAL."
  claims: "4cdb66b21c77a5aab992ddd4ed212c4cc717aaf30b691f6116773f2e7fa87ebe"
related: []
---

## What happens

ShareToken (SHR) lets a holder set an allowance by a signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. The token is paused, so no tokens move; a live pauser key can lift the pause.

## Evidence

- [permit](https://etherscan.io/address/0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f#code) sets the same allowance from the holder's own call, with no signature.
- [ShareToken](https://etherscan.io/address/0x00bf9943f633d6b107c2d6724ff5c1bb7aa1f54f#code) is paused at the block: a transfer reverts until a holder of the pauser role unpauses it.

## Reviewer notes

### Mechanism

ShareToken.permit (ShareToken.sol lines 180-189) marks the allowance as migrated and calls OpenZeppelin ERC20Permit.permit, which hashes the EIP-712 permit, recovers the signer with ECDSA.recover (ERC20Permit.sol line 59) and reverts unless it equals the owner argument (lines 60-62), then sets the allowance (line 64). No ERC-1271 path exists. approve (ShareToken.sol lines 169-174, ERC20.sol lines 120-124) sets the caller's own allowance with no signature, so the act stays open by a direct call. Under EIP-8151 ecrecover returns no address for an account with real code, so such a holder loses permit; an EIP-7702 delegation still recovers. Under the amended text the holder's wallet can vouch in the transaction that uses the permit, and a spender that relies on the permit loses by its failure, so it can call the wallet first: covered. balanceOf (lines 69-74) adds a holder's balance in the previous SHR token (0xd98f…, 2 decimals, mainSaleTokenLocked true) until it is migrated on first transfer. At the block totalSupply is 0 (nobody migrated or was minted to), and the token is paused: _update is whenNotPaused (ERC20Pausable.sol line 30), so a transfer reverts with EnforcedPause. The roles were granted at deployment (block 22,521,547, three RoleGranted logs): DEFAULT_ADMIN_ROLE and MINTER_ROLE to 0xab87… and PAUSER_ROLE to 0x48ca…, both plain key accounts with sent transactions; hasRole confirms them at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a closed path: the pause is not permanent; PAUSER_ROLE is held by 0x48ca…, an account with no code and nonce 21, and unpause is open to it (lines 217-219).
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector.
- Ruled out: a signature rechecked later: permit checks the signature in the same call that sets the allowance.
- Ruled out: a rated issue beside the notice: ECDSA.recover forwards all gas to the precompile; no fixed gas amount is involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
