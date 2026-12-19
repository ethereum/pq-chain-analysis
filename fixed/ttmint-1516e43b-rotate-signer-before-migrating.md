---
id: ttmint-1516e43b-rotate-signer-before-migrating
format: 2
title: Tomodachi mint's whitelist signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop counting once the signer takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  name: TTMint
  code: verified
  code_url: https://etherscan.io/address/0xbb73f72c39eeced00137c3c3d0da0dde57a8496d#code
  proxy_of: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  copies: 7
  family: af590e6bbcb831e544cd63c5ef375731
  upgradeable: 'yes'
  admin: '0x171dae315e5493bd0f3ee20c3d1b14007aa00540'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner set a new signer with setDesignatedSigner before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  file: contracts/TomodachiSigner.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, tomo.signature);
  says: the signature is recovered with ECDSA and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the OpenZeppelin 4.5.0 library recovers with the ecrecover precompile and has no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  file: contracts/TomodachiMint.sol
  line: 116
  has: require(getSigner(_whitelist) == designatedSigner, "Invalid Signature");
  says: whiteListMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - what
- id: cmp2
  source: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  file: contracts/TomodachiMint.sol
  line: 155
  has: require(getSigner(_whitelist) == designatedSigner, "Invalid Signature");
  says: reserveListMint requires the same
  for:
  - what
- id: rotate
  source: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  file: contracts/TomodachiMint.sol
  lines:
  - 228
  - 231
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: setend
  source: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  file: contracts/TomodachiMint.sol
  lines:
  - 287
  - 290
  has: function setWhiteListEndTime(uint256 _time) external onlyOwner {
  says: the owner can set a later whitelist end time
  for:
  - what
- id: setcap
  source: '0xbb73f72c39eeced00137c3c3d0da0dde57a8496d'
  file: contracts/TomodachiMint.sol
  lines:
  - 273
  - 275
  has: function setWhiteListCap(uint256 amount) external onlyOwner {
  says: the owner can raise the whitelist cap
  for:
  - what
- id: signer
  call: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  fn: designatedSigner()(address)
  is: '0x4BA8BDC825B03A83dF46cff59f18b41dEE84968E'
  says: the stored signer
  for:
  - what
- id: signereoa
  code: '0x4ba8bdc825b03a83df46cff59f18b41dee84968e'
  is: empty
  says: the signer is an account with no code
  for:
  - what
- id: owner
  call: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  fn: owner()(address)
  is: '0xb2214885ED093702ea8b39AE4B7c275334372c87'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownereoa
  code: '0xb2214885ed093702ea8b39ae4b7c275334372c87'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: wlend
  call: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  fn: whiteListEndTime()(uint256)
  is: '1650583046'
  says: the whitelist window ended at this time (21 April 2022)
  for:
  - what
- id: wlend-old
  call: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  fn: whiteListEndTime()(uint256)
  is: '1650583046'
  at: 20000000
  says: the same end time at block 20,000,000
  for:
  - what
- id: resend
  call: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  fn: reserveListEndTime()(uint256)
  is: '1650646446'
  says: the reserve window ended at this time (22 April 2022)
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the timestamp of the block the card is pinned to (18 November 2026)
  for:
  - what
- id: wlmin
  call: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  fn: whiteListMinted()(uint256)
  is: '4'
  says: whitelist mints so far
  for:
  - what
- id: wlcap
  call: '0x1516e43ba5b78defdcb4cede73daddcc5bcd677c'
  fn: whiteListCap()(uint256)
  is: '4'
  says: the whitelist cap equals the mints so far
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1516e43b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tomodachi mint''s whitelist signer must rotate before moving to real code. Whitelist and reserve
    mints need an ECDSA signature from a stored signer, an ordinary account. A signer that moves to real code stops
    counting; an EIP-7702 delegation still works. Both windows ended in April 2022 and the whitelist is full; the
    owner can reopen them. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None.
    Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint/reserveListMint recover with ECDSA only and compare to designatedSigner (TomodachiMint.sol:116,155); owner setDesignatedSigner rotates; checks ok."
  claims: "3b8a5f5c541b2222e38b0922a1bc3f5f730f119da62e1e18ba5099b17b0daf32"
related: []
---

## What happens

Whitelist and reserve mints need an ECDSA signature from a stored signer, an ordinary account. A signer that moves to real code stops counting; an EIP-7702 delegation still works. Both windows ended in April 2022 and the whitelist is full; the owner can reopen them.

## Evidence

- [whiteListMint](https://etherscan.io/address/0xbb73f72c39eeced00137c3c3d0da0dde57a8496d#code) requires the recovered signer to equal designatedSigner.
- [setDesignatedSigner](https://etherscan.io/address/0xbb73f72c39eeced00137c3c3d0da0dde57a8496d#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

whiteListMint (TomodachiMint.sol line 116) and reserveListMint (line 155) call getSigner, which returns ECDSAUpgradeable.recover (OpenZeppelin 4.5.0) of an EIP-712 digest over the user address and list flag (TomodachiSigner.sol line 43), and require it to equal the stored designatedSigner. There is no ERC-1271 path. setDesignatedSigner (lines 228-231) replaces the key and is onlyOwner. The signer and the owner are plain accounts at the block. Both mint windows ended in April 2022 (stored end times unchanged since block 14,640,000) and whiteListMinted equals whiteListCap, so the signed path is dormant now; the owner can reopen it with setWhiteListEndTime, setReserveListEndTime and setWhiteListCap. publicMint needs no signature. The 0.006 ETH held leaves through withdraw to the treasure address (owner only), not through the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: getSigner only calls ECDSAUpgradeable.recover (TomodachiSigner.sol line 43).
- Ruled out: an owner-direct path to the signed act: no function lets the owner whitelist-mint for others; ownerMint mints to the owner only.
- Ruled out: implementation-only: this address is the proxy in use, with its own state (supply, owner and signer set).
- Ruled out: six other addresses run the same code; their own state is theirs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
