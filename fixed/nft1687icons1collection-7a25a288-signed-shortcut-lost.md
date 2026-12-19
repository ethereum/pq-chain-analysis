---
id: nft1687icons1collection-7a25a288-signed-shortcut-lost
format: 2
title: 1687 Icons 1 relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the relayed signed call; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  name: NFT1687Icons1Collection
  label: '1687 Icons 1: 1687 Icons 1 Token'
  code: verified
  code_url: https://etherscan.io/address/0x7a25a288072b7361eb266ffa2309d4cc76b03c11#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd9a5d3d9834f52d8021f770ffcb20b36eed04865'
value:
  usd: 2526
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving an account to real code, plan to transfer and approve these tokens by direct calls, not relayed
  signed ones.
evidence_level: source
checks:
- id: verify-eq
  source: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  file: contracts/polygon/NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: signer ==
  says: verify() accepts the call only when ecrecover returns the user named in it, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  file: contracts/polygon/NativeMetaTransaction.sol
  line: 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the signed call and the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender-mixin
  source: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  file: contracts/NFT1687Icons1Collection.sol
  line: 193
  has: return ContextMixin.msgSender();
  says: the contract's sender is the appended user on a relayed call and msg.sender on a direct one
  for:
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises the sender, so the holder can call it directly
  for:
  - action
  - evidence-2
  - what
- id: approval-direct
  source: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the sender, so the holder can call it directly
  for:
  - what
- id: sale-state
  call: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  fn: getInfo()(uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args: []
  is:
  - 50000000000000000
  - 448
  - 0
  - 840
  - 4
  - 0
  - true
  - true
  says: price 0.05 ETH, 448 of 840 minted, public sale active and purchase enabled
  for:
  - what
- id: withdraw
  source: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  file: contracts/NFT1687Icons1Collection.sol
  lines:
  - 121
  - 125
  has: function withdraw() external onlyOwner {
  says: the ETH the contract holds is sale proceeds that only the owner withdraws
  for:
  - whose
- id: owner
  call: '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  fn: owner()(address)
  args: []
  is: '0xd9a5d3d9834f52d8021f770ffcb20b36eed04865'
  says: the owner is set to a live account
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a25a288072b7361eb266ffa2309d4cc76b03c11'
  is: 1400000000000000000
  says: the contract holds 1.4 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a25a288, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT1687Icons1Collection (verified): executeMetaTransaction accepts only an ECDSA signature from
    the named user, no ERC-1271 path; holders can transfer and approve directly: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. The sale is open (448 of 840); the 1.4 ETH is sale proceeds (whose: operator).
    The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires signer == ecrecover (NativeMetaTransaction 97-105); transfer/approve use _msgSender so direct calls remain; getInfo shows 448/840, sale on"
  claims: "838f84067e11f5dda7393590596d0edca2c546e52f2f0ee375531eee8e0eba96"
related: []
---

## What happens

This NFT collection runs a relayed call for a user who signed it with ECDSA, as that user. Once the user's account takes real code, its relayed calls fail; an EIP-7702 delegation keeps working. The user can still transfer and approve directly. Sales are open; 448 of 840 tokens are minted.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7a25a288072b7361eb266ffa2309d4cc76b03c11#code) runs a call only when ecrecover returns the user it names, then appends that user as the sender.
- [transferFrom](https://etherscan.io/address/0x7a25a288072b7361eb266ffa2309d4cc76b03c11#code) checks the caller, which is the user itself on a direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify() to return true, bumps the nonce and calls address(this) with functionSignature followed by userAddress. verify() (lines 90-106) requires signer == ecrecover(...), with no ERC-1271 branch. _msgSender() (main contract line 192-194) uses ContextMixin.msgSender(), which takes the last 20 bytes of calldata as the sender when msg.sender is the contract itself, else msg.sender. ERC721 approve, setApprovalForAll, transferFrom, safeTransferFrom, transferFromBulk, the Ownable owner functions and AccessControl role checks all use _msgSender(), so each is reachable both relayed and directly. Under EIP-8151 ecrecover returns nothing for a signer with real code, so verify() fails for that user and only the relayed path is lost. mint() checks msg.sender's role and purchase() requires an EOA caller with tx.origin == msg.sender, so neither is reachable through the relay at all.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards all gas; the scanner found no gas constant.
- Ruled out: an ERC-1271 path for signers with code: verify() has none (NativeMetaTransaction.sol lines 90-106).
- Ruled out: a rechecked signature: the relay executes the signed call at once and keeps nothing another party relies on later.
- Ruled out: a separate owner concern, not caused by signature recovery: withdraw() sends the 1.4 ETH with a 2,300-gas transfer to the caller, so an owner whose account took real code would need a receive path within that gas or transferOwnership by direct call first.
- Ruled out: purchase() already refuses any caller with code, including an EIP-7702 delegation, today; that is not an EIP-8151 effect.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
