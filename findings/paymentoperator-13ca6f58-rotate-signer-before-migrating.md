---
id: paymentoperator-13ca6f58-rotate-signer-before-migrating
format: 2
title: PaymentOperator's signer key must be rotated before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Charges stop once the signer key's account takes real code; the admin can move the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  name: PaymentOperator
  project: walletconnect
  code: verified
  code_url: https://etherscan.io/address/0xd275f00ee101d0d498b26e7ff73a66443f898f18#code
  proxy_of: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the signer role to a key with no code before the current signer account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: src/PaymentOperator.sol
  line: 129
  has: address signer = ECDSA.recover(paymentInfoHash, signerSignature);
  says: charge recovers the signer from the payment hash
  for:
  - evidence-1
  - what
- id: role-check
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: src/PaymentOperator.sol
  lines:
  - 130
  - 132
  has: if (!hasRole(SIGNER_ROLE, signer)) { revert InvalidSignerSignature(); }
  says: the recovered address must hold the signer role or the charge reverts
  for:
  - evidence-1
  - what
- id: recover-native
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: src/PaymentOperator.sol
  line: 174
  has: address signer = ECDSA.recover(paymentInfoHash, signerSignature);
  says: chargeNative recovers the signer the same way
  for:
  - what
- id: ecrecover
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: dependencies/@openzeppelin-contracts-5.5.0/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the recovery is the ecrecover precompile and a zero result is an error, so an account with real code yields
    a revert
  for:
  - justification
  - what
- id: signer-role
  call: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x738a797fc76d43bc0a5c83e913a5c51f27ea5496'
  is: true
  says: the key 0x738a…5496 holds SIGNER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x738a797fc76d43bc0a5c83e913a5c51f27ea5496'
  is: empty
  says: the signer account holds no code at the block
  for:
  - evidence-2
  - what
- id: role-admin
  call: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9F7f4341be64A2D6a72d6Af6A21eD881639effE2'
  is: true
  says: 0x9F7f…ffE2 holds DEFAULT_ADMIN_ROLE at the block, so it can grant and revoke the signer role
  for:
  - justification
  - what
- id: grant
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/access/AccessControlUpgradeable.sol
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant the signer role to another key
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/access/AccessControlUpgradeable.sol
  line: 157
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke the signer role from the old key
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: upgrader
  call: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x9F7f4341be64A2D6a72d6Af6A21eD881639effE2'
  is: true
  says: 0x9F7f…ffE2 holds UPGRADER_ROLE at the block
  for:
  - notes
- id: pauser
  call: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x9F7f4341be64A2D6a72d6Af6A21eD881639effE2'
  is: true
  says: 0x9F7f…ffE2 holds PAUSER_ROLE at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x738a797fc76d43bc0a5c83e913a5c51f27ea5496'
  is: 0
  says: the signer key has never sent a transaction, so it is a live signing key
  for:
  - notes
- id: charge-selector
  selector: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  fn: charge((address,address,address,address,uint120,uint48,uint48,uint48,uint16,uint16,address,uint256),uint256,address,bytes,bytes,uint16,address)
  says: the runtime code carries the charge function
  for:
  - notes
