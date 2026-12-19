---
id: bubblenft-b36fdb23-entry-by-own-signature-only
format: 2
title: BigBubble NFT mint requests stop working for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user that moves to real code loses signed mints; the admin can still mint the same tokens
  directly.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb36fdb237b133799424d5e476533ff80b9c8a5d1'
  name: BubbleNFT
  code: verified
  code_url: https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code
  proxy_of: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4ea624338502c9e87be6a7324ca0178cf1ea39a8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Mint with batchMintTo for users whose accounts take real code, or upgrade mint to ask such accounts through
  ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 109
  - 127
  has: require(signer == user, "Invalid signature");
  says: mint, callable by a minter when not paused, recovers the signature with ECDSA and requires it to equal the
    user in the request
  for:
  - evidence-1
  - justification
  - what
- id: minter
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  line: 112
  has: onlyRole(MINTER_ROLE) whenNotPaused
  says: only a holder of the minter role submits mint requests
  for:
  - what
- id: batch
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 139
  - 145
  has: _mintToken(mintInputs[i], block.timestamp);
  says: batchMintTo lets the admin role mint the same items with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xb36fdb237b133799424d5e476533ff80b9c8a5d1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb2d95451282130f890642ac65222a491969df99e'
  is: 'true'
  says: a Safe holds the default admin role at the block
  for:
  - action
  - justification
- id: proxyadmin
  call: '0x4ea624338502c9e87be6a7324ca0178cf1ea39a8'
  fn: owner()(address)
  is: '0xb2d95451282130f890642Ac65222A491969DF99e'
  says: the same Safe owns the ProxyAdmin that can upgrade the proxy
  for:
  - action
- id: paused
  call: '0xb36fdb237b133799424d5e476533ff80b9c8a5d1'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused at the block
  for:
  - what
- id: name
  call: '0xb36fdb237b133799424d5e476533ff80b9c8a5d1'
  fn: name()(string)
  is: BigBubble
  says: the collection's name is BigBubble
  for:
  - what
- id: supply
  call: '0xb36fdb237b133799424d5e476533ff80b9c8a5d1'
  fn: totalSupply()(uint256)
  is: '1617'
  says: 1,617 tokens exist, so the proxy is in use
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b36fdb23, the row's refuter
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
  claims: "84fddc1be439c20e04b819b638476ac143bae22ea5be2018fb35c0cef38b2431"
related: []
---

## What happens

This BigBubble NFT mints when a minter submits the user's ECDSA signature of the request. If the user's account takes real code, the mint reverts; an EIP-7702 delegation keeps working. The admin can still mint the same tokens without a signature. Minting is not paused.

## Evidence

- [mint](https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code) recovers the signature with ECDSA and requires it to equal the user named in the request.
- [batchMintTo](https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code) lets the admin mint the same requests with no signature.

## Reviewer notes

### Mechanism

mint (BubbleNFT.sol lines 109-135) is onlyRole(MINTER_ROLE) and whenNotPaused. It requires every item to name the same user, refuses a signature hash already used, hashes the items' signed fields (lines 215-231), recovers the signer from the eth-signed hash with OpenZeppelin ECDSA.recover and requires signer == user (line 127), then mints each item to its 'to' with a 24-hour transfer cooldown. Under EIP-8151 a user whose account has real code recovers nothing and the call reverts. batchMintTo (lines 139-145), callable by DEFAULT_ADMIN_ROLE when not paused, mints the same MintInfo items with no signature and no cooldown. At block 26,438,999 the proxy is initialized, not paused, 1,617 tokens exist, DEFAULT_ADMIN_ROLE is held by a Safe that also owns the ProxyAdmin, so the team can mint directly or upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: mint only calls ECDSA.recover and compares with user (lines 123-127).
- Ruled out: a signature rechecked later (PQ-15): the minter submits the user's signature in the same call that mints; nothing on chain acts on it earlier.
- Ruled out: a failure with nobody migrating: the recovery goes through the library's ecrecover with all remaining gas; no fixed gas amount is in the source.
- Ruled out: an unused address: the proxy is initialized and 1,617 tokens exist at the block.
- Ruled out: a direct mint by the user itself (PQ-19): mint needs MINTER_ROLE and the user has no mint of its own; the only path without a signature is the admin's batchMintTo, which sets no 24-hour transfer cooldown (cooldownExpired = block.timestamp), unlike mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
