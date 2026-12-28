---
id: eyesoffashionnft-accesspass-3b9fd1c2-fixed-signer
format: 2
title: Whitelist mint signer must keep a plain key, not move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  name: EyesofFashionNFT_AccessPass
  code: verified
  code_url: https://etherscan.io/address/0x3b9fd1c2002d1029a1b688950eb58aac63638c5a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4efc86aebfd0ca435e8835b39b7d8b6c806dfce1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code, or have the owner switch to public minting with setOnlyWhitelisted(false)
  first.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  file: EyesofFashionNFT_AccessPass_flat.sol
  lines:
  - 705
  - 708
  has: require(signer == _signer
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  file: EyesofFashionNFT_AccessPass_flat.sol
  line: 700
  has: _signer = signer;
  says: the signer is assigned in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: mode
  call: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  fn: onlyWhitelisted()(bool)
  is: true
  says: presale mode is on
  for:
  - what
- id: paused
  call: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: supply
  call: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  fn: totalSupply()(uint256)
  is: '657'
  says: 657 minted
  for:
  - what
- id: cap
  call: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  fn: maxSupply()(uint256)
  is: '960'
  says: cap is 960
  for:
  - what
- id: owner
  call: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  fn: owner()(address)
  is: '0x4EFC86AEBfD0cA435E8835b39b7D8b6c806dFcE1'
  says: the owner address
  for:
  - action
  - justification
- id: owner-mode
  source: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  file: EyesofFashionNFT_AccessPass_flat.sol
  line: 1607
  has: function setOnlyWhitelisted(bool _state) public onlyOwner
  says: only the owner switches presale mode
  for:
  - action
  - justification
- id: signer-code
  code: '0xd17b6ff2496fc08d33fd34971d9253e1f3d74fe3'
  is: empty
  says: the signer account has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0xd17b6ff2496fc08d33fd34971d9253e1f3d74fe3'
  is: 0
  says: the signer never sent a transaction
  for:
  - what
- id: presale
  source: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  file: EyesofFashionNFT_AccessPass_flat.sol
  lines:
  - 1499
  - 1503
  has: isValidWhitelistSignature(signature)
  says: presaleMint runs the whitelist signature modifier
  for:
  - evidence-1
  - what
- id: presale-guards
  source: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  file: EyesofFashionNFT_AccessPass_flat.sol
  lines:
  - 1505
  - 1506
  has: require(onlyWhitelisted
  says: presaleMint requires presale mode and not paused
  for:
  - what
- id: address-limit
  source: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  file: EyesofFashionNFT_AccessPass_flat.sol
  line: 1510
  has: <= nftPerAddressLimit
  says: presaleMint caps mints per address at the stored limit
  for:
  - what
- id: public-mint
  source: '0x3b9fd1c2002d1029a1b688950eb58aac63638c5a'
  file: EyesofFashionNFT_AccessPass_flat.sol
  lines:
  - 1515
  - 1517
  has: require(!onlyWhitelisted
  says: mint() works in public mode and takes no signature
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x4efc86aebfd0ca435e8835b39b7d8b6c806dfce1'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - justification
- id: "who-sends"
  source: "0x3b9fd1c2002d1029a1b688950eb58aac63638c5a"
  file: "EyesofFashionNFT_AccessPass_flat.sol"
  line: 1512
  has: "_mintLoop(msg.sender, _mintAmount);"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b9fd1c2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): filed under fixed-signer (not rotate-signer): the
    whitelist signer is set only in the constructor and no setter was found in the verified source; presale mode
    on, not paused, 657 of 960 minted; the owner can switch to public minting.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (flat.sol:1499-1513) needs recover()==_signer (705-708), _signer set only in the constructor; signer has no code, nonce 0; guards read live (not paused, presale on, 657<960)."
  claims: "65a72bd24cb78e6d29bbedc9dd99a6077a8a1111ea14604ab2a41c834533a8d5"
- who: "skylenet:T-01a266fe-6c55-75a3-b8e8-e50629ea4193, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires the constructor-set signer (705-708, 700), with no setter and no ERC-1271; onlyWhitelisted is true, not paused, 657/960 minted, so the signed path is live."
  claims: "65a72bd24cb78e6d29bbedc9dd99a6077a8a1111ea14604ab2a41c834533a8d5"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the presale mint stops; the owner can switch to public mint() with setOnlyWhitelisted(false), a direct call; signer fixed in the constructor, so third-party."
  claims: "7b163e21cabee9c8e1ee85717daf06663e915bfe6f026cbec64344d7baaac7f3"
related: []
---

## What happens

Presale minting needs an ECDSA signature from the whitelist signer set in the constructor. If its account takes real code, presale mints fail and buyers can't make it vouch; an EIP-7702 delegation keeps working. The presale is on, with 657 of 960 minted.

## Evidence

- [presaleMint](https://etherscan.io/address/0x3b9fd1c2002d1029a1b688950eb58aac63638c5a#code) requires the recovered signer to equal the stored whitelist signer.

## Reviewer notes

### Mechanism

presale, ecdsa, signer: presaleMint carries the signature modifier, which compares the recovered address with the stored signer. presale-guards, mode, paused, supply, cap, address-limit: the guards of presaleMint. owner-mode, owner, owner-live, public-mint: the owner can switch to mint(), which needs no signature. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ecdsa shows a plain recover and comparison, with no ERC-1271 path.
- Ruled out: signer-code and signer-nonce show the signer account is empty and has sent nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
