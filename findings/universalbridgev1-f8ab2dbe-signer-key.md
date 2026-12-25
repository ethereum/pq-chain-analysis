---
id: universalbridgev1-f8ab2dbe-signer-key
format: 2
title: "Payment bridge entry accepts requests on one forgeable ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged request makes the gateway call any contract, so it takes what the gateway holds; the owner can upgrade it."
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
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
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
- id: "forward"
  source: "0xcc004d427688bca6c03104cc6650d38580844bce"
  file: "src/UniversalBridgeV1.sol"
  lines: [218, 221]
  has: "_call(req.forwardAddress, sendValue, req.callData);"
  says: "a request with calldata makes the gateway call the forward address with it"
  for:
  - what
  - justification
  - notes
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"]
  is: 1796380
  says: "the gateway holds 1.80 USDC"
  for:
  - evidence-3
- id: "test-key-no-role"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  data: "0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000001b691c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004123d528f695c76dac9f93885b53938968debb11b4fa21b6a8c933d3c4c9656b5f643ec3b79f7bd2ab7a28873f5257cc297aa3e3c66fc81f2ff2ef7a4d127b7bc61b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x000000000000000000000000000000000000beef":
      code: "0x600160005260206000f3"
  reverts_with: "0x1573f645"
  says: "a request signed by a test key without the operator role is refused (UniversalBridgeVerificationFailed)"
  for:
  - evidence-3
- id: "test-key-takes"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  data: "0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000001b691c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004123d528f695c76dac9f93885b53938968debb11b4fa21b6a8c933d3c4c9656b5f643ec3b79f7bd2ab7a28873f5257cc297aa3e3c66fc81f2ff2ef7a4d127b7bc61b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x000000000000000000000000000000000000beef":
      code: "0x600160005260206000f3"
    "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d":
      stateDiff:
        "0x2dbcebcf49fd63a7a3ad6fe6ce211f5714cb3223da5850f0d147b80de0434c37": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with the test key given the operator role, its request forwards a transfer of all the gateway's 1.80 USDC"
  for:
  - what
  - evidence-3
  - justification
- id: "test-key-more"
  call: "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d"
  data: "0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000001b691d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bef9a9b923dde92300dd3b8ad8a3222634006d60e332ec993a1f725a9931612b7cbab6f57da016c7f24f6255996f78d13ecbbc0f02470d3870f23f7a2d812b101c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0x000000000000000000000000000000000000beef":
      code: "0x600160005260206000f3"
    "0xf8ab2dbe6c43bf1a856471182290f91d621ba76d":
      stateDiff:
        "0x2dbcebcf49fd63a7a3ad6fe6ce211f5714cb3223da5850f0d147b80de0434c37": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "ERC20: transfer amount exceeds balance"
  says: "the same request for one unit more is refused, so the USDC moved is the gateway's own"
  for:
  - evidence-3
- id: "owner-key"
  code: "0x1a472863cf21d5aa27f417df9140400324c48f22"
  is: empty
  says: "the owner is one key account"
  for:
  - justification
- id: whose-src
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  line: 123
  has: some bridges may refund need a way to get funds back to user
  says: the source says what stays in the gateway is bridge refunds owed to users
  for:
  - notes
  - whose
- id: fees-leave
  source: '0xcc004d427688bca6c03104cc6650d38580844bce'
  file: src/UniversalBridgeV1.sol
  line: 314
  has: SafeTransferLib.safeTransferFrom(tokenAddress, msg.sender, protocolFeeRecipient, protocolFee);
  says: the protocol fee is taken from the sender in the same call, not from the gateway's balance
  for:
  - notes
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf8ab2dbe6c43bf1a856471182290f91d621ba76d'
  is: 108261742278198094
  says: the gateway holds 0.108261742278198094 ETH at the block
  for:
  - notes
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf8ab2dbe6c43bf1a856471182290f91d621ba76d'
  is: 50125
  says: the gateway holds 0.050125 USDT at the block
  for:
  - notes
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aee0-fc99-72dd-98e2-380e96267349, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold: the request needs the ECDSA operator key, a test key takes the gateway's 1.80 USDC, and the source says the balance is refunds owed to users; the owner can upgrade."
  claims: "62da13d9aa9a3b3b147f8963d5118eeed35afddcc68bc32f6095c9b9153b0f5f"
related:
- universalbridgev1-f8ab2dbe-rotate-signer-before-migrating
---

## What happens

This gateway runs a user's payment or bridge transfer only on a request signed with ECDSA by a key with its operator role. A quantum attacker who derives that key can sign requests of its own. The call a request forwards runs as the gateway, so a forged one can move the tokens the gateway holds.

## Evidence

- [initiateTransaction](https://etherscan.io/address/0xcc004d427688bca6c03104cc6650d38580844bce#code) recovers the request's signer with ECDSA and requires the operator role.
- The [owner](https://etherscan.io/address/0x1a472863cf21d5aa27f417df9140400324c48f22) can give the role to another key, which still signs with ECDSA.
- With a test key given the role, a request's forwarded call moves all 1.80 USDC [the gateway](https://etherscan.io/address/0xf8ab2dbe6c43bf1a856471182290f91d621ba76d) holds; one unit more is refused.

## Reviewer notes

### Mechanism

initiateTransaction calls _verifyTransactionReq: expiry, the processed flag, an EIP-712 digest, ECDSA.recover and hasAllRoles(recovered, operator). It then pulls msg.sender's tokens and, when the request carries calldata, calls the forward address with it from the gateway (line 221), so a forged request can also spend any allowance users left to the gateway. What stays in the gateway is refunds owed to users (source line 123 above withdrawTo); fees are pulled from the sender and paid in the same call (_distributeFees), so they do not stay. Rated MEDIUM (exposure rubric, step 3): the owner's upgrade. whose: users.

### Checks

- eth_getCode at block 26,700,000: 343 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xcc004d427688bca6c03104cc6650d38580844bce
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x1a472863cf21d5aa27f417df9140400324c48f22
- the verified source of 0xcc004d427688bca6c03104cc6650d38580844bce can upgrade: _authorizeUpgrade in UniversalBridgeV1 does not always revert
- Sourcify for 0xf8ab2dbe6c43bf1a856471182290f91d621ba76d: verified, name UniversalGatewayProxy
- Sourcify for 0xcc004d427688bca6c03104cc6650d38580844bce: verified, name UniversalBridgeV1
- value at block 26,700,000: 0.11 ETH + 2 priced tokens = $171
- The pull takes only msg.sender's tokens; the forwarded call is what reaches the gateway's own.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- What the gateway holds at the block: 0.108261742278198094 ETH, 1.79638 USDC and 0.050125 USDT. The verified source says the balance withdrawTo pays is for refunds back to the user (whose-src); fees leave in the same call (fees-leave).
- Guards at the block: not paused, expiry, an unprocessed id, no restricted address. The path is live.
- The test request: key 0xf39f…2266 (a public test key) given role 1 by stateDiff of its Solady role slot; the pull uses a stand-in token whose code returns true; the forwarded call is USDC.transfer(0xdead, 1,796,380).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: re-rated LOW to MEDIUM (exposure rubric, step 1: a forged request's forwarded call takes what the gateway holds, shown with a test key; step 3: the owner's upgrade).
- 2026-12-25: question answered: the verified source says the balance withdrawTo pays is for refunds back to the user, and fees leave in the same call, so whose is users; MEDIUM kept (step 3: the owner's upgrade).
