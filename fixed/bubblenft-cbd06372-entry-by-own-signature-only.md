---
id: bubblenft-cbd06372-entry-by-own-signature-only
format: 2
title: Signed mints stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A user who moves to real code loses only the signed mint; the admin can still mint for that user.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbd0637234283a11fc4e5221814824e49f53ff97'
  name: BubbleNFT
  code: verified
  code_url: https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code
  proxy_of: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9edbf263ce161e145a81626e85320e6a3ea455a4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Mint pending requests for users before their accounts take real code, and mint for them with batchMintTo
  afterwards.
evidence_level: source
checks:
- id: mintfn
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  line: 112
  has: ) public onlyRole(MINTER_ROLE) whenNotPaused {
  says: mint can only be called by a minter, and only while not paused
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 123
  - 126
  has: address signer = ECDSA.recover(
  says: the signature over the mint items is recovered with ECDSA, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: user
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  line: 127
  has: require(signer == user, "Invalid signature");
  says: the recovered address must be the user named in the mint items
  for:
  - action
  - evidence-1
  - justification
  - what
- id: batch
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 139
  - 145
  has: _mintToken(mintInputs[i], block.timestamp);
  says: batchMintTo, for the admin role, mints the same items with no signature
  for:
  - action
  - evidence-2
  - justification
- id: adminrole
  call: '0xcbd0637234283a11fc4e5221814824e49f53ff97'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb2d95451282130f890642Ac65222A491969DF99e'
  is: true
  says: the Safe 0xb2d95451 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: minterrole
  call: '0xcbd0637234283a11fc4e5221814824e49f53ff97'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0xb2d95451282130f890642Ac65222A491969DF99e'
  is: true
  says: the same Safe holds the minter role at the block
  for:
  - notes
- id: threshold
  call: '0xb2d95451282130f890642ac65222a491969df99e'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe needs 2 signatures
  for:
  - evidence-2
- id: owners
  call: '0xb2d95451282130f890642ac65222a491969df99e'
  fn: getOwners()(address[])
  is:
  - '0x1bcfe9aef23e756c9f28ceb43d2839abc5b8542b'
  - '0x845396a2dcf37d40dbe58e1b44dafe5380211708'
  - '0xc3840b76f8b2b851d3da15b57898859bb85a4bd4'
  - '0x9ecae3eee23c83acfd453dc390636d5e53fa8401'
  says: the admin Safe has four owners
  for:
  - evidence-2
- id: notpaused
  call: '0xcbd0637234283a11fc4e5221814824e49f53ff97'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - action
- id: nextid
  call: '0xcbd0637234283a11fc4e5221814824e49f53ff97'
  fn: nextTokenId()(uint256)
  is: '1'
  says: the next token id is still the first one, so no token was ever minted
  for:
  - what
- id: supply
  call: '0xcbd0637234283a11fc4e5221814824e49f53ff97'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cbd06372, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: signing before migrating is not enough, the signature is recovered when mint runs; it
    should say mint for those users before they migrate, or use batchMintTo after (the card was edited after this
    answer)'
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Added row: BubbleNFT proxy. mint (minter role, not paused) accepts only an ECDSA signature by the
    user it names, checked when mint runs; no ERC-1271. A user has no direct mint, so moved from PQ-19 to PQ-21
    (entry-by-own-signature-only), INFORMATIONAL; the admin Safe (2-of-4, holds admin and minter roles) can mint
    for them with batchMintTo. Correction after the refuter: the action said users could sign before migrating,
    but the signature is checked at mint time; it now says to mint pending requests before they migrate and use
    batchMintTo after.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "8accf2f99c2172e5eb32c159034bc8ff313a4c955762433c301382f7fe6f3b11"
related: []
---

## What happens

This NFT collection mints when a minter submits a user's ECDSA signature; the recovered address must equal the user named. A user whose account takes real code can no longer sign a mint; an EIP-7702 delegation keeps working. No token has been minted yet.

## Evidence

- [mint](https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code) needs the minter role and requires the ECDSA-recovered signer to be the user named in the mint.
- [batchMintTo](https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code) lets the admin mint without a signature; a 2-of-4 Safe holds the admin role.

## Reviewer notes

### Mechanism

mint (BubbleNFT.sol, lines 109-135) is onlyRole(MINTER_ROLE) and whenNotPaused, requires a non-empty list whose items share one user, requires the signature hash unused, hashes the items, recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed message hash (lines 123-126) and requires signer == user (line 127); then it mints each item. ECDSA.recover asks no ERC-1271 path. batchMintTo (lines 139-145) is onlyRole(DEFAULT_ADMIN_ROLE) and whenNotPaused and mints the same MintInfo items with no signature. At the block the proxy is initialized (MiniBubble, version 1), not paused, nextTokenId is 1 and totalSupply 0, so no token was ever minted. The Safe 0xb2d95451 (1.3.0, threshold 2 of 4 owners) holds DEFAULT_ADMIN_ROLE and MINTER_ROLE and owns the ProxyAdmin 0x9edbf263, which can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signed-shortcut-lost: the user has no direct call for the same mint; mint needs the minter role and batchMintTo the admin role (lines 112, 141), so the recovered address is the user named in the call, which makes this an entry by own signature.
- Ruled out: path-closed: paused() is false at the block, the proxy is initialized and a live 2-of-4 Safe holds the minter role, so the signed path is open.
- Ruled out: an ERC-1271 path: mint calls only ECDSA.recover (lines 123-127).
- Ruled out: breaks-by-itself: mint forwards all gas through ECDSA.recover; no fixed gas amount is in the source, and no real transaction exists to replay since nothing was minted.
- Ruled out: other copies: proxies 0xac452b64, 0xb36fdb23 and 0x611396e9 run the same implementation and are their own rows; the implementation 0x15cd2877 was removed as not in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
