---
id: lifesajoke-7a1d1843-rotate-signer-before-migrating
format: 2
title: LifesAJoke whitelist minting is inactive; a later minter key must rotate first
status: confirmed
severity: INFORMATIONAL
justification: The signed path is not active at the block; a granted minter key must rotate before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  name: LifesAJoke
  code: verified
  code_url: https://etherscan.io/address/0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b#code
  copies: 2
  family: 2375003c2ae90515d0915af7b629f16b
  upgradeable: 'no'
  admin: '0xb98325778f105a6b57b9ed79f563b26a88c5a0a3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant MINTER_ROLE to a fresh key; revoke the old role and grant a new key before that account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  lines:
  - 1687
  - 1692
  has: '!hasRole(_MINTER_ROLE, ECDSA.recover('
  says: whiteListMint recovers the proof with ECDSA and requires the signer to hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: minter-constant
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  line: 1601
  has: bytes32 private constant _MINTER_ROLE = keccak256("MINTER_ROLE");
  says: the minter role is the hash of the string MINTER_ROLE
  for:
  - what
- id: recover-zero
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  lines:
  - 316
  - 319
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: ECDSA recovers with ecrecover and treats no recovered address as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  lines:
  - 249
  - 253
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered; }
  says: ECDSA.recover passes the recovery error to _throwError
  for:
  - what
- id: revert
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  line: 172
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with the message ECDSA: invalid signature'
  for:
  - what
- id: sale-public
  call: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  fn: isStartPublicSale()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - evidence-3
  - what
- id: sale-whitelist
  call: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  fn: isStartWhiteListSale()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply is 0 at the block
  for:
  - evidence-3
  - what
- id: setter
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  lines:
  - 1729
  - 1732
  has: function setPausesStates(bool _isStartPublicSale,bool _isStartWhiteListSale) external onlyOwner { isStartPublicSale
    = _isStartPublicSale; isStartWhiteListSale = _isStartWhiteListSale; }
  says: setPausesStates switches both sale flags and only the owner can call it
  for:
  - evidence-3
- id: owner
  call: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  fn: owner()(address)
  is: '0xb98325778f105a6b57b9ed79f563b26a88c5a0a3'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: admin-role
  call: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb98325778f105a6b57b9ed79f563b26a88c5a0a3'
  is: true
  says: the owner holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the minter role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  lines:
  - 815
  - 817
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
    _grantRole(role, account); }
  says: the role's admin can grant the minter role to a new account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  lines:
  - 830
  - 832
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
    _revokeRole(role, account); }
  says: the role's admin can revoke the minter role from an account
  for:
  - action
  - evidence-2
  - justification
- id: constructor
  source: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  file: LifesAJoke.sol
  lines:
  - 1617
  - 1619
  has: constructor() { _setupRole(DEFAULT_ADMIN_ROLE, 0xb98325778f105A6B57b9Ed79F563b26a88c5A0A3); }
  says: the constructor gave the default admin role to the owner account
  for:
  - action
- id: owner-eoa
  code: '0xb98325778f105a6b57b9ed79f563b26a88c5a0a3'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0xb98325778f105a6b57b9ed79f563b26a88c5a0a3'
  min: 1
  says: the owner account has sent transactions before the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: minter-owner
  call: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xb98325778f105a6b57b9ed79f563b26a88c5a0a3'
  is: false
  says: the owner does not hold the minter role at the block
  for:
  - evidence-1
  - evidence-2
  - what
