---
id: mvptransfer-6a24a0e1-fixed-signer
format: 2
title: Metaverse Players sale stops minting if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  name: MVPtransfer
  code: verified
  code_url: https://etherscan.io/address/0x6a24a0e1b8ad337827b1339efad627dba6926d21#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the allowlist signer key as a plain account, or deploy a new sale contract, before reopening the sale
  with a signer that has real code.
evidence_level: source
checks:
- id: const
  source: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  file: MVPtransfer.sol
  line: 24
  has: address public constant ALLOWLIST_SIGNER = 0x4BBFB4B577dad0eAF72B44E869Aa09c34CF3E6aF;
  says: the allowlist signer is a constant in the code, with no setter
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  file: MVPtransfer.sol
  line: 125
  has: return recoverSigner(ethSignedMessageHash, signature) == ALLOWLIST_SIGNER;
  says: the recovered ECDSA signer must equal the constant
  for:
  - evidence-1
  - what
- id: mint
  source: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  file: MVPtransfer.sol
  line: 149
  has: require(isAllowlisted(msg.sender, signature), "Address not whitelisted");
  says: every mint requires the allowlist signature
  for:
  - what
- id: setend
  source: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  file: MVPtransfer.sol
  lines:
  - 89
  - 91
  has: function setSaleEndTimestamp(uint256 _timestamp) public onlyOwner {
  says: the owner can move the sale's end time
  for:
  - action
  - justification
  - what
- id: end
  call: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  fn: SALE_END_TIMESTAMP()(uint256)
  is: '1650758400'
  says: the sale ended on 2022-04-24
  for:
  - justification
  - what
- id: sold
  call: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  fn: currentId()(uint256)
  is: '2000'
  says: 'currentId is still its starting value: nothing was sold'
  for:
  - what
- id: owner
  call: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  fn: owner()(address)
  is: '0xb2C7c59fB26932A673993a85D0FA66c6298f8F01'
  says: the owner is a live account that also runs the vault
  for:
  - what
  - whose
- id: ownercode
  code: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  is: empty
  says: the owner is an account without code
  for:
  - whose
- id: signercode
  code: '0x4bbfb4b577dad0eaf72b44e869aa09c34cf3e6af'
  is: empty
  says: the signer has no code today
  for:
  - justification
- id: who-sends
  source: '0x6a24a0e1b8ad337827b1339efad627dba6926d21'
  file: 'MVPtransfer.sol'
  line: 157
  has: 'IERC721(mvpAddress).safeTransferFrom(vaultAddress, msg.sender, i);'
  says: 'allowlistMintNFT gives the result to its sender, who brings the signature'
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-6a24a0e1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MVPtransfer (House Of First-style NFT sale, verified): allowlist sales need an ecrecover result
    equal to a constant signer with no setter, no ERC-1271. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice:
    the signer must move its account to code). Dormant: the sale ended on 2022-04-24 with nothing sold, holds no
    ETH; the owner (also the vault, a live account) can reopen it with a new end time and setCurrentId, and the
    vault still approves the sale. Refuter agreed (its note on setCurrentId does not change the card); project left
    empty (only a source comment names the team).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed signer: ALLOWLIST_SIGNER is a constant (MVPtransfer.sol:24) compared at :125, gating every mint (:149); sale end, currentId, owner read as stated"
  claims: "b4083a53ebc8a2f600179dffb9a1f37bc8df6fc94b3bdecb18b0303b41acd61a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "88714029c958a7ea6f2c9166aa226f9bba4650dc67bffbaf96d33f993cf35a29"
related: []
---

## What happens

This sale hands vault NFTs to buyers who show a signature of a signer fixed in the code. If that signer's account takes real code, every allowlist mint fails. The sale ended in April 2022 with nothing sold; the owner can set a new end time. Minters can't make the key vouch.

## Evidence

- [isAllowlisted](https://etherscan.io/address/0x6a24a0e1b8ad337827b1339efad627dba6926d21#code) compares the recovered address with the constant ALLOWLIST_SIGNER.

## Reviewer notes

### Mechanism

allowlistMintNFT (lines 142-161) requires isAllowlisted(msg.sender, signature) (line 149). isAllowlisted (122-126) recovers the signer of the EIP-191 hash of the buyer's address with ecrecover and compares it with ALLOWLIST_SIGNER, a constant (line 24) with no setter. It is the only path that moves NFTs out of the vault. At the block: SALE_END_TIMESTAMP 1650758400 (2022-04-24) is past, currentId is still 2000 (nothing sold), not paused, the vault still approves this contract, and the owner (an account without code) can call setSaleEndTimestamp (89-91) to reopen. The contract holds no ETH. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isAllowlisted has none (lines 122-126).
- Ruled out: a mint path without the signature: allowlistMintNFT is the only function that transfers NFTs (lines 142-161).
- Ruled out: funds locked: the contract holds 0 ETH and withdraw is owner-only (lines 186-194).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
