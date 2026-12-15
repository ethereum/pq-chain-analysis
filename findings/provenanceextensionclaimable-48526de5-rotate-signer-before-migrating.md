---
id: provenanceextensionclaimable-48526de5-rotate-signer-before-migrating
format: 2
title: NFT claims stop if the voucher signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer's account takes real code; the owner or an admin can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48526de53938a84e2bfd74cdfd756a55a1f1bbfa'
  name: ProvenanceExtensionClaimable
  code: verified
  code_url: https://etherscan.io/address/0x1597449d1d701d2b75e83e6ae53cd10a67895330#code
  proxy_of: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe56cd1feedd6081b6ba1b80acb7834c2c9144efb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new voucher signer with addSigner and remove the old one before the old signer's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: contracts/mojito/ProvinanceExtensionClaimable.sol
  line: 215
  has: return digest.toEthSignedMessageHash().recover(voucher.signature);
  says: the voucher signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ozrecover
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: member
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: contracts/mojito/ProvinanceExtensionClaimable.sol
  line: 184
  has: require(signers.contains(getVoucherSigner(voucher)), "Signature invalid" );
  says: claim requires the recovered signer to be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: contracts/mojito/ProvinanceExtensionClaimable.sol
  lines:
  - 191
  - 192
  has: IERC721CreatorCore(voucher.extension) .mintExtension(voucher.claimer, voucher.tokenUri);
  says: after the checks, claim mints a token to the claimer through the extension
  for:
  - evidence-1
  - what
