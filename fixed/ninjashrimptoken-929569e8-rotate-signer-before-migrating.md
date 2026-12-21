---
id: ninjashrimptoken-929569e8-rotate-signer-before-migrating
format: 2
title: Rewards signer must rotate its key before moving its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signing key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x929569e849324907151d002f07439169a1d02357'
  name: NinjaShrimpToken
  code: verified
  code_url: https://etherscan.io/address/0x929569e849324907151d002f07439169a1d02357#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSigningAddress before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: contracts/NST.sol
  line: 185
  has: address recoveredAddress = digest.recover(signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: contracts/NST.sol
  line: 186
  has: require(recoveredAddress == signingKey, "Invalid Signature");
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: zero-key
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: contracts/NST.sol
  line: 168
  has: require(signingKey != address(0), "rewards not enabled");
  says: the signed path requires a signing key to be set
  for:
  - notes
- id: entry
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: contracts/NST.sol
  line: 190
  has: function registerForRewards(bytes calldata signature, uint256 _tokenId, uint256 _rarity) public withValidSignature(signature,
    _tokenId, _rarity) {
  says: registerForRewards is the entry point gated by that signature check
  for:
  - evidence-1
  - what
- id: credit
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: contracts/NST.sol
  line: 195
  has: rewards[_msgSender()][_tokenId] = rewards[_msgSender()][_tokenId] + INITIAL_ISSUANCE;
  says: on a valid signature it credits a rewards balance to the caller
  for:
  - notes
- id: rotate
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: contracts/NST.sol
  lines:
  - 86
  - 88
  has: function setSigningAddress(address newSigningKey) public onlyOwner { signingKey = newSigningKey; }
  says: the owner can replace the signing key with setSigningAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-admin
  source: '0x929569e849324907151d002f07439169a1d02357'
  file: contracts/NST.sol
  line: 199
  has: function adminRarityRegistration(uint256 _tokenId, uint256 _rarity, address _tokenOwner) public onlyOwner
    {
  says: the owner can also register a rarity and grant rewards directly without a signature
  for:
  - notes
- id: key
  call: '0x929569e849324907151d002f07439169a1d02357'
  fn: signingKey()(address)
  is: '0x24e8ce2800a67fcec46cefaf159e628fe29d7b02'
  says: the signing key at the block is 0x24e8...7b02
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x929569e849324907151d002f07439169a1d02357'
  fn: owner()(address)
  is: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
  says: the owner that can call setSigningAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4'
  is: 13
  says: the owner account has sent transactions (nonce 13), so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-empty
  code: '0x24e8ce2800a67fcec46cefaf159e628fe29d7b02'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-live
  nonce: '0x24e8ce2800a67fcec46cefaf159e628fe29d7b02'
  is: 3
  says: the signing key's account has sent transactions (nonce 3)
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
- who: r-929569e8-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NinjaShrimpToken 0x929569e8: registerForRewards uses withValidSignature (NST.sol 167-188), which
    requires signingKey != 0, builds an EIP-712 digest over caller, token id and rarity, recovers with OpenZeppelin
    ECDSA.recover (185; ecrecover precompile ECDSA.sol 157) and requires recoveredAddress == signingKey (186); on
    success it records rarities[_tokenId] and credits 75 NST (190-197). setSigningAddress (86-88) is onlyOwner;
    owner() is 0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4 (EOA, nonce 13). At the block signingKey is 0x24e8ce2800a67fcec46cefaf159e628fe29d7b02
    (no code, live), so the path is enabled. No ERC-1271 path; no fixed gas amount; adminRarityRegistration (199)
    is owner-only. PQ-17 INFORMATIONAL migration notice: the signing key rotates via setSigningAddress before its
    account takes real code; a 7702 delegation still works. Refuter agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: registerForRewards uses withValidSignature (NST.sol 167-188), which recovers with ECDSA.recover (185, ecrecover precompile) and requires recoveredAddress == signingKey (186); setSigningAddress (86-88) is onlyOwner behind owner 0xc14a001c... (live EOA); signingKey 0x24e8ce28... has no code at the block. No ERC-1271 path; recovery forwards all gas; adminRarityRegistration is owner-only. Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "60594d521b5f51fe00ab43d60b797215b0347272a4a8013b42c47b20596f076a"
related: []
---

## What happens

NinjaShrimpToken's registerForRewards accepts an ECDSA signature from a stored signing key and requires the recovered address to equal it. If that key's account takes real code, signed registration fails until the owner replaces the key with setSigningAddress; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x929569e849324907151d002f07439169a1d02357#code) recovers each signature with ECDSA and requires the result to equal the stored signing key.
- The [owner](https://etherscan.io/address/0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4) can replace the signing key at any time with setSigningAddress.
- The [signing key](https://etherscan.io/address/0x24e8ce2800a67fcec46cefaf159e628fe29d7b02) is a separate account with no code at the block.

## Reviewer notes

### Mechanism

registerForRewards uses the withValidSignature modifier (NST.sol lines 167-188): it requires signingKey != address(0), builds an EIP-712 digest over the caller, token id and rarity, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile at ECDSA.sol line 157), and requires recoveredAddress == signingKey (line 186). On success it records rarities[_tokenId] and credits 75 NST of rewards to the caller (lines 190-197). setSigningAddress (lines 86-88, onlyOwner) replaces signingKey; owner() at the block is the EOA 0xc14a...fea4 with nonce 13. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a signature from the key's account stops recovering and registerForRewards reverts for every caller until the owner sets a new key; an EIP-7702 delegation still recovers. The owner can also grant rewards directly with adminRarityRegistration (line 199, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not a fixed-gas recovery: the source calls ECDSA.recover, which uses the ecrecover opcode (ECDSA.sol line 157); no gas amount is fixed in the code.
- Ruled out: not a user's own-signature gate: the recovered address is compared with signingKey (line 186), not the caller or a user argument.
- Ruled out: not a fixed signer: setSigningAddress (lines 86-88, onlyOwner) replaces signingKey, and owner() is a live EOA with nonce 13.
- Ruled out: no ERC-1271 path for a signer with code: withValidSignature only calls ECDSA.recover; the verified source has no isValidSignature.
- Ruled out: no second signed path: registerForRewards is the only function using withValidSignature; adminRarityRegistration and bulkAdminRarityRegistration are onlyOwner and let the owner grant rewards without the key, but do not let users register themselves.
- Ruled out: the signed path is enabled at the block: signingKey is set to 0x24e8ce2800a67fcec46cefaf159e628fe29d7b02, not zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
