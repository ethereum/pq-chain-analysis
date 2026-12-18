---
id: apollumiagenesispassmintcontroller-9f47d863-rotate-signer-before-migrating
format: 2
title: Whitelist signer key stops working once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  name: ApollumiaGenesisPassMintController
  code: verified
  code_url: https://etherscan.io/address/0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af#code
  proxy_of: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  copies: 1
  upgradeable: 'yes'
  admin: '0x70839c8b07958f573af9507e2491a8e4169eb738'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer key with setDesignatedSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  file: contracts/utils/WhiteListSigner.sol
  line: 56
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the whitelist signer is recovered with ECDSA.recover from the signed whitelist fields
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  source: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  file: contracts/ApollumiaGenesisPassMintController.sol
  line: 117
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: WLMint requires the recovered address to equal the stored designated signer
  for:
  - evidence-1
  - evidence-2
  - what
- id: rotate
  source: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  file: contracts/ApollumiaGenesisPassMintController.sol
  lines:
  - 190
  - 193
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: the owner can replace the designated signer with setDesignatedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-wl
  source: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  file: contracts/ApollumiaGenesisPassMintController.sol
  lines:
  - 222
  - 237
  has: function setWLConditions(
  says: the owner can set a new whitelist sale window with setWLConditions
  for:
  - evidence-2
  - what
- id: raise-cap
  source: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  file: contracts/ApollumiaGenesisPassMintController.sol
  lines:
  - 199
  - 202
  has: function setMaxSupply(uint16 _supply) external onlyOwner
  says: the owner can raise the cap with setMaxSupply when supply is below it
  for:
  - evidence-2
  - what
- id: owner
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: owner()(address)
  is: '0x4968ec5d4b0e86e47af07d4bf4b2f93f7db8b4c1'
  says: the owner that can call the onlyOwner setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x4968ec5d4b0e86e47af07d4bf4b2f93f7db8b4c1'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x4968ec5d4b0e86e47af07d4bf4b2f93f7db8b4c1'
  is: 28
  says: the owner account has sent 28 transactions by the block
  for:
  - notes
- id: signer
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: designatedSigner()(address)
  is: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  says: the stored designated signer whose signatures WLMint accepts
  for:
  - action
  - evidence-3
  - what
- id: signer-eoa
  code: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  is: empty
  says: the designated signer account has no code at the block
  for:
  - evidence-3
  - what
- id: wl-window
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: WL()(uint16,uint16,uint32,uint32,uint256)
  is:
  - 1
  - 2425
  - 1685023200
  - 1685028600
  - 0
  says: the whitelist sale window is 25 May 2023, 14:00 to 15:30 UTC, before the block
  for:
  - evidence-3
  - what
- id: pb-window
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: PB()(uint16,uint16,uint32,uint32,uint256)
  is:
  - 3
  - 35
  - 1685028600
  - 1685460600
  - 0
  says: the public sale window ended on 30 May 2023, before the block
  for:
  - notes
- id: sold-out
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: WLMint(address,(uint8,uint32,address,bytes),uint16)
  args:
  - '0x0000000000000000000000000000000000000001'
  - - 1
    - 0
    - '0x0000000000000000000000000000000000000001'
    - 0x
  - 1
  reverts_with: Sold out
  says: WLMint reverts at the block because the pass supply is sold out
  for:
  - evidence-3
  - what
- id: pb-soldout
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: PBMint(address,uint16)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  reverts_with: Sold out
  says: PBMint reverts at the block because the pass supply is sold out
  for:
  - notes
- id: empty-recovery
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: getSigner((uint8,uint32,address,bytes))(address)
  args:
  - - 1
    - 0
    - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers no address reverts inside ECDSA.recover
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: maxSupply()(uint16)
  is: 3333
  says: the pass cap is 3333
  for:
  - evidence-3
- id: minted
  call: '0xa1f7d2ceb565a3c92e6dd2fc99fbd294618ad6e1'
  fn: totalSupply()(uint256)
  is: 3333
  says: the pass total supply is 3333, equal to the cap
  for:
  - evidence-2
  - evidence-3
- id: paused
  call: '0x9f47d86399041ee4d2d3066b167723ebd1b2b0af'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: proxyadmin-owner
  call: '0x70839c8b07958f573af9507e2491a8e4169eb738'
  fn: owner()(address)
  is: '0x4968ec5d4b0e86e47af07d4bf4b2f93f7db8b4c1'
  says: the ProxyAdmin that can upgrade the proxy is owned by the same owner
  for:
  - notes
- id: no-1271
  bytecode: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 selector is absent from the implementation bytecode
  for:
  - notes
- id: start-public-sale
  source: '0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af'
  file: contracts/ApollumiaGenesisPassMintController.sol
  lines:
  - 278
  - 282
  has: function startPublicSale(uint32 _startTime, uint32 _endTime) external onlyOwner
  says: the owner can reset the sale times with startPublicSale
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
- who: r-9f47d863, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the ApollumiaGenesisPassMintController proxy 0x9f47d86399041ee4d2d3066b167723ebd1b2b0af''s
    WLMint requires ECDSA.recover == designatedSigner (ApollumiaGenesisPassMintController.sol 117); the owner 0x4968…b4c1
    (live EOA) can call setDesignatedSigner, and the signer 0xA4CC…dDC6 has no code at the block. The sale window
    ended and the supply is minted, so the signed path is not active at the block; empty recovery reverts. Refuter
    agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: WLMint requires getSigner==designatedSigner (ApollumiaGenesisPassMintController.sol:117) via ECDSAUpgradeable.recover; setDesignatedSigner onlyOwner; WL window ended, supply sold out."
  claims: "ea9726599c2084d16fb9520f74cf20bb604c01af6894712b07e214f8e9b9a2c5"
related: []
---

## What happens

Whitelist mints need the designated signer's ECDSA signature. That signer is no longer recovered once its account takes real code. The signed path is not active at the block: its window ended; the owner can replace the key with setDesignatedSigner or reopen it with setWLConditions and setMaxSupply.

## Evidence

- [verified source](https://etherscan.io/address/0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af#code) recovers the whitelist signer with ECDSA and requires it to equal the designated signer; an EIP-7702 delegation still recovers.
- The [owner](https://etherscan.io/address/0x4968EC5D4B0e86E47AF07D4bf4B2F93f7Db8b4c1) can replace the designated signer with setDesignatedSigner, or reopen the ended, sold-out sale with setWLConditions and setMaxSupply; whitelist buyers rely on these mints.
- At the block the stored signer is [0xA4CC…DC6](https://etherscan.io/address/0xA4CC419dB3F709B2E2f3f9Eb06B6cEC14DeDdDC6), an account with no code; a zero recovery reverts and WLMint reverts Sold out, with the sale window ended on 25 May 2023.

## Reviewer notes

### Mechanism

The EIP-1967 transparent proxy runs ApollumiaGenesisPassMintController 0x71ba612ca1246b0b7b6782ef8d0e9bb0339b89af. WLMint (ApollumiaGenesisPassMintController.sol, lines 110-133) calls getSigner(_whitelist), which hashes the whitelist struct with EIP-712 and returns ECDSAUpgradeable.recover(digest, signature) (WhiteListSigner.sol, lines 54-57); line 117 requires it to equal the stored designatedSigner. ECDSAUpgradeable.recover reverts with 'ECDSA: invalid signature' when ecrecover returns address(0) (ECDSAUpgradeable.sol, lines 150-155), so a signer whose account has real code under EIP-8151 fails; a 7702 delegation still recovers. setDesignatedSigner (lines 190-193) is onlyOwner. At block 26,438,999: owner() 0x4968ec5d4b0e86e47af07d4bf4b2f93f7db8b4c1 (no code, nonce 28, also owner of ProxyAdmin 0x70839c8b07958f573af9507e2491a8e4169eb738), designatedSigner() 0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6 (no code), paused() false. WL() start 1685023200, end 1685028600 (25 May 2023), buyLimit 1, maxAvailable 2425, price 0; maxSupply = GenesisPass totalSupply = 3333, so checkSupply reverts 'Sold out' and WLMint reverts. setWLConditions (lines 222-237) and setMaxSupply (lines 199-202) are onlyOwner and can reopen the sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _verify calls ECDSAUpgradeable.recover directly (WhiteListSigner.sol, lines 54-57); the bytecode has no ERC-1271 selector.
- Ruled out: Unused implementation: this row's address is the proxy itself, its state read through the proxy; the implementation is another address.
- Ruled out: Path closed for good: no. The owner 0x4968ec5d4b0e86e47af07d4bf4b2f93f7db8b4c1 (externally owned, nonce 28) can call setWLConditions, startPublicSale and setMaxSupply to reopen the ended, sold-out sale; designatedSigner is 0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6 with no code at the block.
- Ruled out: Direct path: PBMint mints without a signature in the public sale, a different sale whose May 2023 window has ended and which reverts 'Sold out' at the block.
- Ruled out: Not a gas finding: ECDSAUpgradeable.recover calls the ecrecover precompile with all gas; no fixed gas amount.
- Ruled out: Rechecked later: the signature is checked in the same call that uses it (WLMint).
- Ruled out: Nothing fails with nobody migrating: the signer account has no code at the block, so its signatures recover today.
- Ruled out: The row's earlier note said the proxy holds $0; the tool reads 0 ETH and 0 priced tokens at this address at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
