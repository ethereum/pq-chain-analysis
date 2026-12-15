---
id: rwa-nonlinear-os-prompt-23837530-rotate-signer-before-migrating
format: 2
title: Orders stop when the order-signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signing account takes real code; then no order is accepted until another key holds
  the role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  name: RWA_NONLINEAR_OS_PROMPT_
  code: verified
  code_url: https://etherscan.io/address/0x23837530f59ad55f555fce4b627a3f9c2265db12#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give the signer role to a new key with addSigner before the signing account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  file: RWA_TANGIBLE_NON_LINEAR.sol
  lines:
  - 220
  - 221
  has: address signer = _hashTypedDataV4(structHash).recover(signature); require(hasRole(SIGNER_ROLE, signer), "Bad
    signer");
  says: placeOrder recovers the signature with ECDSA and requires the recovered account to hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: author
  source: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  file: RWA_TANGIBLE_NON_LINEAR.sol
  line: 203
  has: require(msg.sender == p.author, "Only author");
  says: the author sends the call itself; the signature is another account's approval
  for:
  - what
- id: rotate
  source: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  file: RWA_TANGIBLE_NON_LINEAR.sol
  lines:
  - 409
  - 411
  has: function addSigner(address s) external onlyRole(DEFAULT_ADMIN_ROLE) { _grantRole(SIGNER_ROLE, s); }
  says: addSigner grants the signer role, and only the default admin can call it
  for:
  - action
  - justification
  - what
- id: remove
  source: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  file: RWA_TANGIBLE_NON_LINEAR.sol
  lines:
  - 413
  - 415
  has: function removeSigner(address s) external onlyRole(DEFAULT_ADMIN_ROLE) { _revokeRole(SIGNER_ROLE, s); }
  says: removeSigner revokes the signer role, and only the default admin can call it
  for:
  - notes
- id: ctor
  source: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  file: RWA_TANGIBLE_NON_LINEAR.sol
  lines:
  - 182
  - 184
  has: _grantRole(SIGNER_ROLE, msg.sender);
  says: the constructor gives the signer role to the deploying account
  for:
  - what
- id: signerrole
  call: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xe6967ba1973bdeAAAF2601F67E0929deB9Edca8a'
  is: true
  says: the deploying account holds the signer role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe6967ba1973bdeAAAF2601F67E0929deB9Edca8a'
  is: true
  says: the deploying account holds the default admin role at the block
  for:
  - evidence-2
  - what
- id: delegation
  code: '0xe6967ba1973bdeaaaf2601f67e0929deb9edca8a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signing account carries an EIP-7702 delegation, not real code, so its signature still recovers
  for:
  - evidence-2
- id: no1271
  selector: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 entry point for a signer that is a contract
  for:
  - notes
- id: ecdsa
  source: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 124
  - 127
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error, errorArg);
  says: a recovery that yields no address reverts the call instead of returning zero
  for:
  - what
- id: ecrecover0
  source: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: nextid
  call: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  fn: nextId()(uint256)
  is: 1
  says: no order has ever been placed
  for:
  - evidence-3
  - what
- id: frozen
  call: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  fn: isFrozen()(bool)
  is: false
  says: the contract is not frozen at the block
  for:
  - notes
- id: eth
  call: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  fn: balanceETH()(uint256)
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: usdc
  call: '0x23837530f59ad55f555fce4b627a3f9c2265db12'
  fn: balanceUSDC()(uint256)
  is: 0
  says: the contract holds no USDC at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-23837530, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RWA_NONLINEAR_OS_PROMPT_ accepts an order only on a signature that recovers to an account holding
    SIGNER_ROLE, and addSigner grants that role to another key. The study filed the row LOW; a notice that breaks
    only when a signing key holder moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter
    agreed on every part. The deploying account holds DEFAULT_ADMIN_ROLE and can add a signer before it migrates;
    its account currently holds a 23-byte EIP-7702 delegation, which still recovers. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: placeOrder recovers the signature with ECDSA and requires the signer role, and the deploying account holds that role and can grant it again."
  claims: "8dc72a4c2717fc8dce550fb0e6ec3fdcc58d61b2938f3a72189760469f23fd53"
related: []
---

## What happens

Authors record prompts through placeOrder, which needs a signature from an account with the signer role. The deploying account holds that role and the admin role. If it takes real code, its signature stops counting and no order is accepted until another key gets the role. No order has been placed.

## Evidence

- [placeOrder](https://etherscan.io/address/0x23837530f59ad55f555fce4b627a3f9c2265db12#code) recovers the signature with ECDSA and requires the recovered account to hold the signer role.
- The deploying account [0xe696…ca8a](https://etherscan.io/address/0xe6967ba1973bdeAAAF2601F67E0929deB9Edca8a) holds the signer and admin roles and has a delegation, not real code.
- No order has been placed: [nextId](https://etherscan.io/address/0x23837530f59ad55f555fce4b627a3f9c2265db12#readContract) is 1, and the contract holds no ETH and no USDC.

## Reviewer notes

### Mechanism

placeOrder (RWA_TANGIBLE_NON_LINEAR.sol 199-229) requires msg.sender to be the named author (203), builds the EIP-712 struct hash and recovers it: _hashTypedDataV4(structHash).recover(signature) (220), then require(hasRole(SIGNER_ROLE, signer), "Bad signer") (221). OpenZeppelin's ECDSA.recover reverts when the recovery gives no address (ECDSA.sol 124-127; a zero recovery is RecoverError.InvalidSignature, 190-192), so a signer whose account takes real code cannot approve an order; the source has no ERC-1271 call and the selector is absent from the runtime code. The role is granted and revoked by addSigner/removeSigner (409-415), both onlyRole(DEFAULT_ADMIN_ROLE); the constructor gave SIGNER_ROLE and DEFAULT_ADMIN_ROLE to the deployer (182-184), and at the block 0xe6967ba1973bdeAAAF2601F67E0929deB9Edca8a still holds both (hasRole). That account's code is a 23-byte EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, which EIP-8151 still recovers. State at the block: nextId is 1 (no order ever placed), isFrozen is false, and the contract holds no ETH and no USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the verified source recovers once, in placeOrder (line 220), and never calls isValidSignature; the selector is absent from the runtime code, so a signer that is a contract cannot approve an order either.
- Ruled out: Not the author's own signature: the recovered address is compared with a role, not with msg.sender or the named author, so the author's direct call (line 203) cannot stand in for the signer.
- Ruled out: Not a signature checked again after others relied on it: placeOrder recovers and spends the signature in the same call, so nothing a party already relied on is voided later.
- Ruled out: Not a closed path: the contract is not frozen at the block, and the admin role can grant the signer role to any account (addSigner), so the path reopens as soon as a key holds the role.
- Ruled out: No fixed gas on the way to the precompile: the contract forwards all gas to the recovery and sets no gas amount, so this is not a fixed-gas row.
- Ruled out: Not a user exit: the contract holds no ETH and no USDC at the block (balanceETH and balanceUSDC), so nothing is locked here; the loss is the order flow, not funds.
- Ruled out: What it might hold beyond ETH and USDC is not established: it is an ERC-721 receiver that anyone can send tokens to, and no event log was read; the card claims only the two assets the contract itself moves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
