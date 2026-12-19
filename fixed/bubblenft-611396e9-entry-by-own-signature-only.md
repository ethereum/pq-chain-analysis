---
id: bubblenft-611396e9-entry-by-own-signature-only
format: 2
title: BigBubble NFT mints signed by users stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop for users whose accounts take real code; the admin can still mint directly, so
  nothing is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x611396e9d90e69b36d09148816f52c82e3460762'
  name: BubbleNFT
  code: verified
  code_url: https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code
  proxy_of: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa2722461b0e31a8142d125d43c8ae153ae647bdb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Mint with batchMintTo, or add an ERC-1271 check to mint, for users whose accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x611396e9d90e69b36d09148816f52c82e3460762'
  fn: name()(string)
  is: BigBubble
  says: the collection's name at the block is BigBubble
  for:
  - what
- id: minter-only
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  line: 112
  has: public onlyRole(MINTER_ROLE) whenNotPaused {
  says: only a minter can call mint, and only while the contract is not paused
  for:
  - what
- id: recover
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 123
  - 126
  has: address signer = ECDSA.recover(
  says: mint recovers the signer of the mint inputs with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  line: 127
  has: require(signer == user, "Invalid signature");
  says: the recovered signer must be the user named in the mint inputs
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is an error, which recover turns into a revert
  for:
  - what
- id: batch
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 139
  - 145
  has: external onlyRole(DEFAULT_ADMIN_ROLE) whenNotPaused {
  says: batchMintTo lets the admin mint tokens from the same inputs with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x611396e9d90e69b36d09148816f52c82e3460762'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x63ebf63acd5310252ba7218ad7236218eac05dd0'
  is: true
  says: 0x63ebf63a holds the default admin role at the block
  for:
  - action
  - justification
  - what
- id: admin-batch
  call: '0x611396e9d90e69b36d09148816f52c82e3460762'
  from: '0x63ebf63acd5310252ba7218ad7236218eac05dd0'
  data: '0x5b07039f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fd4f2a3385ebed7cbf333d934aa7459e351d95250000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fd4f2a3385ebed7cbf333d934aa7459e351d95250000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a batchMintTo call from the admin with no signature succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-live
  nonce: '0x63ebf63acd5310252ba7218ad7236218eac05dd0'
  is: 248
  says: the admin key has sent 248 transactions
  for:
  - justification
  - what
- id: admin-code
  code: '0x63ebf63acd5310252ba7218ad7236218eac05dd0'
  is: delegation
  says: the admin is an account with an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: minter-role
  call: '0x611396e9d90e69b36d09148816f52c82e3460762'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0x63ebf63acd5310252ba7218ad7236218eac05dd0'
  is: true
  says: 0x63ebf63a also holds the minter role
  for:
  - what
- id: not-paused
  call: '0x611396e9d90e69b36d09148816f52c82e3460762'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - justification
  - what
- id: supply
  call: '0x611396e9d90e69b36d09148816f52c82e3460762'
  fn: totalSupply()(uint256)
  is: 1034
  says: 1,034 tokens exist, so the proxy is in use
  for:
  - what
- id: user-cannot-mint
  call: '0x611396e9d90e69b36d09148816f52c82e3460762'
  from: '0xfd4f2a3385ebed7cbf333d934aa7459e351d9525'
  data: '0x5d5580b80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe2517d3f000000000000000000000000fd4f2a3385ebed7cbf333d934aa7459e351d9525f0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  says: a token holder calling mint itself is refused for lacking the minter role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-611396e9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Added row: BigBubble NFT proxy running BubbleNFT. mint (minter role) accepts only an ECDSA signature
    by the user it names, checked at mint time; no ERC-1271. A user has no direct mint, so moved from PQ-19 to PQ-21
    (entry-by-own-signature-only), INFORMATIONAL; the admin can mint the same items with batchMintTo (which sets
    no 24-hour cooldown). Correction: the author first filed PQ-19; the reader aligned it with the two other BubbleNFT
    proxies of this lane. Refuter agrees.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "43b1449aab0bc9071b0a77c750191a555d7cc7a514d15a115aa98607e2c8821e"
related: []
---

## What happens

BigBubble mints NFTs when a minter submits the user's ECDSA signature over the mint; no ERC-1271 check stands beside it. A user whose account takes real code can no longer sign a mint; an EIP-7702 delegation keeps working. The admin can still mint directly.

## Evidence

- [mint](https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code) recovers the signer with ECDSA and requires it to equal the user named in the mint.
- [batchMintTo](https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code) lets the admin mint the same tokens with no signature.

## Reviewer notes

### Mechanism

The proxy runs BubbleNFT. mint (lines 109-135) is open only to the minter role and only while not paused (line 112). It checks that all inputs share one user, rejects a reused signature, hashes the inputs, recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed hash (lines 123-126) and requires signer == user (line 127). ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 148-150, 172-173), which is what EIP-8151 returns for an account with real code. There is no ERC-1271 branch. batchMintTo (lines 139-145) lets the default admin mint the same inputs with no signature, but with no 24-hour transfer cooldown. At the block the contract is not paused, 1,034 tokens exist, and 0x63ebf63a holds both the admin and minter roles, is an EOA with an EIP-7702 delegation and has sent 248 transactions; it also owns the ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: paused() is false at the block, and a live key holds the minter role (hasRole true, nonce 248), so the signed path is open.
- Ruled out: unused-implementation: the proxy itself is initialized (initializer slot 1) and has minted 1,034 tokens (totalSupply).
- Ruled out: erc1271: mint has no ERC-1271 or code-size branch (lines 109-135).
- Ruled out: direct-path: a user cannot call mint itself (a call from a token holder reverts with AccessControlUnauthorizedAccount); the only path without a signature is the admin's batchMintTo, which a call from the admin at the block accepts, without the 24-hour transfer cooldown that mint sets.
- Ruled out: breaks-by-itself: ECDSA.recover forwards all gas to the precompile; no fixed gas amount is in the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