- id: addsigner
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: contracts/mojito/ProvinanceExtensionClaimable.sol
  lines:
  - 238
  - 240
  has: function addSigner(address signer) external adminRequired{ signers.add(signer);
  says: addSigner adds a key to the signer set, for the owner or an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removesigner
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: contracts/mojito/ProvinanceExtensionClaimable.sol
  lines:
  - 245
  - 247
  has: function removeSigner(address signer) external adminRequired{ signers.remove(signer);
  says: removeSigner removes a key from the signer set, for the owner or an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminreq
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol
  line: 42
  has: owner() == msg.sender || _admins.contains(msg.sender),
  says: adminRequired lets the owner or an approved admin call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update
  source: '0x1597449d1d701d2b75e83e6ae53cd10a67895330'
  file: contracts/mojito/ProvinanceExtensionClaimable.sol
  lines:
  - 131
  - 144
  has: function UpdateExtension(address extension,uint256 maxCap, bool isClaimable,uint32 startTime, uint32 endTime,uint32
    walletLimit) external adminRequired {
  says: the owner or an admin can set a new cap and new start and end times for an extension
  for:
  - what
- id: owner
  call: '0x48526de53938a84e2bfd74cdfd756a55a1f1bbfa'
  fn: owner()(address)
  is: '0xe56cd1feedd6081b6ba1b80acb7834c2c9144efb'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xe56cd1feedd6081b6ba1b80acb7834c2c9144efb'
  min: 33
  says: the owner has sent transactions and is a live key
  for:
  - justification
  - what
- id: signer
  call: '0x48526de53938a84e2bfd74cdfd756a55a1f1bbfa'
  fn: isSigner(address)(bool)
  args:
  - '0xba036a53d3f72a5e3998906008a4a3f00eceff52'
  is: true
  says: 0xba03...ff52 is in the signer set (the set's length slot 109 reads 1, and its first element is this key)
  for:
  - what
- id: signercode
  code: '0xba036a53d3f72a5e3998906008a4a3f00eceff52'
  is: empty
  says: the signer's account has no code at the block, so its signatures still count
  for:
  - what
- id: extset
  storage: '0x48526de53938a84e2bfd74cdfd756a55a1f1bbfa'
  slot: 103
  is: 1
  says: the extension set holds one extension
  for:
  - what
- id: extdata
  call: '0x48526de53938a84e2bfd74cdfd756a55a1f1bbfa'
  fn: extensions(address)(uint256,uint256,bool,uint32,uint32,uint32)
  args:
  - '0x6957f81ec9f0a1bc7d0e88ae77f47c9f08d8a123'
  is:
  - 1000
  - 1000
  - true
  - 1708966800
  - 1709053200
  - 5
  says: the one extension's cap is 1,000 with 1,000 minted, and its claim window ran from 2024-02-26 to 2024-02-27
  for:
  - what
- id: closed
  call: '0x48526de53938a84e2bfd74cdfd756a55a1f1bbfa'
  fn: claim((string,address,string,address,uint64,bytes))()
  args:
  - - x
    - '0x6957f81ec9f0a1bc7d0e88ae77f47c9f08d8a123'
    - u
    - '0x0000000000000000000000000000000000000001'
    - 1
    - '0x00'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: claim not started or it has already ended
  says: a claim at the block reverts because the claim window has ended
  for:
  - what
- id: paused
  call: '0x48526de53938a84e2bfd74cdfd756a55a1f1bbfa'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-48526de5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: ProvenanceExtensionClaimable proxy. claim mints only when the ECDSA-recovered voucher
    signer is in the stored signer set (one signer, no code); no ERC-1271. Nothing breaks unless that key holder
    moves to code: PQ-17 INFORMATIONAL. The claim window ended in 2024 with 1,000 of 1,000 minted, but the owner
    (live, nonce 33) can reopen it with UpdateExtension and replace the signer with addSigner and removeSigner.
    Refuter agrees; no corrections.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "68dcccf7df2441fdd890a7fce08b8dc5367152d23407de7e660da156c98e7936"
related: []
---

## What happens

This contract mints an NFT for a claim only when the voucher's ECDSA signer is in a set the owner or an admin can change. Its one claim closed in February 2024 at its 1,000 cap; an admin can reopen it. If the signer's account takes real code, vouchers fail until it is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x1597449d1d701d2b75e83e6ae53cd10a67895330#code) recovers the voucher signer with ECDSA and requires it to be in the signer set before minting.
- addSigner and removeSigner change the set; the [owner](https://etherscan.io/address/0xe56cd1feedd6081b6ba1b80acb7834c2c9144efb) or an approved admin can call them.

## Reviewer notes

### Mechanism

The proxy delegates to ProvenanceExtensionClaimable. claim (lines 169-195) requires not paused, the extension's start and end time, an approved extension, TOTAL_TOKENS+1 <= MAX_CAP, claimer == msg.sender, an unredeemed signature, then signers.contains(getVoucherSigner(voucher)) and the wallet limit, and then calls mintExtension on the extension. getVoucherSigner (lines 202-216) requires expiryTime >= block.timestamp and recovers the signer from an eth-signed hash with OpenZeppelin ECDSA, which calls ecrecover (ECDSA.sol line 139). addSigner and removeSigner (lines 238-247) are adminRequired: the owner or an address in _admins. At block 26,438,999: not paused; one signer 0xba03...ff52 (no code, nonce 0); one extension 0x6957...a123 with MAX_CAP 1000, TOTAL_TOKENS 1000, window 2024-02-26 to 2024-02-27, so a claim reverts with 'claim not started or it has already ended'. UpdateExtension (lines 131-144, adminRequired) can raise the cap and set new times, so the path is dormant, not closed. Owner 0xe56c...4efb (nonce 33, no code) is also the proxy's EIP-1967 admin; admins 0xda13...e635 and 0xbd5c...872d.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getVoucherSigner only calls ECDSA.recover (lines 202-216).
- Ruled out: path closed for good: the claim window ended and the cap is reached, but UpdateExtension lets the live owner or an admin raise the cap and set new times.
- Ruled out: a rated voucher finding: the voucher is a free claim (the hash ends in FREE CLAIM, line 211) with an expiry; nothing is paid for it, and the window is closed at the block, so no holder of a voucher has acted on it in a way migration would void.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which calls ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