- id: upgrade-gate
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: src/PaymentOperator.sol
  lines:
  - 215
  - 217
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) view {
  says: an upgrade needs UPGRADER_ROLE, which the admin holds
  for:
  - notes
- id: upgrade-fn
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: dependencies/@openzeppelin-contracts-5.5.0/proxy/utils/UUPSUpgradeable.sol
  line: 88
  has: function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy
    {
  says: the proxy's implementation can be replaced through upgradeToAndCall
  for:
  - notes
- id: charge-tx
  tx: '0xfc86509d596265425432fa419a4b1b3ce5ddceefbd2d9268f5bd0799c05d9cd0'
  to: '0x13ca6f589257ba7759b29c9af8b7ed3153c46587'
  ok: true
  says: a payment was charged through this operator in block 25,737,496
  for:
  - evidence-3
- id: team
  source: '0xd275f00ee101d0d498b26e7ff73a66443f898f18'
  file: src/PaymentOperator.sol
  line: 21
  has: /// @author WalletConnect
  says: the verified source names WalletConnect as the contract's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-13ca6f58, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: 'agree: ecrecover (what-3, justification), note not blocking: the check cites ECDSA.sol:190-193, which shows
    a zero result is an error, not the revert the card claims; add a source check of _throwError (ECDSA.sol:273-282,
    ''revert ECDSAInvalidSignature();'') as recover-reverts does — the sentence is true.; charge-tx (evidence-3),
    note not blocking: to/ok does not show the transaction is a charge; add a logs check of the escrow''s PaymentCharged
    for payment hash 0x3caf…4a0d at block 25,737,496 (charge-log) '
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-13ca6f58 + refuter r-13ca6f58 agree: PaymentOperator proxy, one SIGNER_ROLE key with no
    code, admin can rotate or upgrade'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the proxy's charge needs an ECDSA signature from a SIGNER_ROLE holder, the sole holder has no code, and the admin can rotate the role or upgrade."
  claims: "a81c264c31817b1e27f551e33ae07c9da28fed4f439aec2f6b3751667e435c98"
related: []
---

## What happens

PaymentOperator charges only when a signature over the payment details recovers to its signer key. That key has no code today. Once its account takes real code, recovery returns nothing and its charges revert until the admin moves the role to a new key. The contract is not paused.

## Evidence

- [charge](https://etherscan.io/address/0xd275f00ee101d0d498b26e7ff73a66443f898f18#code) recovers the signer from the payment hash and requires the signer role.
- The key [0x738a797fc76d43bc0a5c83e913a5c51f27ea5496](https://etherscan.io/address/0x738a797fc76d43bc0a5c83e913a5c51f27ea5496) holds the signer role and has no code.
- A payment was charged through the operator at [block 25,737,496](https://etherscan.io/tx/0xfc86509d596265425432fa419a4b1b3ce5ddceefbd2d9268f5bd0799c05d9cd0).

## Reviewer notes

### Mechanism

charge (src/PaymentOperator.sol lines 117-148) hashes the payment with the escrow's getHash, recovers the 65-byte signature with ECDSA.recover (line 129) and reverts InvalidSignerSignature unless hasRole(SIGNER_ROLE, signer) (line 130); chargeNative does the same (lines 174-177). OZ ECDSA calls ecrecover on the hash (ECDSA.sol line 190) and reverts ECDSAInvalidSignature when it returns address(0), which EIP-8151 makes it do for an account with real code. At block 26,438,999 SIGNER_ROLE is held by 0x738a797fc76d43bc0a5c83e913a5c51f27ea5496 (no code, nonce 0), and the signature in the charge at block 25,737,496 recovers to it: hash = escrow.getHash of the paymentInfo in the calldata, then ecrecover of its 65-byte signature. DEFAULT_ADMIN_ROLE, UPGRADER_ROLE and PAUSER_ROLE sit with 0x9F7f4341be64A2D6a72d6Af6A21eD881639effE2, so the role can be granted and revoked (AccessControlUpgradeable lines 142 and 157) and the proxy upgraded (UUPSUpgradeable line 88 through PaymentOperator lines 215-217, onlyRole(UPGRADER_ROLE)). paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: charge and chargeNative call ECDSA.recover on the address and compare it with the role (src/PaymentOperator.sol lines 128-132); no other interface is asked for a signer that has code.
- Ruled out: No gas amount fixed in the code: the recovery is Solidity's ecrecover builtin, which forwards all gas, so the higher price alone does not break a call (PQ-14 does not apply).
- Ruled out: Sender gas: the charge at block 25,737,496 used 201,155 of a 272,280 gas limit, about 71,000 to spare, and the dossier holds no replay of this contract, so a transaction failing only on its sender's limit is not established (PQ-18 is not filed).
- Ruled out: Pause and upgrade do not close the path: paused() is false, the pauser and unpauser are the admin, and the same admin can upgrade the proxy.
- Ruled out: One address only: the dossier lists no copies of this code, and nothing is claimed here for other deployments.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
