---
id: universalbridgev1-f8ab2dbe-rotate-signer-before-migrating
format: 2
title: thirdweb payment gateway stops if its operator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the operator key's account takes real code; the owner can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8ab2dbe6c43bf1a856471182290f91d621ba76d'
  name: UniversalBridgeV1
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xcc004d427688bca6c03104cc6650d38580844bce#code
  proxy_of: '0xcc004d427688bca6c03104cc6650d38580844bce'
  copies: 2
  family: 65ae362508aa1c7bc7f440135330243d
  upgradeable: 'yes'
  admin: '0x1a472863cf21d5aa27f417df9140400324c48f22'
value:
  usd: 197
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the operator role to a new key with grantRoles and revoke the old one before the operator's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  line: 285
  has: address recovered = digest.recover(signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  line: 286
  has: bool valid = hasAllRoles(recovered, _OPERATOR_ROLE);
  says: the recovered signer must hold the operator role
  for:
  - evidence-1
  - justification
  - what
- id: fail
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  lines:
  - 171
  - 173
  has: revert UniversalBridgeVerificationFailed();
  says: initiateTransaction reverts when the signer has no operator role
  for:
  - evidence-1
  - what
- id: grant
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 207
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner {
  says: the owner can grant the operator role to another key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 213
  has: function revokeRoles(address user, uint256 roles) public payable virtual onlyOwner {
  says: the owner can revoke a key's role
  for:
  - action
- id: owner
  call: '0xf8ab2dbe6c43bf1a856471182290f91d621ba76d'
  fn: owner()(address)
  is: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  says: the owner who can grant and revoke roles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
  - what
- id: op-role
  call: '0xf8ab2dbe6c43bf1a856471182290f91d621ba76d'
  fn: hasAllRoles(address,uint256)(bool)
  args:
  - '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  - 1
  is: true
  says: the key that signed a real request holds the operator role at the block
  for:
  - action
  - evidence-2
  - what
- id: ecr
  call: '0x0000000000000000000000000000000000000001'
  data: '0xdc8ae59979874630c469affca3f2285717d923e6f1455998b52f871c4e04d253000000000000000000000000000000000000000000000000000000000000001b41c02237f09be850e5fb0df9c0af238412b35000a441f599098e9f074bcb2c47612709faa8c1fbb1da8fd7da1e66c078d189abcb9368317203c2682eed278983'
  is: '0x0000000000000000000000001629ce9df01b10e7cf8837f559037a49d983aa10'
  says: the signature of that request's EIP-712 digest recovers to 0x1629ce9d
  for:
  - evidence-2
  - what
- id: tx-ok
  tx: '0x38a6924c9d2d497e2c98c86dfa5befa9c240c95aa231addb49c53d0387b9f1e2'
  to: '0xf8ab2dbe6c43bf1a856471182290f91d621ba76d'
  ok: true
  says: a signed request to this gateway succeeded
  for:
  - evidence-2
  - what
- id: paused
  call: '0xf8ab2dbe6c43bf1a856471182290f91d621ba76d'
  fn: isPaused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - what
- id: pull
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  line: 217
  has: SafeTransferLib.safeTransferFrom(req.tokenAddress, msg.sender, address(this), req.tokenAmount);
  says: the gateway moves the calling user's own tokens
  for:
  - whose
- id: refund
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  line: 123
  has: some bridges may refund need a way to get funds back to user
  says: funds left in the contract are user refunds the owner returns
  for:
  - whose
- id: team
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  line: 4
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8ab2dbe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: thirdweb UniversalBridgeV1 (verified; project thirdweb backed by the @author thirdweb line): forwards
    a payment only when the request is signed by an operator-role key (0x1629ce9d..., no code), which the live owner
    can revoke and grant with grantRoles; not paused; withdrawTo moves held funds unsigned. PQ-17, INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: thirdweb UniversalBridgeV1 (verified; project thirdweb backed by the @author thirdweb line): forwards a payment only when the request is signed by an operator-role key (0x1629ce9d..., no code), whi..."
  claims: "eed12104db02fc49e9318ef0b5bd916dbdd66125e72fe891f3d51cd060b8eafb"
related: []
---

## What happens

This gateway forwards a user's payment only with a request signed by a key with its operator role. It is not paused, and the key that signed its requests holds that role. If that account takes real code, requests fail until the owner grants the role to a new key; an EIP-7702 delegation still works.

## Evidence

- [initiateTransaction](https://etherscan.io/address/0xcc004d427688bca6c03104cc6650d38580844bce#code) recovers the request's signer with ECDSA and requires the operator role, else it reverts.
- A [request](https://etherscan.io/tx/0x38a6924c9d2d497e2c98c86dfa5befa9c240c95aa231addb49c53d0387b9f1e2) was signed by [the operator key](https://etherscan.io/address/0x1629ce9df01b10e7cf8837f559037a49d983aa10), which holds the role; the owner can grant it to another key.

## Reviewer notes

### Mechanism

The proxy delegates to UniversalBridgeV1. initiateTransaction (lines 166-233) calls _verifyTransactionReq (254-289): it checks expiry and the processed flag, builds the EIP-712 digest of the request, recovers the signer with ECDSA (line 285) and returns hasAllRoles(recovered, operator role) (line 286); a false result reverts (171-173). Then the pause flag (177) and the restricted list (181-186) are checked, and the user's tokens or ETH are forwarded. The operator role is granted and revoked by the owner (OwnableRoles grantRoles 207, revokeRoles 213). The owner at the block is an account with no code. Recovering the signature of a real request (tx 0x38a6...) through the precompile at the block gives 0x1629ce9d..., which holds the operator role (rolesOf bit 0) and has no code. The owner's own functions check msg.sender, not a signature, so they keep working if the owner's account takes code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: _verifyTransactionReq has none (lines 284-288); solady's recover only calls the precompile.
- Ruled out: a direct path that forwards a payment without the operator's signature: no function does; the owner's withdrawTo (lines 124-134) only moves what the contract holds, and pause, restrictAddress and setProtocolFeeInfo only change settings.
- Ruled out: a closed path: isPaused() is false at the block and the operator key holds its role; the owner, an account with no code and nonce 2, can pause or unpause (lines 140-142).
- Ruled out: a signature another party holds and relies on later: a signed request expires (line 258) and the user only loses the chance to submit it; no funds have moved, so this is a notice, not a rated finding.
- Ruled out: the other copy of this code: the dossier names no second address, so this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
