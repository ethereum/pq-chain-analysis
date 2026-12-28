---
id: cipherminter-ff158f4b-rotate-signer-before-migrating
format: 2
title: Discount mint stops if the allowlist signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  name: CipherMinter
  code: verified
  code_url: https://etherscan.io/address/0xff158f4b0b1d71b6d666747df79c47325fcf29b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53064b75d3ca0f5375860eaa5a306e9da1a749a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist signer with setSigner before moving its account to real code or making this minter
  live again.
evidence_level: source
checks:
- id: ecdsa
  source: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  file: src/CipherMinter.sol
  lines:
  - 154
  - 160
  has: ECDSA.recover(digest, sig) == signer
  says: the discount mint recovers the signature over the caller's address and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: public-mint
  source: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  file: src/CipherMinter.sol
  lines:
  - 114
  - 123
  has: require(msg.value == nft.price(), "Wrong price");
  says: the full-price mint checks only the price, with no signature
  for:
  - what
- id: forward
  source: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  file: src/CipherMinter.sol
  line: 212
  has: 'artist.call{value: msg.value}'
  says: each payment goes to the artist in the mint call itself
  for:
  - notes
- id: rotate
  source: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  file: src/CipherMinter.sol
  lines:
  - 172
  - 176
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: team-signs
  source: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  file: src/CipherMinter.sol
  lines:
  - 26
  - 28
  has: the project owner pre-signing
  says: the project's own key signs allowlist entries
  for:
  - action
- id: owner-live
  call: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  fn: owner()(address)
  is: '0x53064b75d3ca0f5375860eaa5a306e9da1a749a1'
  says: the owner is set
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x53064b75d3ca0f5375860eaa5a306e9da1a749a1'
  is: 154
  says: the owner is an account that sends transactions
  for:
  - action
  - justification
- id: signer-set
  call: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  fn: signer()(address)
  is: '0x8e600376cff73b4622cf925712429fbdde49aa53'
  says: a signer is set
  for:
  - action
- id: signer-code
  code: '0x8e600376cff73b4622cf925712429fbdde49aa53'
  is: empty
  says: the signer has no code yet
  for:
  - justification
- id: minter-now
  call: '0x0fbc8f60cdfc6412f7068c3d71041e2c1f78ed7d'
  fn: minter()(address)
  is: '0x8d4b84a013e9ee6a1abcbcd1cf71888234fcfff0'
  says: the NFT's minter is another contract at the block
  for:
  - evidence-2
  - what
- id: minter-then
  call: '0x0fbc8f60cdfc6412f7068c3d71041e2c1f78ed7d'
  fn: minter()(address)
  is: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  at: 24905570
  says: this contract was the NFT's minter earlier
  for:
  - what
- id: only-minter
  call: '0x0fbc8f60cdfc6412f7068c3d71041e2c1f78ed7d'
  data: '0xb052da3c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  reverts_with: Only minter
  says: the NFT refuses mintFrom from this contract at the block
  for:
  - evidence-2
  - what
- id: setminter-owner
  call: '0x0fbc8f60cdfc6412f7068c3d71041e2c1f78ed7d'
  data: '0xfca3b5aa000000000000000000000000ff158f4b0b1d71b6d666747df79c47325fcf29b4'
  from: '0x53064b75d3ca0f5375860eaa5a306e9da1a749a1'
  is: 0x
  says: the NFT's owner can set this contract back as minter
  for:
  - what
- id: setminter-other
  call: '0x0fbc8f60cdfc6412f7068c3d71041e2c1f78ed7d'
  data: '0xfca3b5aa000000000000000000000000ff158f4b0b1d71b6d666747df79c47325fcf29b4'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: UNAUTHORIZED
  says: another account cannot
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff158f4b0b1d71b6d666747df79c47325fcf29b4'
  is: '0'
  says: the minter holds no ETH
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
- who: r-ff158f4b, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CipherMinter: only its discount mint needs one stored signer''s ECDSA signature; the live owner can
    replace the key. Another minter replaced it, but the owner can set it back. Each mint pays and delivers in one
    call. PQ-17, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowlist needs the stored signer's signature, mint needs none; the owner replaces the key; the NFT names another minter today, as said: PQ-17."
  claims: "8ad41834146f916bf99fba8d43ebe9603bd57d52556b5d18b9901eaf01ff27ed"
related: []
---

## What happens

This NFT minter's discount mint needs an ECDSA signature from a stored key; the full-price mint needs none. It is dormant: the NFT now takes mints from another minter; its owner can switch back. A signer with real code breaks discount mints; an EIP-7702 delegation still works.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0xff158f4b0b1d71b6d666747df79c47325fcf29b4#code) requires the recovered signer to equal the stored one; the owner replaces it with setSigner.
- [The NFT](https://etherscan.io/address/0x0fbc8f60cdfc6412f7068c3d71041e2c1f78ed7d#readContract) names another minter at this block and refuses mints from this contract.

## Reviewer notes

### Mechanism

mintAllowlist (lines 140-164) takes 0.08 ETH, rebuilds the EIP-712 digest of Allowlist(wallet = msg.sender), recovers it with Solady ECDSA.recover and requires it to equal the stored signer (lines 154-160), marks the caller's spot used, then _processMint forwards msg.value to the artist and calls nft.mintFrom (lines 204-216). mint (lines 114-123) takes nft.price() with no signature. setSigner (lines 172-176) is onlyOwner; the owner 0x53064b75 is an EOA with nonce 154. The signer 0x8e600376 has no code and nonce 0; the source comment says the project owner signs allowlist entries off chain. The NFT 0x0fbc8f60 named this contract its minter at blocks 24,714,710 and 24,905,570, and names 0x8d4b84a0 (a minter without signer() or ALLOWLIST_PRICE) from block 25,000,000 on; at 26,438,999 mintFrom from this contract reverts 'Only minter', so both mint paths revert here. The NFT's owner (the same EOA) can call setMinter back to this address (eth_call from it succeeds; from another address it reverts UNAUTHORIZED). 58 of 150 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: money waiting on a later signature: both mints take payment and forward it to the artist in the same call (line 212); the contract holds 0 ETH at the block, so no buyer's payment waits on a signature (not PQ-15).
- Ruled out: an ERC-1271 path for a signer with code: mintAllowlist calls ECDSA.recover only (lines 154-160).
- Ruled out: a failure with nobody migrating: the recovery uses Solady ECDSA with no fixed gas amount; no replay was listed for this address.
- Ruled out: closed for good: the NFT's owner, a live EOA, can set this contract back as minter, so the path is dormant, not closed.
- Ruled out: the 13 mint and 6 mintAllowlist calls reported between blocks 24,714,710 and 24,905,570 are a lead from call data; this review checked only that this contract was the NFT's minter at both blocks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
