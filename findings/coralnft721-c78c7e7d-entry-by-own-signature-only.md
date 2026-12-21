---
id: coralnft721-c78c7e7d-entry-by-own-signature-only
format: 2
title: NFT creators whose accounts take real code can no longer mint here
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a creator moves its account to real code; existing tokens are not affected.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc78c7e7d57a5729684a83936871b10289c838139'
  name: CoralNFT721
  code: verified
  code_url: https://etherscan.io/address/0xb42e80fd62750b30d18aa0c76bccf476dbb6d8c6#code
  proxy_of: '0xb42e80fd62750b30d18aa0c76bccf476dbb6d8c6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6414ef7736676d0b720bcd326097bf9426821936'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Redeem each creator's mint voucher before that creator moves its account to real code.
evidence_level: source
checks:
- id: minter-only
  source: '0xb42e80fd62750b30d18aa0c76bccf476dbb6d8c6'
  file: src/legacy/CoralNFT721.sol
  lines:
  - 182
  - 184
  has: hasRole(VOUCHER_MINTER_ROLE, _msgSender()), "Only an address with minter role can mint Token with Voucher."
  says: only a VOUCHER_MINTER_ROLE holder can send mintAndTransferVoucher
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xb42e80fd62750b30d18aa0c76bccf476dbb6d8c6'
  file: src/legacy/CoralNFT721.sol
  line: 267
  has: return ECDSAUpgradeable.recover(digest, signature);
  says: the mint voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: creator-eq
  source: '0xb42e80fd62750b30d18aa0c76bccf476dbb6d8c6'
  file: src/legacy/CoralNFT721.sol
  line: 189
  has: require(signer == voucher.creator, "Signer is not the same as creator for this Token.");
  says: the recovered signer must be the voucher's creator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb42e80fd62750b30d18aa0c76bccf476dbb6d8c6'
  file: src/legacy/CoralNFT721.sol
  line: 195
  has: _mint(voucher.creator, voucher.tokenID);
  says: the token is minted to the creator
  for:
  - action
  - justification
  - what
  - whose
- id: minter-count
  call: '0xc78c7e7d57a5729684a83936871b10289c838139'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xc0ff44a0c09956dd2ff054889f8b2a11721d1432b538964681db982fd87384df'
  is: 1
  says: one account holds VOUCHER_MINTER_ROLE
  for:
  - what
- id: minter
  call: '0xc78c7e7d57a5729684a83936871b10289c838139'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xc0ff44a0c09956dd2ff054889f8b2a11721d1432b538964681db982fd87384df'
  - 0
  is: '0xbbd64a2c11c9efcc94b50cc7f645ea9276e32471'
  says: the voucher minter, who sends every mint call, is 0xbbd64a2c11c9efcc94b50cc7f645ea9276e32471
  for:
  - what
- id: minter-eoa
  code: '0xbbd64a2c11c9efcc94b50cc7f645ea9276e32471'
  is: empty
  says: the voucher minter is an account without code
  for:
  - notes
- id: supply
  call: '0xc78c7e7d57a5729684a83936871b10289c838139'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: paused
  call: '0xc78c7e7d57a5729684a83936871b10289c838139'
  fn: paused()(bool)
  is: false
  says: the collection is not paused
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c78c7e7d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CoralNFT721: mintAndTransferVoucher is the only mint path, callable only by the voucher minter, and
    requires the recovered ECDSA signer to be the voucher''s creator; no token exists. PQ-21 INFORMATIONAL migration
    notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the creator loses and the
    minter sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. CoralNFT721: mintAndTransferVoucher is the only mint path, callable only by the voucher minter, and requires the recovered ECDSA signer to be the voucher's creator; no token exists. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the creator loses and the minter sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "e7740569430f3792fccf9ba4efc64980a727bbe2319e8eca061e83d93c52e8be"
related: []
---

## What happens

This NFT collection mints a token only from a voucher its creator signs with ECDSA, sent by one voucher minter account. A creator whose account takes real code can no longer mint, and cannot vouch in the minter's call; an EIP-7702 delegation keeps working. No token exists yet.

## Evidence

- [mintAndTransferVoucher](https://repo.sourcify.dev/contracts/full_match/1/0xb42e80fd62750b30d18aa0c76bccf476dbb6d8c6/) lets only the voucher minter call it and requires the recovered signer to be the voucher's creator.

## Reviewer notes

### Mechanism

mintAndTransferVoucher (CoralNFT721.sol, lines 170-203) requires the caller to hold VOUCHER_MINTER_ROLE (line 183), recovers the EIP-712 signer with ECDSAUpgradeable.recover (line 267, ecrecover at line 169 of the library, which reverts on a zero address) and requires it to equal voucher.creator (line 189), then mints the token to the creator (line 195). The only VOUCHER_MINTER_ROLE member at the block is the EOA 0xbbd64a2c11c9efcc94b50cc7f645ea9276e32471, so the creator does not send the checking call and its code cannot run first to vouch. totalSupply is 0 at the block, and the collection is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct mint path for the creator: the implementation has no other external mint function; _mint is reached only from mintAndTransferVoucher (lines 170-203).
- Ruled out: an ERC-1271 path for a creator with code: the check is ECDSA only (lines 262-268, 189).
- Ruled out: transferVoucher (lines 219-241) is an owner-signed transfer sent by VOUCHER_TRANSFER_ROLE; the owner can still transfer by a direct ERC-721 call, so it is a signed shortcut, not this issue.
- Ruled out: the admin (EOA 0x8abac9854d8b4f6afafade7c9f7697c1b8429487, DEFAULT_ADMIN_ROLE) could grant VOUCHER_MINTER_ROLE to a creator, which would let that creator send and vouch; nothing shows this is done.
- Ruled out: an unused implementation: this address is an initialized EIP-1967 proxy with roles set and name Zodiac Years.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
