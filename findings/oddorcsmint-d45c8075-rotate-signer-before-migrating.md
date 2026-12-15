---
id: oddorcsmint-d45c8075-rotate-signer-before-migrating
format: 2
title: Odd Orc whitelist mint refuses passes if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd45c8075102828bd00cae96547defc851bf04f0c'
  name: OddOrcsMint
  code: verified
  code_url: https://etherscan.io/address/0x2a096e1e324f52844a4bdca9008011b15fa1f9ed#code
  proxy_of: '0x2a096e1e324f52844a4bdca9008011b15fa1f9ed'
  copies: 1
  upgradeable: 'yes'
  admin: '0x175f344ab38dbb03106adb2af1e2abc7bf77a2ce'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer with setDesignatedSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2a096e1e324f52844a4bdca9008011b15fa1f9ed'
  file: contracts/utils/OddOrcsWhitelist.sol
  line: 54
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the pass is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2a096e1e324f52844a4bdca9008011b15fa1f9ed'
  file: contracts/OddOrcsMint.sol
  line: 150
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: whitelistSaleMint requires the recovered address to be the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2a096e1e324f52844a4bdca9008011b15fa1f9ed'
  file: contracts/OddOrcsMint.sol
  lines:
  - 209
  - 212
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: reopen
  source: '0x2a096e1e324f52844a4bdca9008011b15fa1f9ed'
  file: contracts/OddOrcsMint.sol
  lines:
  - 239
  - 245
  has: function setWhitelistSaleConditions(list calldata _whitelistSale) external onlyOwner
  says: the owner can set a new window, limit, remaining count and price for the whitelist sale
  for:
  - evidence-2
  - what
- id: raisecap
  source: '0x2a096e1e324f52844a4bdca9008011b15fa1f9ed'
  file: contracts/OddOrcsMint.sol
  lines:
  - 214
  - 217
  has: function setMaxSupply(uint256 _supply) external onlyOwner
  says: the owner can raise the supply cap above the current supply
  for:
  - evidence-2
  - what
- id: window
  source: '0x2a096e1e324f52844a4bdca9008011b15fa1f9ed'
  file: contracts/OddOrcsMint.sol
  lines:
  - 153
  - 156
  has: block.timestamp > whitelistSale.startTime && block.timestamp <= whitelistSale.endTime
  says: the whitelist mint runs only inside its stored window
  for:
  - what
- id: wl-state
  call: '0xd45c8075102828bd00cae96547defc851bf04f0c'
  fn: whitelistSale()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1674050400
  - 1674136800
  - 2
  - 1561
  - 5000000000000000
  says: the whitelist window ended at 1674136800, 2023-01-19
  for:
  - what
- id: supply
  call: '0xd45c8075102828bd00cae96547defc851bf04f0c'
  fn: totalSupply()(uint256)
  is: 2222
  says: 2,222 tokens are minted
  for:
  - what
- id: maxsupply
  call: '0xd45c8075102828bd00cae96547defc851bf04f0c'
  fn: maxSupply()(uint256)
  is: 2222
  says: the supply cap is 2,222, reached
  for:
  - what
- id: signer
  call: '0xd45c8075102828bd00cae96547defc851bf04f0c'
  fn: designatedSigner()(address)
  is: '0xbbb435c83f73ccced4777e1bb1a365ae1035debb'
  says: the stored signer key at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xbbb435c83f73ccced4777e1bb1a365ae1035debb'
  is: empty
  says: the signer account has no code yet
  for:
  - what
- id: owner
  call: '0xd45c8075102828bd00cae96547defc851bf04f0c'
  fn: owner()(address)
  is: '0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac'
  min: 56
  says: the owner has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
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
- who: r-d45c8075, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Odd Orcs whitelist mint: passes recover with ECDSA to one stored designatedSigner, a key without
    code; PQ-17 migration notice, INFORMATIONAL. The sale is dormant (window ended 2023-01-19, 2,222 of 2,222 minted)
    and the live owner can reopen it and replace the signer with setDesignatedSigner. Refuter agreed with no objections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistSaleMint requires ECDSA recover to equal designatedSigner (OddOrcsMint.sol:150, OddOrcsWhitelist.sol:54); owner setters at 209-245 replace the key and reopen window and cap."
  claims: "ab2ac3b4ddee36416960472fed881b0cdf4c03ec94a153f9b18cde3f1152a94b"
related: []
---

## What happens

This NFT sale mints to whitelisted buyers only with a pass that one stored key signs, checked with ECDSA. If that key's account takes real code, every pass fails; an EIP-7702 delegation keeps working. The sale ended in January 2023 and its supply cap is reached, but the owner can reopen it.

## Evidence

- [whitelistSaleMint](https://etherscan.io/address/0x2a096e1e324f52844a4bdca9008011b15fa1f9ed#code) requires the ECDSA signer of the pass to equal the stored designatedSigner.
- The [owner](https://etherscan.io/address/0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac) can replace that key with setDesignatedSigner and reset the sale's window and cap.

## Reviewer notes

### Mechanism

The proxy runs OddOrcsMint. whitelistSaleMint (OddOrcsMint.sol lines 146-168) calls getSigner, which hashes the pass (userAddress, listType) as EIP-712 typed data and recovers it with ECDSAUpgradeable.recover (OddOrcsWhitelist.sol line 54); line 150 requires the result to equal designatedSigner. The pass must name the caller and listType 1, the sale window must be open, and checkSupply must leave room under maxSupply. setDesignatedSigner (lines 209-212, onlyOwner) replaces the key; setWhitelistSaleConditions (239-245) and setMaxSupply (214-217) reopen the window and the cap. At the block the window ended at 1674136800 (2023-01-19), totalSupply equals maxSupply (2,222), the contract is not paused, and the owner is an account with 56 transactions and no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getSigner only recovers with ECDSA (OddOrcsWhitelist.sol lines 27-55), and line 150 compares the address.
- Ruled out: path closed for good: the window and cap are past, but the owner (nonce 56, no code) can reset them with setWhitelistSaleConditions and setMaxSupply, so the path is dormant, not closed.
- Ruled out: a direct path: publicMint and the owner's airdrop mint without a signature, but they are separate sales under their own conditions; the whitelist sale itself needs the pass.
- Ruled out: the key already has code: the designated signer has no code and has sent no transaction at the block, so it is presumed live as an off-chain signing key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
