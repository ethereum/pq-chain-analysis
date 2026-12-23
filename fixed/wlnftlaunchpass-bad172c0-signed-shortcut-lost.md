---
id: wlnftlaunchpass-bad172c0-signed-shortcut-lost
format: 2
title: WhitelistNFT LaunchPass relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still call the same functions
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  name: WLNFTLaunchPass
  code: verified
  code_url: https://etherscan.io/address/0xbad172c08326db69bd9cfe743c1c49ce3e10bd01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve passes by direct calls, not signed meta-transactions.
evidence_level: source
checks:
- id: exec
  source: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify for the named user
  for:
  - evidence-1
  - what
- id: verify
  source: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify compares the user with the address ecrecover returns, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call is run on the contract itself with the user's address appended
  for:
  - what
- id: sender
  source: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: outside a relayed self-call, the acting account is msg.sender
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder acting through _msgSender, directly or relayed
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender, directly or relayed
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  file: openzeppelin-solidity/contracts/access/Ownable.sol
  line: 43
  has: require(owner() == _msgSender()
  says: owner functions also accept the owner through _msgSender
  for:
  - what
- id: supply
  call: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  fn: totalSupply()(uint256)
  args: []
  is: '2'
  says: two passes exist at the block
  for:
  - evidence-2
- id: owner1
  call: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x6e25cfa7e590b0d2a86c3f3d60c78e2816b74df0'
  says: pass 1 is held by 0x6e25…4df0
  for:
  - evidence-2
- id: owner2
  call: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  fn: ownerOf(uint256)(address)
  args:
  - '2'
  is: '0x6e25cfa7e590b0d2a86c3f3d60c78e2816b74df0'
  says: pass 2 is held by the same account
  for:
  - evidence-2
- id: holder-code
  code: '0x6e25cfa7e590b0d2a86c3f3d60c78e2816b74df0'
  is: delegation
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  says: the holder's account has an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: holder-metanonce
  call: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  fn: getNonce(address)(uint256)
  args:
  - '0x6e25cfa7e590b0d2a86c3f3d60c78e2816b74df0'
  is: '0'
  says: the holder has never run a meta-transaction here
  for:
  - evidence-2
- id: sale
  call: '0xbad172c08326db69bd9cfe743c1c49ce3e10bd01'
  fn: saleIsActive()(bool)
  args: []
  is: 'true'
  says: the sale is active at the block
  for:
  - notes
- id: owner-nocode
  code: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
  is: empty
  says: the contract's owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
  is: 273
  says: the owner account has sent 273 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bad172c0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "2cc45a332a656cc5910828e662485c47f699670aa04ad2a50badd9338aad466c"
related: []
---

## What happens

This NFT pass lets a holder or its owner act through a relayer with an ECDSA-signed meta-transaction, or by calling the same functions directly. An account that moves to real code loses only the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbad172c08326db69bd9cfe743c1c49ce3e10bd01#code) runs a call only if ecrecover of the signed message equals the named user; it has no ERC-1271 path.
- Two passes [exist](https://etherscan.io/address/0xbad172c08326db69bd9cfe743c1c49ce3e10bd01), both held by one account with an EIP-7702 delegation that has never used a meta-transaction here.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed hash from the user's stored nonce, the user and the call data; verify (lines 89-105) requires the user to be nonzero and to equal ecrecover of that hash, with no ERC-1271 path. It then increments the nonce and calls the contract itself with the user's address appended. ContextMixin.msgSender (lines 6-25) reads that appended address when msg.sender is the contract, else returns msg.sender; ERC721Tradable overrides _msgSender with it, so ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom and Ownable's onlyOwner accept either the signed relay or a direct call from the same account. No deadline, pause or role check sits on the signed path; the guards are the nonzero user, the signature match and the per-user nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with real code: verify has none (lines 96-104).
- Ruled out: a lost act: every relayed function is public and reads _msgSender, which is msg.sender on a direct call.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and nothing here holds another party's signature to check later.
- Ruled out: mint by meta-transaction: mint reads msg.sender and the relayed call carries no ETH, so minting is direct only, unaffected by the change.
- Ruled out: dormancy: the sale is active at the block and two passes are minted; the owner 0x7dbf…e1cc is an account without code (nonce 273).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