- id: contract-code
  code: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  is: contract
  bytes: 10313
  says: this address runs its own code of 10,313 bytes
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: nominter
  logs: '0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 15260282
  count: 0
  says: no RoleGranted event for MINTER_ROLE was emitted from deployment to the block
  for:
  - evidence-1
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7a1d1843, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: see the reader''s note (the card was edited after this answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: LifesAJoke 0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b''s whiteListMint
    recovers the proof with ECDSA and requires the recovered account to hold MINTER_ROLE (LifesAJoke.sol 1687-1692);
    no RoleGranted event for MINTER_ROLE was emitted from deployment (block 15,260,282) to the block, and hasRole(MINTER_ROLE,
    owner) is false, so no account holds the role at the block. The signed path is not active at the block: the
    owner 0xb98325778f105a6b57b9ed79f563b26a88c5a0a3 holds DEFAULT_ADMIN_ROLE and can grant MINTER_ROLE with grantRole;
    revokeRole removes it. Both sales are off and total supply is 0. Resolved the refuter''s objections: the title,
    justification, action and What happens now say the signed path is not active at the block and that the owner
    can grant the role to a later key, which must be rotated before its account takes real code.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint gates on hasRole(_MINTER_ROLE, ECDSA.recover(...)) (LifesAJoke.sol:1687-1692); node: 0 MINTER_ROLE grants, both sale flags false, owner holds DEFAULT_ADMIN_ROLE and can grant."
  claims: "6b215874b5420dd760f65db450337638fb764b0e97e20e8022faf0f2205636af"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint gates on hasRole(_MINTER_ROLE, ECDSA.recover(...)) (LifesAJoke.sol:1687-1692); node: 0 MINTER_ROLE grants, both sale flags false, owner holds DEFAULT_ADMIN_ROLE and can grant."
  claims: "6b215874b5420dd760f65db450337638fb764b0e97e20e8022faf0f2205636af"
related: []
---

## What happens

Whitelist mint recovers an ECDSA signer holding MINTER_ROLE; no account holds that role at the block. The signed path is not active at the block: the owner 0xb983...a0a3 can grant the role with grantRole. A granted signer with real code reverts (EIP-7702 works); sales are off and supply is 0.

## Evidence

- [whiteListMint](https://etherscan.io/address/0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b#code) recovers the proof with ECDSA and requires the recovered account to hold the minter role; an EIP-7702 delegation still recovers.
- The [owner](https://etherscan.io/address/0xb98325778f105a6b57b9ed79f563b26a88c5a0a3) holds the admin role that can grant and revoke the minter role.
- Both sale flags are false and total supply is 0 at the block; [setPausesStates](https://etherscan.io/address/0x7a1d184359cb4eb1092ac3d1c5f246aa40742d4b#code) lets the owner turn the whitelist sale on.

## Reviewer notes

### Mechanism

whiteListMint (LifesAJoke.sol, lines 1677-1696) builds keccak256(abi.encodePacked("whiteListMint", recipient)) with the Ethereum signed message prefix, recovers the signer with OpenZeppelin ECDSA.recover and requires hasRole(_MINTER_ROLE, signer) (lines 1687-1692). recover calls tryRecover and _throwError (lines 249-253); tryRecover runs ecrecover and returns InvalidSignature when it yields address(0) (lines 316-319), and _throwError reverts with "ECDSA: invalid signature" (line 172). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so every whitelist proof signed by such an account reverts. grantRole and revokeRole (lines 815-832) are callable by the role's admin; getRoleAdmin(MINTER_ROLE) is DEFAULT_ADMIN_ROLE (lines 799-801), which the constructor gave to 0xb98325778f105a6b57b9ed79f563b26a88c5a0a3 (lines 1617-1619). That address is owner() at the block, has no code and has nonce 35, and holds no MINTER_ROLE. isStartWhiteListSale and isStartPublicSale are false and totalSupply is 0 at the block; setPausesStates (lines 1729-1732, onlyOwner) can switch the whitelist sale on. No RoleGranted event for MINTER_ROLE was emitted from deployment (block 15,260,282) to the block, and hasRole(MINTER_ROLE, owner) is false, so no account holds MINTER_ROLE at the block; the owner holds DEFAULT_ADMIN_ROLE and grantRole (815-817) can grant it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a rechecked-later signature: whiteListMint checks the proof in the same call that mints; the recipient has not acted on it before the check.
- Ruled out: Not an own-signature exit or a signed shortcut: the recovered address is the minter, not the recipient, and the recipient does not sign.
- Ruled out: No ERC-1271 path: whiteListMint calls ECDSA.recover only (lines 1687-1692).
- Ruled out: No fixed gas on the recovery: Solidity's ecrecover builtin forwards all gas, and the source caps no gas on the path.
- Ruled out: Not an implementation or proxy: this address is not a proxy and runs its own verified code (10,313 bytes).
- Ruled out: The path is not closed for good: the whitelist sale is off at the block, but the owner 0xb98325778f105a6b57b9ed79f563b26a88c5a0a3 is a live EOA (nonce 35) that can call setPausesStates and grant MINTER_ROLE.
- Ruled out: mintForAddress is onlyOwner, so it is not a direct path for whitelist buyers.
- Ruled out: One other address runs the same code; this card covers this address alone.
- Ruled out: No account holds MINTER_ROLE at the block: no RoleGranted event for the role exists from deployment to the block (logs check) and the owner does not hold it; the owner can grant it with grantRole.
- Ruled out: The contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
