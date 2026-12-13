---
id: microgas721-1fb7b6eb-rotate-signer-before-migrating
format: 2
title: Tennis Champs allowlist signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist mints stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  name: Microgas721
  code: verified
  code_url: https://etherscan.io/address/0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442#code
  copies: 2
  family: f0124b56cbfa04b9749480c33df16426
  upgradeable: 'no'
  admin: '0xbaad3fde86faa3b42d6a047060308e49a24ec9e7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist signer with setAllowListSigningAddress before its account moves to real code, if the
  allowlist sale reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  file: Microgas721.sol
  lines:
  - 1969
  - 1976
  has: '_allowListSigningAddress == '
  says: an allowlist purchase requires the recovered address to equal the stored signer, with no other way to sign
  for:
  - evidence-1
  - justification
  - what
- id: wl-branch
  source: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  file: Microgas721.sol
  lines:
  - 2208
  - 2209
  has: valueRemaining -= mintTokenPresale(data_[i], valueRemaining);
  says: non-public purchases go through mintTokenPresale, which carries the signature check, only during the allowlist
    window
  for:
  - what
- id: setter
  source: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  file: Microgas721.sol
  lines:
  - 2010
  - 2011
  has: _allowListSigningAddress = signer;
  says: the owner can replace the allowlist signer
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  slot: '0x10'
  is: '0x0000000000000000000000008e69cac0dbfe68befca549f817f8ee86c053deeb'
  says: the stored allowlist signer is 0x8e69…deeb
  for:
  - what
- id: signer-eoa
  code: '0x8e69cac0dbfe68befca549f817f8ee86c053deeb'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner-eoa
  call: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  fn: owner()(address)
  is: '0xbaad3fde86faa3b42d6a047060308e49a24ec9e7'
  says: the owner is set, not zero
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xbaad3fde86faa3b42d6a047060308e49a24ec9e7'
  min: 970
  says: the owner account has sent transactions
  for:
  - notes
- id: wl-start
  call: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  fn: _whiteListStartTimestamp()(uint256)
  is: '1648501200'
  says: the allowlist window opened on 2022-03-28
  for:
  - what
- id: pub-end
  call: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  fn: _publicStartTimestamp()(uint256)
  is: '1648587600'
  says: the allowlist window closed on 2022-03-29
  for:
  - what
- id: supply
  call: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  fn: totalSupply()(uint256)
  is: '0'
  says: nothing has been minted
  for:
  - what
- id: before-sale
  source: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  file: Microgas721.sol
  line: 1983
  has: require(totalSupply() == 0 ||
  says: with nothing minted, the owner may still change the sale dates
  for:
  - what
- id: dates-setter
  source: '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  file: Microgas721.sol
  line: 2014
  has: function setDropTimestamps(uint256 whiteListStart_, uint256 publicStart_) external onlyOwner beforeSale
  says: the owner can set new allowlist and public dates
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1fb7b6eb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MicroGas721, Tennis Champs Genesis Series (verified): allowlist mints need an ECDSA approval
    from the stored signer 0x8e69…deeb (no code), no ERC-1271; the owner can replace it with setAllowListSigningAddress.
    The window ended in March 2022 and nothing was minted, so the live owner can reopen it with setDropTimestamps:
    dormant, not closed. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validSignature (Microgas721.sol:1969-1976) requires ecrecover to equal the EOA signer at slot 16; owner-only setAllowListSigningAddress (2010) and setDropTimestamps under beforeSale (supply 0) hold"
  claims: "8d3d424a20d0b6e275bc3df066074741298ea96ef24d36c40c8a1563ddaecdb6"
related: []
---

## What happens

This NFT sale lets allowlisted buyers mint only with an ECDSA approval from a stored signer key. If that key moves to real code, those approvals stop working; an EIP-7702 delegation keeps working. The allowlist window ended in March 2022 and nothing was ever minted; the owner can reopen it.

## Evidence

- [The allowlist check](https://etherscan.io/address/0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442#code) requires the address recovered with ecrecover to equal the stored signer.
- [setAllowListSigningAddress](https://etherscan.io/address/0x1fb7b6ebfa0e6cc162d3f7dbdabce6368b312442#code) lets the owner replace the signer at any time.

## Reviewer notes

### Mechanism

mintTokenComplex (line 2208) allows a non-public purchase only between _whiteListStartTimestamp and _publicStartTimestamp, then calls mintTokenPresale, whose validSignature modifier (lines 1951-1976) hashes the whitelist bits (or tier and free-mint ids) with msg.sender and requires ecrecover of it to equal _allowListSigningAddress (storage slot 16, an EOA at the block). setAllowListSigningAddress (lines 2010-2012) is onlyOwner; the owner is an EOA with 970 transactions. At the block the window (1648501200 to 1648587600) is past and totalSupply() is 0, so the beforeSale modifier (line 1983) still lets the owner call setDropTimestamps (line 2014) and reopen the allowlist window: the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validSignature has none (lines 1969-1976).
- Ruled out: path closed for good: totalSupply() is 0, so beforeSale passes and the live owner can reset the dates with setDropTimestamps.
- Ruled out: the meta-transaction relay (executeMetaTransaction, line 1727) recovers the user's own signature; that is a separate signed-shortcut issue for this contract, not this notice.
- Ruled out: the dossier names no copy address; the row says one more address runs this code, which this card does not cover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
