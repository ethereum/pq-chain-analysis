---
id: lgbordinalsmintcontroller-e40d4619-rotate-signer-before-migrating
format: 2
title: LGB Ordinals mint signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  name: LGBOrdinalsMintController
  code: verified
  code_url: https://etherscan.io/address/0x29dd35a1e4d53c74c69ddc4cf6174bded047d969#code
  proxy_of: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  copies: 1
  upgradeable: 'yes'
  admin: '0xafbf6b2225d6b9665303e6d2222bf814384ecc47'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setDesignatedSigner before the current signer's account takes real code, if the sale
  reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  file: contracts/utils/WhiteListSigner.sol
  line: 56
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the voucher's signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  file: contracts/LGBOrdinalsMintController.sol
  line: 79
  has: require(getSigner(whitelist_) == designatedSigner, "Invalid Signature");
  says: the recovered signer must equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  file: contracts/LGBOrdinalsMintController.sol
  line: 171
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: designatedSigner()(address)
  is: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: owner()(address)
  is: '0x31031ab8819b28c64ca059549d903fd23b67b5b1'
  says: the controller's owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x31031ab8819b28c64ca059549d903fd23b67b5b1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x31031ab8819b28c64ca059549d903fd23b67b5b1'
  min: 196
  says: the owner has sent transactions, a live key
  for:
  - action
  - justification
- id: wl1
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: WL1()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1680692400
  - 1680717600
  - 2
  - 10
  - 18000000000000000
  says: window 1 ended 2023-04-05
  for:
  - what
- id: wl2
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: WL2()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1680696000
  - 1680717600
  - 2
  - 5
  - 18000000000000000
  says: window 2 ended 2023-04-05
  for:
  - what
- id: wl3
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: WL3()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1680696000
  - 1680717600
  - 2
  - 10
  - 18000000000000000
  says: window 3 ended 2023-04-05
  for:
  - what
- id: wl4
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: WL4()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1680717600
  - 1680890400
  - 2
  - 2
  - 25000000000000000
  says: window 4 ended 2023-04-07
  for:
  - what
