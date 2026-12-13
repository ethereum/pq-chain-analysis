---
id: julia-6e845be4-signed-shortcut-lost
format: 2
title: Julia NFT holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  name: Julia
  code: verified
  code_url: https://etherscan.io/address/0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc6a79cebdcfbd3ffa280662417ea20269795f634'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Send transfers and approvals directly from the account, not as relayed meta-transactions, once it takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: signer ==
  says: verify() requires the ECDSA-recovered address to equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  file: contracts/ERC721TradableJulia.sol
  line: 112
  has: return ContextMixin.msgSender();
  says: the token's sender is the appended user on a relayed call and the caller otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the owner or an approved caller directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  fn: totalSupply()(uint256)
  is: '4200'
  says: 4,200 tokens exist, held by their owners
  for:
  - what
  - whose
- id: max
  call: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  fn: maximumPieces()(uint256)
  is: '4200'
  says: the cap is 4,200 pieces
  for:
  - what
- id: inactive
  call: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  fn: active()(bool)
  is: 'false'
  says: the sale is not active at the block
  for:
  - what
- id: no-1271
  bytecode: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no-1271-oz
  bytecode: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - what
- id: no-proxy
  storage: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the address is not an EIP-1967 proxy
  for:
  - notes
- id: owner
  call: '0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6'
  fn: owner()(address)
  is: '0xc6a79cebdcfbd3ffa280662417ea20269795f634'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xc6a79cebdcfbd3ffa280662417ea20269795f634'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-live
  nonce: '0xc6a79cebdcfbd3ffa280662417ea20269795f634'
  is: 482
  says: the owner account has sent 482 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e845be4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Julia (verified): executeMetaTransaction accepts only an ecrecover result equal to the named
    user, with no ERC-1271 selector in either form and no fixed gas; direct transferFrom, approve and setApprovalForAll
    stay open. Minting is closed (4,200 of 4,200, active false). Not a proxy, no copies. Migration notice under
    PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativeMetaTransaction.sol:96-99 requires ecrecover == user, then self-calls with user appended (61-62); ERC721 transferFrom (153) works directly; no 1271 selectors; supply 4200=max, inactive."
  claims: "e63ecc9263b862f32180679ee034b0062925ed29c028c6af41d9161a45804dd0"
related: []
---

## What happens

The Julia Set NFT runs a relayed call for a holder when that holder's ECDSA signature recovers to the address named in it. A holder whose account takes real code loses this path; an EIP-7702 delegation keeps working, and direct calls stay open. All 4,200 pieces are minted and the sale is off.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6#code) requires the ECDSA signer to equal the named user, then calls the contract as that user.
- [transferFrom](https://etherscan.io/address/0x6e845be4ea601b4dbe98ed1f52b371dca1dbb2b6#code) accepts the token's owner or an approved caller directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds a MetaTransaction from the user's nonce, requires verify() (89-105: signer == ecrecover of the EIP-712 hash, nonzero signer), increments the nonce, then calls address(this) with the user's address appended. _msgSender (ERC721TradableJulia.sol 212-219) returns ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself (ContentMixin.sol 11). ERC721 approve, setApprovalForAll, transferFrom, safeTransferFrom and Ownable's onlyOwner use _msgSender, so relayed calls act for holders and the owner. Every one of these is also callable directly from the account. The mint functions (purchase, pre_purchase, claims) use msg.sender and are not reachable by relay; all 4,200 pieces are minted and active() is false at the block. Gas to the recovery and to the self-call is not fixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a rated issue: nothing here checks later a signature another party holds; no gas amount is fixed in the code; the dossier lists no replay.
- Ruled out: proxy or upgrade: the EIP-1967 implementation slot is empty.
- Ruled out: the owner key: owner() is an account with no code and nonce 482 at the block; owner functions also take a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
