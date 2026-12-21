---
id: bubblenft-ac452b64-entry-by-own-signature-only
format: 2
title: BigBubble signed mints refuse users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A user loses the signed mint only by moving its own account to real code first.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac452b64800a6ee960ef8bbd8d1afbd0f97b46d9'
  name: BubbleNFT
  code: verified
  code_url: https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code
  proxy_of: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1bd347a95adcd5d5df5bf865e8434b1e929b3c35'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users that accounts with real code cannot sign mint requests; EIP-7702 delegations still can.
evidence_level: source
checks:
- id: recover
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 123
  - 127
  has: require(signer == user, "Invalid signature");
  says: mint recovers the signature with ECDSA and requires it to equal the request's user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: minter
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  line: 112
  has: public onlyRole(MINTER_ROLE) whenNotPaused {
  says: only a minter can submit a signed mint, while the contract is not paused
  for:
  - evidence-1
  - what
- id: batch
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: contracts/BubbleNFT.sol
  lines:
  - 139
  - 145
  has: external onlyRole(DEFAULT_ADMIN_ROLE) whenNotPaused {
  says: the admin role mints to any receivers without a signature
  for:
  - what
- id: ozzero
  source: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x1f3b4decd92e94a07508fd4388cc3882ddcbc441'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: name
  call: '0xac452b64800a6ee960ef8bbd8d1afbd0f97b46d9'
  fn: name()(string)
  is: BigBubble
  says: the collection is named BigBubble
  for:
  - what
- id: paused
  call: '0xac452b64800a6ee960ef8bbd8d1afbd0f97b46d9'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - notes
- id: supply
  call: '0xac452b64800a6ee960ef8bbd8d1afbd0f97b46d9'
  fn: totalSupply()(uint256)
  is: 300
  says: 300 tokens exist at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac452b64, the row's refuter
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
    (entry-by-own-signature-only), INFORMATIONAL; the admin (live, nonce 248) can mint the same items with batchMintTo.
    Refuter agrees; no corrections.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "d5bbebf5f61e006007d29b1e8158aa1c4643e235acec1f9d386418e56061d8b1"
related: []
---

## What happens

The BigBubble NFT mints tokens when a minter submits a request that the named user signed with ECDSA. A user whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The admin can still mint to anyone without a signature.

## Evidence

- [mint](https://etherscan.io/address/0x1f3b4decd92e94a07508fd4388cc3882ddcbc441#code) recovers the signature with ECDSA and reverts unless it equals the request's user.

## Reviewer notes

### Mechanism

The proxy delegates to BubbleNFT. mint (BubbleNFT.sol lines 109-135) is callable only by MINTER_ROLE and when not paused; it requires every item to share one user, rejects a reused signature hash, recovers the EIP-191 hash of the items with OpenZeppelin ECDSA.recover (lines 123-126) and requires the result to equal that user (line 127). ECDSA.recover calls ecrecover and reverts when it returns zero (ECDSA.sol lines 148-150, 173); under EIP-8151 it returns nothing for a user with real code, so the mint reverts. There is no ERC-1271 path. batchMintTo (lines 139-145) lets DEFAULT_ADMIN_ROLE mint to any address with no signature. At the block the contract is not paused and has minted 300 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed shortcut beside a direct call by the user: the user cannot call mint (MINTER_ROLE only, line 112) and no function mints for the caller; only the admin's batchMintTo mints without a signature.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the implementation's code.
- Ruled out: a paused or closed path: paused() is false at the block.
- Ruled out: a fixed gas amount: OpenZeppelin's ECDSA uses Solidity's ecrecover, which forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
