---
id: mvptransfer-39a8bd17-fixed-signer
format: 2
title: Allowlist sale stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  name: MVPtransfer
  code: verified
  code_url: https://etherscan.io/address/0x39a8bd1729439e11d7cdb78872c2a058abc28cf1#code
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
action: Keep the allowlist signer's account free of real code, or deploy a new sale contract with another signer
  before it moves.
evidence_level: source
checks:
- id: const
  source: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  file: MVPtransfer.sol
  line: 22
  has: address public constant ALLOWLIST_SIGNER = 0x303B711240cF0C4ec9903DF6410B904E0f8E67e9; // MVP signer
  says: the allowlist signer is a constant in the code, with no setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  file: MVPtransfer.sol
  lines:
  - 104
  - 113
  has: return recoverSigner(ethSignedMessageHash, signature) == ALLOWLIST_SIGNER;
  says: isAllowlisted recovers the signature with ecrecover and compares it with the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-req
  source: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  file: MVPtransfer.sol
  line: 129
  has: require(isAllowlisted(msg.sender, signature), "Address not whitelisted");
  says: a purchase requires the allowlist signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  file: MVPtransfer.sol
  line: 137
  has: IERC721(mvpAddress).safeTransferFrom(vaultAddress, msg.sender, i);
  says: a purchase moves NFTs from the vault to the buyer
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  file: MVPtransfer.sol
  lines:
  - 166
  - 171
  has: function withdraw() public payable onlyOwner {
  says: the ETH paid goes to the owner
  for:
  - whose
- id: nft-name
  call: '0x4819dab28d11de83c20c75c7fa2a6eac9dc948d4'
  fn: name()(string)
  is: Metaverse Players
  says: the NFT sold is Metaverse Players
  for:
  - what
- id: vault
  call: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  fn: vaultAddress()(address)
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: the vault is the owner's address
  for:
  - whose
- id: signer-code
  code: '0x303b711240cf0c4ec9903df6410b904e0f8e67e9'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0x303b711240cf0c4ec9903df6410b904e0f8e67e9'
  is: 0
  says: the signer has sent no transaction
  for:
  - action
- id: current
  call: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  fn: currentId()(uint256)
  is: 2000
  says: 'currentId is still its start value: nothing has sold'
  for:
  - what
- id: withdrawn
  call: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  fn: getTotalWithdrawn()(uint256)
  is: 0
  says: no ETH has been withdrawn
  for:
  - what
- id: approval
  call: '0x4819dab28d11de83c20c75c7fa2a6eac9dc948d4'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  - '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  is: false
  says: the vault has not approved this contract to move its NFTs
  for:
  - what
- id: owner2000
  call: '0x4819dab28d11de83c20c75c7fa2a6eac9dc948d4'
  fn: ownerOf(uint256)(address)
  args:
  - 2000
  is: '0x6c2f9ff270d45fee28163fd37fc1dca7614e613d'
  says: token 2000, the first to sell, is not in the vault
  for:
  - what
- id: paused
  call: '0x39a8bd1729439e11d7cdb78872c2a058abc28cf1'
  fn: salePaused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: owner-nonce
  nonce: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  is: 872
  says: the owner is a live account
  for:
  - notes
- id: "who-sends"
  source: "0x39a8bd1729439e11d7cdb78872c2a058abc28cf1"
  file: "MVPtransfer.sol"
  line: 129
  has: "require(isAllowlisted(msg.sender, signature), \"Address not whitelisted\");"
  says: "allowlistMintNFT acts for its sender: buyers send it with the signature"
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
- who: r-39a8bd17, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MVPtransfer sells allowlist NFTs from the owner''s vault only on a signature from the constant
    ALLOWLIST_SIGNER, with no setter or ERC-1271. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if that key
    moves to real code. Dormant (nothing sold, vault approval absent) but the live owner can restart it. Refuter
    agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistMintNFT requires recovery to constant ALLOWLIST_SIGNER with no setter; nothing sold; owner live"
  claims: "a5f62359d9ce908fad0734228a5a5f474f05a6c28a41895133b1b40418435e83"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant signer tied in the source line, codeless; sale of the operator's vault NFTs, nothing sold, no ETH withdrawn or held for buyers; INFORMATIONAL and third-party hold; all checks ok"
  claims: "90ab7cbc5c9e224926f6a4a57252ccf9128c91f1d2e4a81afc74ad63b76de630"
related: []
---

## What happens

It sells Metaverse Players NFTs from a vault to buyers holding a signature of one signer fixed in the code. If that signer's account takes real code, no signature passes. Buyers cannot make it vouch. Nothing has sold: the vault has not approved this contract and token 2000 is elsewhere.

## Evidence

- [isAllowlisted](https://etherscan.io/address/0x39a8bd1729439e11d7cdb78872c2a058abc28cf1#code) recovers the signature with ecrecover and compares it with the constant ALLOWLIST_SIGNER.
- [allowlistMintNFT](https://etherscan.io/address/0x39a8bd1729439e11d7cdb78872c2a058abc28cf1#code) requires that check before it moves NFTs from the vault to the buyer.

## Reviewer notes

### Mechanism

allowlistMintNFT (lines 124-141) requires isAllowlisted(msg.sender, signature) (line 129), which hashes the buyer's address, recovers the signer with ecrecover (lines 104-113) and compares it with the constant ALLOWLIST_SIGNER (line 22). There is no setter for the signer and no other purchase path; the owner's functions only change price, supply, ids, the vault and the NFT address. The signer is an account with no code and no sent transactions at the block. At the block the sale is not paused, currentId is still 2000 (its start value), nothing has been withdrawn, the vault (also the owner) has not approved this contract on the NFT, and token 2000 is owned by another address, so a purchase reverts today; the owner, a live account, could restart the sale by approving and setting the ids. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: isAllowlisted only compares the ecrecover result (lines 104-108).
- Ruled out: a direct call that gives a buyer the same NFT without a signature: allowlistMintNFT is the only sale function; the owner's setters do not transfer NFTs to buyers.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (line 112).
- Ruled out: a closed path: the owner is a live account (872 sent transactions) that could approve the contract and set the ids, so the sale could restart.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
