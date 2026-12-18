---
id: maviatokenairdropflat-1a01b00b-rotate-signer-before-migrating
format: 2
title: 'Mavia airdrop: any validator it trusts later must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: No validator holds the role and claims are paused; nothing breaks unless a future validator's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  name: MaviaTokenAirdropFlat
  code: verified
  code_url: https://etherscan.io/address/0x1a01b00b91ae19fb6e08ec796b15f848ee982379#code
  copies: 2
  family: c90ad2166b9a4a220333212cababbce6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If the airdrop restarts, grant the validator role to a key whose account will not take real code.
evidence_level: source
checks:
- id: verify
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: src/active/token/MaviaTokenAirdropFlat.sol
  line: 139
  has: require(_fVerify(_fHash(sender_, token, _pAmount, _pAppNonce, _pSigTime), _pSignature), "MTA:clt011");
  says: a claim requires the signature over sender, token, amount, nonce and time to verify
  for:
  - evidence-1
  - what
- id: role
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: src/active/token/MaviaTokenAirdropFlat.sol
  line: 181
  has: return hasRole(_VALIDATOR_ROLE, ECDSA.recover(_pDigest, _pSignature));
  says: the signer recovered with ECDSA must hold the validator role, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: claim-pay
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: src/active/token/MaviaTokenAirdropFlat.sol
  line: 143
  has: IERC20(token).safeTransfer(sender_, _pAmount);
  says: a verified claim transfers the token to the claimer
  for:
  - what
- id: claim-paused
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: src/active/token/MaviaTokenAirdropFlat.sol
  line: 130
  has: require(!isPaused, "MTA:clt000");
  says: a claim first requires the pause flag to be off
  for:
  - evidence-1
