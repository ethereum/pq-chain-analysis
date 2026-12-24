---
id: universalbridgev1-f8ab2dbe-signer-key
format: 2
title: "Payment bridge entry accepts requests on one forgeable ECDSA key"
status: candidate
severity: LOW
justification: "A forged request only spends its sender's own money; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  name: "UniversalBridgeV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf8ab2dbe6c43bf1a856471182290f91d621ba76d#code
  proxy_of: "0xcc004d427688bca6c03104cc6650d38580844bce"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1a472863cf21d5aa27f417df9140400324c48f22"
value:
  usd: 171
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the gateway to check requests with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "src/UniversalBridgeV1.sol"
  line: 285
  has: "address recovered = digest.recover(signature);"
  says: "the request's signer is recovered with ECDSA"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "role"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "src/UniversalBridgeV1.sol"
  line: 286
  has: "bool valid = hasAllRoles(recovered, _OPERATOR_ROLE);"
  says: "the recovered signer must hold the operator role"
  for:
  - what
  - evidence-1
- id: "fail"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "src/UniversalBridgeV1.sol"
  lines: [171, 173]
  has: "revert UniversalBridgeVerificationFailed();"
  says: "initiateTransaction reverts when the signer has no operator role"
  for:
  - evidence-1
- id: "grant"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "lib/solady/src/auth/OwnableRoles.sol"
  line: 207
  has: "function grantRoles(address user, uint256 roles) public payable virtual onlyOwner {"
  says: "the owner can grant the operator role to another key"
  for:
  - evidence-2
  - justification
- id: "revoke"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "lib/solady/src/auth/OwnableRoles.sol"
  line: 213
  has: "function revokeRoles(address user, uint256 roles) public payable virtual onlyOwner {"
  says: "the owner can revoke a key's role"
  for:
  - evidence-2
- id: "owner"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  fn: "owner()(address)"
  is: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  says: "the owner who can grant and revoke roles"
  for:
  - evidence-2
  - justification
- id: "op-role"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  fn: "hasAllRoles(address,uint256)(bool)"
  args: ["0x1629ce9df01b10e7cf8837f559037a49d983aa10", 1]
  is: true
  says: "the key that signed a real request holds the operator role at the block"
  for:
  - what
- id: "tx-ok"
  tx: "0x38a6924c9d2d497e2c98c86dfa5befa9c240c95aa231addb49c53d0387b9f1e2"
  to: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  ok: true
  says: "a signed request to this gateway succeeded"
  for:
  - notes
- id: "paused"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  fn: "isPaused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for:
  - notes
- id: "pull"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "src/UniversalBridgeV1.sol"
  line: 217
  has: "SafeTransferLib.safeTransferFrom(req.tokenAddress, msg.sender, address(this), req.tokenAmount);"
  says: "the gateway moves the calling user's own tokens"
  for:
  - what
  - justification
- id: "team"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "src/UniversalBridgeV1.sol"
  line: 4
  has: "/// @author thirdweb"
  says: "the verified source names thirdweb as its author"
  for:
  - notes
- id: "up-ok"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  data: "0x4f1ef286000000000000000000000000cc004d427688bca6c03104cc6650d38580844bce00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  is: "0x"
  says: "the owner can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  data: "0x4f1ef286000000000000000000000000cc004d427688bca6c03104cc6650d38580844bce00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- universalbridgev1-f8ab2dbe-rotate-signer-before-migrating
---

## What happens

This gateway runs a user's payment or bridge transfer only with a request signed with ECDSA by a key that holds its operator role. A quantum attacker who derives that key can approve requests of its own. Each request spends only the tokens of the account that sends it.

## Evidence

- [initiateTransaction](https://etherscan.io/address/0xcc004d427688bca6c03104cc6650d38580844bce#code) recovers the request's signer with ECDSA and requires the operator role.
- The [owner](https://etherscan.io/address/0x1a472863cf21d5aa27f417df9140400324c48f22) can give the role to another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

initiateTransaction calls _verifyTransactionReq: expiry, the processed flag, an EIP-712 digest, ECDSA.recover and hasAllRoles(recovered, operator). It then moves msg.sender's tokens and calls the forward address in the request. A forged request can skip the fees. Rated LOW (exposure rubric): nothing others own can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 343 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xcc004d427688bca6c03104cc6650d38580844bce
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x1a472863cf21d5aa27f417df9140400324c48f22
- the verified source of 0xcc004d427688bca6c03104cc6650d38580844bce can upgrade: _authorizeUpgrade in UniversalBridgeV1 does not always revert
- Sourcify for 0xf8ab2dbe6c43bf1a856471182290f91d621ba76d: verified, name UniversalGatewayProxy
- Sourcify for 0xcc004d427688bca6c03104cc6650d38580844bce: verified, name UniversalBridgeV1
- value at block 26,700,000: 0.11 ETH + 2 priced tokens = $171
- Ruled out: a pull from another account: the tokens come from msg.sender.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
