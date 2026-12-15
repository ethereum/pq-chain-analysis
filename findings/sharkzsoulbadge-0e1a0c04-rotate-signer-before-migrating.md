---
id: sharkzsoulbadge-0e1a0c04-rotate-signer-before-migrating
format: 2
title: Sharkz badge whitelist signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; an admin can replace the signer, and minting is off
  today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  name: SharkzSoulBadge
  project: sharkz-entertainment
  code: verified
  code_url: https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code
  copies: 4
  family: ff7a20e92a3f6cf30b53227896f057cc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before its account moves to real code, and before minting is turned back
  on.
evidence_level: source
checks:
- id: whitelist
  source: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  file: contracts/lib/712/EIP712Whitelist.sol
  line: 62
  has: 'require(eip712Signer == _recoverSigner(_signature), "EIP712: Invalid Signature");'
  says: the whitelist check requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  file: contracts/lib/712/EIP712Whitelist.sol
  line: 85
  has: return digest.recover(_signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: mint
  source: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  file: contracts/sharkz/SharkzSoulBadge.sol
  lines:
  - 211
  - 217
  has: checkWhitelist(_signature)
  says: whitelistMint mints after the whitelist signature check
  for:
  - evidence-1
  - what
- id: runmint
  source: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  file: contracts/sharkz/SharkzSoulBadge.sol
  line: 166
  has: require(mintMode > 0, 'Minting disabled');
  says: minting requires a mint mode above zero
  for:
  - evidence-1
  - justification
  - what
- id: mintmode
  call: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  fn: mintMode()(uint256)
  args: []
  is: '0'
  says: minting is disabled at the block
  for:
  - evidence-1
  - justification
  - what
- id: setmode
  source: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  file: contracts/sharkz/SharkzSoulBadge.sol
  line: 134
  has: function setMintMode(uint256 _mode) external virtual onlyAdmin
  says: an admin can change the mint mode
  for:
  - what
- id: setsigner
  source: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  file: contracts/lib/712/EIP712Whitelist.sol
  lines:
  - 55
  - 56
  has: function setSigner(address _addr) public onlyAdmin {
  says: an admin can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  fn: isAdmin(address)(bool)
  args:
  - '0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b'
  is: 'true'
  says: 0x1ddf55d5... is an admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: signer
  call: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  fn: eip712Signer()(address)
  args: []
  is: '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  says: the stored signer is set at the block
  for:
  - action
  - what
- id: signercode
  code: '0x836909ce423fcc0020092fe7050d992fdf45c37e'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
  - what
- id: team
  source: '0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac'
  file: contracts/sharkz/SharkzSoulBadge.sol
  line: 15
  has: 'Creator: Sharkz Entertainment'
  says: the verified source names Sharkz Entertainment as creator
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0e1a0c04, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SharkzSoulBadge''s whitelist mint accepts an ECDSA signature from one stored signer (no ERC-1271
    path); a live admin (no code, 36 transactions) replaces it with setSigner. Minting is off at the block (mintMode
    0) and the admin can turn it back on; the card states the dormancy. publicMint is a different act on other terms.
    Project slug from the verified source header. Re-rated LOW to INFORMATIONAL, PQ-17. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint trusts only the stored ECDSA signer (EIP712Whitelist.sol:62,85), setSigner/setMintMode are onlyAdmin, an EOA admin is live, mintMode is 0 at the block"
  claims: "0c3b6f9c2e374e74fae8c14cd2aadf239d0e6cb0e999980c0bcea549a1fbc853"
related: []
---

## What happens

Holders mint this Sharkz badge with whitelistMint when the stored signer has signed for them with ECDSA. Minting is off at this block; an admin can turn it on and replace the signer. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation still works.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code) mints only when the signature recovers to the stored signer; minting is off at this block.
- [setSigner](https://etherscan.io/address/0x0e1a0c04ebe94cf43478aabc7e25f82ceddf67ac#code) lets any admin replace the signer; an admin account without code is listed at this block.

## Reviewer notes

### Mechanism

whitelistMint (SharkzSoulBadge.sol, lines 211-217) runs the checkWhitelist modifier (EIP712Whitelist.sol, lines 61-64), which requires eip712Signer to equal the address OpenZeppelin ECDSA recovers from an EIP-712 digest of the caller (lines 72-86). The mint itself (_runMint, line 166) requires mintMode > 0; mintMode is 0 at the block, so the signed path is dormant. setMintMode (line 134) and setSigner (EIP712Whitelist.sol, lines 55-59) are onlyAdmin. The signer 0x836909ce... is the deployer (SetSigner in the creation transaction 0x99a24a92...), is an account without code, and is no longer an admin; 0x1ddf55d5... was added as admin (AdminCreated, tx 0x213c7947...) and is an admin at the block, an account without code that has sent 36 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: checkWhitelist compares only the ECDSA-recovered address (EIP712Whitelist.sol lines 61-64, 85).
- Ruled out: path closed for good: minting is off (mintMode 0) but a live admin account can call setMintMode and setSigner.
- Ruled out: direct paths: publicMint (when mintMode > 0) and ownerMint (admin) mint without the signer's signature, so the signer is a whitelist shortcut, not the only way to mint.
- Ruled out: a failure under EIP-8151 with nobody migrating: the recovery uses OpenZeppelin ECDSA with all gas forwarded; no fixed gas amount.
- Ruled out: the row's other three copies were not read; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
