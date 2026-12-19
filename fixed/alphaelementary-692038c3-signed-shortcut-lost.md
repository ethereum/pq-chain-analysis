---
id: alphaelementary-692038c3-signed-shortcut-lost
format: 2
title: Alpha Elementary NFT holders whose accounts take real code lose signed relays
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  name: AlphaElementary
  code: verified
  code_url: https://etherscan.io/address/0x692038c37f56e1772ce1d61cd0ff2d4289028458#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad04907941f84d7f63bd51e8066ac08847895a2e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 118
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; the signed relay will
  refuse them.
evidence_level: source
checks:
- id: recover
  source: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  file: NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  file: NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call(
  says: after the check, the contract calls itself with the signed call data and the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  file: ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a self-call takes the appended address as the sender, so the relayed function acts as the signer
  for:
  - evidence-1
  - what
- id: direct-approve
  source: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  file: ERC721.sol
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll also takes the holder's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  file: ERC721.sol
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom also takes the owner's or an approved operator's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: paused
  call: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  fn: paused()(bool)
  args: []
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: supply
  call: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  fn: totalSupply()(uint256)
  args: []
  is: 3000
  says: 3,000 tokens are minted
  for:
  - what
- id: max
  call: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  fn: MAX_NFT()(uint32)
  args: []
  is: 3000
  says: the supply cap is 3,000, so the collection is sold out
  for:
  - what
- id: holder-1
  call: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x6Fa487387C403489542EE9d03a66600432bC8f59'
  says: tokens belong to holders, not to the contract
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: sale
  call: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  fn: saleLiveToggle()(bool)
  args: []
  is: false
  says: the public sale is off
  for:
  - what
- id: presale
  call: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  fn: preLiveToggle()(bool)
  args: []
  is: false
  says: the presale is off
  for:
  - what
- id: owner
  call: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  fn: owner()(address)
  args: []
  is: '0xad04907941f84d7f63bd51e8066ac08847895a2e'
  says: the owner who can pause transfers
  for:
  - what
- id: owner-eoa
  code: '0xad04907941f84d7f63bd51e8066ac08847895a2e'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0xad04907941f84d7f63bd51e8066ac08847895a2e'
  min: 218
  says: the owner has sent 218 transactions
  for:
  - what
- id: pause-gate
  source: '0x692038c37f56e1772ce1d61cd0ff2d4289028458'
  file: Alpha_Elementary_Contract.sol
  line: 201
  has: internal override whenNotPaused {
  says: token transfers stop while paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-692038c3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. AlphaElementary 0x692038c3''s only signed path, executeMetaTransaction,
    accepts nothing but ECDSA (NativeMetaTransaction.sol lines 96-104), with no ERC-1271 path, while approve, setApprovalForAll
    and transferFrom work directly: a holder whose account takes real code loses the relay, PQ-19, INFORMATIONAL.
    Relayed transfers are live (not paused); minting is closed for good at 3,000 of 3,000. The refuter agreed with
    no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover == userAddress (NativeMetaTransaction.sol:96-104), no 1271; direct approve/transferFrom use _msgSender; relay live: paused() false, mint closed"
  claims: "4532a5546d43e9bb9dc83e030d4bbd71b4a9a1d7fbcfae08c1da767663158017"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover with the named user (NativeMetaTransaction.sol:96-104); approve and transferFrom take direct calls; sold out, sale and presale off, not paused; no ERC-1271 selector in the code"
  claims: "4532a5546d43e9bb9dc83e030d4bbd71b4a9a1d7fbcfae08c1da767663158017"
related: []
---

## What happens

This sold-out NFT, not paused at the block, runs any of its functions for a user who signs with ECDSA, through a relayer. A holder whose account takes real code can no longer sign there; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x692038c37f56e1772ce1d61cd0ff2d4289028458#code) requires ecrecover to return the named user, then calls the contract as that user.
- [approve, setApprovalForAll and transferFrom](https://etherscan.io/address/0x692038c37f56e1772ce1d61cd0ff2d4289028458#code) also take the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, requires verify(), which compares userAddress with ecrecover of the EIP-712 hash (lines 96-104), bumps the nonce, then calls address(this) with the user's address appended. msgSender (ContentMixin.sol, line 11) reads that appended address when the caller is the contract itself, so the relayed function acts as the signer. ERC721 approve, setApprovalForAll and transferFrom use _msgSender, so a holder calling directly does the same act without a signature. State at block 26,438,999: paused() is false, so relayed transfers and approvals are live; totalSupply is 3,000, equal to MAX_NFT, and saleLiveToggle and preLiveToggle are false, so no mint can run through the relay or directly (the allocTokens cap and the gift cap of 35, reached, have no setter). The owner, an account without code that has sent 218 transactions, can pause transfers (_beforeTokenTransfer is whenNotPaused); approvals are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no 0x1626ba7e selector and verify has only ecrecover (lines 96-104).
- Ruled out: a closed path: paused() is false at the block, so relayed transfers and approvals still run; only minting is closed for good (supply 3,000 of 3,000).
- Ruled out: a rated issue: the recovery is called with all gas by Solidity's ecrecover, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: a proxy or implementation: the address runs its own code with its own state; the dossier lists no copies or proxies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