- id: set-wl
  source: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  file: contracts/LGBOrdinalsMintController.sol
  line: 187
  has: function set_WL1(
  says: set_WL1 (and set_WL2 to set_WL4 after it) set a window's times
  for:
  - what
- id: set-wl-owner
  source: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  file: contracts/LGBOrdinalsMintController.sol
  line: 193
  has: ) external onlyOwner {
  says: set_WL1 is owner-only
  for:
  - what
- id: supply-guard
  source: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  file: contracts/LGBOrdinalsMintController.sol
  line: 36
  has: require(_amount + ordinalsPass.getTotalSupply() <= (maxSupply - ownerReserved) + ownerMinted, "Sold out");
  says: a voucher mint must stay within maxSupply less the unminted owner reserve
  for:
  - what
- id: max-supply
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: maxSupply()(uint256)
  is: 1212
  says: the cap is 1,212
  for:
  - what
- id: owner-reserved
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: ownerReserved()(uint256)
  is: 132
  says: the owner reserve is 132
  for:
  - what
- id: owner-minted
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: ownerMinted()(uint256)
  is: 132
  says: the owner reserve is fully minted
  for:
  - what
- id: pass
  call: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  fn: ordinalsPass()(address)
  is: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  says: the pass this controller mints
  for:
  - evidence-2
  - what
- id: pass-supply
  call: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  fn: getTotalSupply()(uint256)
  is: 1212
  says: the pass supply equals the cap, so no voucher mint fits
  for:
  - what
- id: set-max
  source: '0x29dd35a1e4d53c74c69ddc4cf6174bded047d969'
  file: contracts/LGBOrdinalsMintController.sol
  line: 175
  has: function setMaxSupply(uint256 _maxSupply) external onlyOwner {
  says: the owner can raise the cap
  for:
  - what
- id: not-controller
  call: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  fn: isController(address)(bool)
  args:
  - '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  is: false
  says: the pass does not let this controller mint at the block
  for:
  - evidence-2
  - what
- id: pass-mint-now
  call: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  reverts_with: Only controller can call this function.
  says: a mint from this controller is refused by the pass at the block
  for:
  - evidence-2
  - what
- id: toggle
  call: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  data: '0x757a4001000000000000000000000000e40d46198bcfb574c53452ca3b558ad9dbc85706'
  from: '0x31031ab8819b28c64ca059549d903fd23b67b5b1'
  is: 0x
  says: the owner's toggleController for this controller succeeds
  for:
  - evidence-2
  - what
- id: toggle-other
  call: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  data: '0x757a4001000000000000000000000000e40d46198bcfb574c53452ca3b558ad9dbc85706'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: 'Ownable: caller is not the owner'
  says: toggleController is owner-only
  for:
  - evidence-2
  - what
- id: pass-mint-enabled
  call: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe40d46198bcfb574c53452ca3b558ad9dbc85706'
  override:
    '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34':
      stateDiff:
        '0xd0f6e62a37c123dcfa3b0b2dcfc0adccd71f5e791ba39e9f6fefb71f89ca5b1a': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with this controller enabled (isController slot set), the pass mints a 1,213th token, so the pass sets no
    cap of its own there
  for:
  - what
- id: pass-owner
  call: '0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34'
  fn: owner()(address)
  is: '0x31031ab8819b28c64ca059549d903fd23b67b5b1'
  says: the pass's owner is the controller's owner
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e40d4619, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LGB Ordinals mint controller (proxy): voucher mints recover an ECDSA signer and compare it with one
    stored designated signer, a key without code; PQ-17 migration notice, INFORMATIONAL, fixed by the live owner''s
    setDesignatedSigner. The sale is dormant (windows ended April 2023, pass supply at its 1,212 cap, controller
    disabled on the pass) and the owner can reopen it. Refuter agreed with no objections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint1-4 require the ECDSA-recovered signer to equal designatedSigner (lines 79, 99, 119, 140), which the owner replaces via setDesignatedSigner (line 171); dormant guards read and stated."
  claims: "133697e1c595191f7c62bfcc29875530692dff9aaac4b09935933a72e509b2c4"
related: []
---

## What happens

This controller mints LGB Ordinals passes to buyers holding a voucher from one stored signer key, checked with ECDSA; the owner can replace that key. The sale is dormant: its windows closed in April 2023, it reached its 1,212 cap and the pass refuses its mints, but the owner can reopen all three.

## Evidence

- [whitelistMint1 to 4](https://etherscan.io/address/0x29dd35a1e4d53c74c69ddc4cf6174bded047d969#code) require the recovered signer to equal the stored designatedSigner, which the owner sets with setDesignatedSigner.
- [The pass](https://etherscan.io/address/0x3f4bc1cf8c7c4c0af4d036231a4af019d909cd34#readProxyContract) answers false to isController for this controller; its owner can enable it again with toggleController.

## Reviewer notes

### Mechanism

The address is a transparent proxy for LGBOrdinalsMintController. whitelistMint1 to whitelistMint4 (lines 75-154) each call getSigner, which hashes the voucher (nonce, listType, userAddress) with EIP-712 and recovers it with ECDSAUpgradeable.recover (WhiteListSigner.sol line 56), then require the result to equal the stored designatedSigner (line 79 and its copies). The voucher's nonce is a timestamp valid for 3 minutes (line 85), so a voucher is used in the call that receives it. setDesignatedSigner (line 171) is onlyOwner. At the block the signer 0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6 has no code and has sent no transaction; the owner 0x31031ab8819b28c64ca059549d903fd23b67b5b1 has no code and nonce 196. Guards at the block: every window ended by 2023-04-07 (set_WL1 to set_WL4, onlyOwner, reopen them); checkSupply (line 36) allows nothing more since the pass supply is 1,212 = maxSupply (setMaxSupply, onlyOwner, lifts it); the pass's isController is false for this address, so pass.mint reverts with 'Only controller can call this function.', and the pass owner (the same account) can call toggleController for it. With isController stubbed true, the pass mints one more token from this controller, so the pass itself sets no cap there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: getSigner only calls ECDSAUpgradeable.recover (WhiteListSigner.sol line 56).
- Ruled out: a signature another party holds and acted on: the voucher's nonce is a timestamp valid for 3 minutes (line 85), and it is checked in the same call that mints, so this is a notice, not a rechecked signature.
- Ruled out: a direct path for buyers: only airdropTokens (onlyOwner) mints without a voucher, for the owner's reserve.
- Ruled out: path closed for good: the windows, the supply cap and the pass's controller flag each have an owner setter, and the owner is a live account with no code (nonce 196).
- Ruled out: copies: the dossier lists none and no study leads were given for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