- id: unpause
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: src/active/token/MaviaTokenAirdropFlat.sol
  line: 91
  has: function fSetPause(bool _pIsPaused) external onlyRole(_EDITOR_ROLE) {
  says: an editor can set or clear the pause flag
  for:
  - what
- id: recover-zero
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: ECDSA.recover treats a zero result of ecrecover as an invalid signature and reverts
  for:
  - what
- id: grant
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 129
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can grant it
  for:
  - action
  - what
- id: revoke
  source: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 142
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can revoke it
  for:
  - notes
- id: role-admin
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xd35fc04be7da19dc8f49bf900481f4b91b2b496caa7fb33fb940c5521e9fe8a1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the validator role is administered by the default admin role
  for:
  - action
  - justification
- id: safe-admin
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xac421b65731843733b0d18a3c19211f937597cca'
  is: true
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-editor
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7ec4788949f801629c6bee526c56143f9a63e64429ff2842602f06a52f01e50a'
  - '0xac421b65731843733b0d18a3c19211f937597cca'
  is: true
  says: the Safe holds the editor role
  for:
  - evidence-2
  - what
- id: deployer-not-admin
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x99df1daafb870a399502f99766f2c48585b93a75'
  is: false
  says: the deployer no longer holds the default admin role
  for:
  - evidence-2
- id: renounce
  tx: '0x2222037b476ec97e962e74d206f0f84aad2a0b9d08cdebf231a8a7a667073c89'
  to: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  ok: true
  says: the deployer's renounceRole call to the airdrop succeeded
  for:
  - evidence-2
- id: safe-threshold
  call: '0xac421b65731843733b0d18a3c19211f937597cca'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs two owner signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0xac421b65731843733b0d18a3c19211f937597cca'
  fn: getOwners()(address[])
  is:
  - '0x99df1daafb870a399502f99766f2c48585b93a75'
  - '0x1df0c28ef083c8399eb413c5b41b765ab3e86fe0'
  - '0x7b1c03eee7adb8f9bb4023ecfa4693fe434e4a80'
  says: the admin Safe has three owners
  for:
  - notes
- id: safe-nonce
  call: '0xac421b65731843733b0d18a3c19211f937597cca'
  fn: nonce()(uint256)
  is: 1
  says: the Safe has executed one transaction
  for:
  - justification
- id: safe-exec
  tx: '0x6953f429bad2bf2b32bac77a38e44e56ae27684f58be03a32e5e43ef237a6399'
  to: '0xac421b65731843733b0d18a3c19211f937597cca'
  ok: true
  says: the Safe's one execTransaction, sent in block 21,477,272
  for:
  - justification
- id: val-deployer
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd35fc04be7da19dc8f49bf900481f4b91b2b496caa7fb33fb940c5521e9fe8a1'
  - '0x99df1daafb870a399502f99766f2c48585b93a75'
  is: false
  says: the deployer does not hold the validator role
  for:
  - notes
- id: val-safe
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd35fc04be7da19dc8f49bf900481f4b91b2b496caa7fb33fb940c5521e9fe8a1'
  - '0xac421b65731843733b0d18a3c19211f937597cca'
  is: false
  says: the Safe does not hold the validator role
  for:
  - notes
- id: val-owner2
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd35fc04be7da19dc8f49bf900481f4b91b2b496caa7fb33fb940c5521e9fe8a1'
  - '0x1df0c28ef083c8399eb413c5b41b765ab3e86fe0'
  is: false
  says: the second Safe owner does not hold the validator role
  for:
  - notes
- id: val-owner3
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd35fc04be7da19dc8f49bf900481f4b91b2b496caa7fb33fb940c5521e9fe8a1'
  - '0x7b1c03eee7adb8f9bb4023ecfa4693fe434e4a80'
  is: false
  says: the third Safe owner does not hold the validator role
  for:
  - notes
- id: safe-modules
  call: '0xac421b65731843733b0d18a3c19211f937597cca'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: the Safe has no modules
  for:
  - notes
- id: paused
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: isPaused()(bool)
  is: true
  says: the airdrop is paused
  for:
  - what
- id: rewards
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: rewards()(uint256)
  is: 0
  says: the reward counter is zero
  for:
  - what
- id: token
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: token()(address)
  is: '0x24fcfc492c1393274b6bcd568ac9e225bec93584'
  says: the airdrop pays the MAVIA token
  for:
  - notes
- id: mavia-balance
  call: '0x24fcfc492c1393274b6bcd568ac9e225bec93584'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  is: 0
  says: the airdrop holds no MAVIA
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  is: 0
  says: the airdrop holds no ETH
  for:
  - notes
- id: claim-reverts
  call: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  fn: fClaimToken(uint256,uint256,uint256,bytes)()
  args:
  - 1
  - 1
  - 1
  - 0x
  reverts_with: MTA:clt000
  says: a claim attempt reverts on the pause flag
  for:
  - what
- id: no-validator-ever
  logs: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xd35fc04be7da19dc8f49bf900481f4b91b2b496caa7fb33fb940c5521e9fe8a1'
  from: 19118078
  count: 0
  says: no validator role was granted from deployment to the deployer's renounce of admin
  to: 21477461
  for:
  - justification
  - what
- id: admin-grants
  logs: '0x1a01b00b91ae19fb6e08ec796b15f848ee982379'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 19118078
  to: 21477461
  count: 2
  says: admin was granted twice up to the renounce, to the deployer and then to the Safe
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1a01b00b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/justification/action: no address holds the validator role (no grant from deployment to
    the renounce, Safe never granted one); the card should say so and tell the Safe to grant any future validator
    to a key that will not take real code, not to rotate an existing one (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mavia airdrop (MaviaTokenAirdropFlat): claims need an ECDSA signature of a validator-role holder,
    no ERC-1271; paused with no rewards. Corrections by the reader: the author''s open question (who holds the validator
    role) and the refuter''s objection (no validator exists) are settled with logs checks up to the deployer''s
    renounce (no validator grant; admin only to the deployer and the Safe) and the Safe''s nonce, one transaction
    before it became admin and no modules; title, justification, action and What happens now say no validator exists
    and that a future one must not take real code; question removed. Migration notice, PQ-17, INFORMATIONAL, dormant;
    the admin Safe can restart and grant.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fClaimToken (line 139) needs an ECDSA signer with _VALIDATOR_ROLE (line 181); node shows paused, rewards 0, no validator grant, Safe sole admin: dormant notice"
  claims: "c5bba1fd5cf40879d12dbbb226b0c0731f742d08e06105553533ec7e2a266fd4"
related: []
---

## What happens

This airdrop pays a MAVIA claim signed with ECDSA by a holder of its validator role. It is paused with no rewards, and no address was ever given the validator role; its admin multisig can restart it and grant the role. A validator whose account takes real code would be refused.

## Evidence

- [fClaimToken](https://etherscan.io/address/0x1a01b00b91ae19fb6e08ec796b15f848ee982379#code) requires the pause flag off, then an ECDSA signer that holds the validator role.
- A [2-of-3 Safe](https://etherscan.io/address/0xac421b65731843733b0d18a3c19211f937597cca) holds the admin and editor roles; the deployer [renounced admin](https://etherscan.io/tx/0x2222037b476ec97e962e74d206f0f84aad2a0b9d08cdebf231a8a7a667073c89).

## Reviewer notes

### Mechanism

fClaimToken (lines 123-146) requires isPaused false, rewards above 0, a positive amount, a sender not blacklisted, an unused app nonce and a signature time within receiveWindow (900 s). _fVerify (line 181) recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and requires the recovered address to hold _VALIDATOR_ROLE. ECDSA.recover reverts when ecrecover returns zero (lines 170-172), which is what EIP-8151 gives for a signer with real code. The validator role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin is 0), held by Safe 0xac42...7cca (1.4.1, threshold 2 of 3 EOA owners), which can grantRole and revokeRole (AccessControl lines 129, 142). The Safe also holds _EDITOR_ROLE, so it can fSetPause(false) (line 91) and fDepositRewards. At the block the contract is paused, rewards() is 0 and its MAVIA balance is 0; a claim reverts with MTA:clt000. No validator grant appears from deployment to the deployer's renounce (block 21,477,461); admin went only to the deployer and the Safe, and the Safe's one transaction predates its admin grant and it has no modules, so nobody has granted the role since.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: _fVerify only calls ECDSA.recover and hasRole (line 181).
- Ruled out: a proxy or copies in use: no proxy slots, upgradeable no; runs.tsv lists no proxies or delegate runners of this code.
- Ruled out: a validator among the known parties: hasRole(_VALIDATOR_ROLE) is false for the deployer 0x99df...3a75, the Safe and its two other owners.
- Ruled out: the Safe acting here: its nonce() is 1 and its one execTransaction (0x6953f429..., block 21,477,272) predates its grant of admin at block 21,477,454; it has no modules.
- Ruled out: a rated issue: no fixed gas amount in the recovery path; nothing breaks unless a validator migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
