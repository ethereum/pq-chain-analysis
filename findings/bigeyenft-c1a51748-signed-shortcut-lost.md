---
id: bigeyenft-c1a51748-signed-shortcut-lost
format: 2
title: Big Eyes Lootbox Cards holders lose relayed calls if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1a517489bad236c07ca297e498480650061c79e'
  name: BigEyeNFT
  code: verified
  code_url: https://etherscan.io/address/0xc1a517489bad236c07ca297e498480650061c79e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76c67436dfdd56d500c281b52fd57346f9cf5dde'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and transfer by direct calls once their accounts take real code; relayed signed
  calls stop.
evidence_level: source
checks:
- id: recover
  source: '0xc1a517489bad236c07ca297e498480650061c79e'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 99
  has: ecrecover(
  says: verify() requires the recovered ECDSA signer to equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0xc1a517489bad236c07ca297e498480650061c79e'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0xc1a517489bad236c07ca297e498480650061c79e'
  file: contracts/BigEyeNFT.sol
  lines:
  - 109
  - 116
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user in a relayed call, else the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xc1a517489bad236c07ca297e498480650061c79e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder as caller
  for:
  - action
  - evidence-2
  - what
- id: transfer-direct
  source: '0xc1a517489bad236c07ca297e498480650061c79e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved operator as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0xc1a517489bad236c07ca297e498480650061c79e'
  file: contracts/BigEyeNFT.sol
  line: 133
  has: require(ERC721.ownerOf(tokenId) == _msgSender()
  says: burn accepts the holder as caller
  for:
  - what
- id: withdraw
  source: '0xc1a517489bad236c07ca297e498480650061c79e'
  file: contracts/BigEyeNFT.sol
  lines:
  - 174
  - 175
  has: function withdrawPayments(address payable payee) public onlyOwner
  says: the owner withdraws the contract's whole ETH balance
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1a517489bad236c07ca297e498480650061c79e'
  is: '50000000000000000'
  says: the contract holds 0.05 ETH
  for:
  - whose
- id: supply
  call: '0xc1a517489bad236c07ca297e498480650061c79e'
  fn: totalSupply()(uint256)
  is: '491'
  says: 491 cards exist
  for:
  - notes
- id: owner
  call: '0xc1a517489bad236c07ca297e498480650061c79e'
  fn: owner()(address)
  is: '0x76c67436dfdd56d500c281b52fd57346f9cf5dde'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x76c67436dfdd56d500c281b52fd57346f9cf5dde'
  is: 5271
  says: the owner is a live account that sends transactions
  for:
  - notes
- id: owner-code
  code: '0x76c67436dfdd56d500c281b52fd57346f9cf5dde'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: self-nft
  call: '0xc1a517489bad236c07ca297e498480650061c79e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1a517489bad236c07ca297e498480650061c79e'
  is: '1'
  says: the contract holds one of its own cards
  for:
  - notes
- id: self-1155
  call: '0xae180d9d1506382089482eb307c522e2cd4245a2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xc1a517489bad236c07ca297e498480650061c79e'
  - '0'
  is: '1'
  says: the contract holds one unsolicited ERC-1155 token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1a51748, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BigEyeNFT 0xc1a51748 (Big Eyes Lootbox Cards): an open ECDSA meta-transaction relay (no ERC-1271,
    nothing can pause it; the stored domain separator matches chain 1), so the path is live. INFORMATIONAL PQ-19:
    approve, transfer, burn, mint and the owner''s setters all take direct calls. Holds 0.05 ETH of mint fees the
    owner withdraws (whose operator), plus its own token 172 and one unsolicited ERC-1155 token, which no function
    moves; the card makes no holdings claim. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks ecrecover == user, no ERC-1271 or pause (NativeMetaTransaction.sol:33-105); approve, transferFrom and burn take _msgSender (ERC721.sol:117,156, BigEyeNFT.sol:133)"
  claims: "11a915239cdaa1a811b714193552384b9772cade076c5a94199946c5272a8b69"
related: []
---

## What happens

Big Eyes Lootbox Cards is an NFT whose holders approve, transfer and burn by direct calls, or by a relayed call they sign with ECDSA. Nothing pauses the relay at the block. A holder whose account takes real code loses the relayed call only; an EIP-7702 delegation keeps it working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc1a517489bad236c07ca297e498480650061c79e#code) runs a call as the user only if ecrecover returns that user.
- [transferFrom and approve](https://etherscan.io/address/0xc1a517489bad236c07ca297e498480650061c79e#code) accept the direct caller as the holder, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, requires verify() (lines 89-105: signer == ecrecover of the EIP-712 hash, no ERC-1271), increments the nonce and calls the contract itself with the user's address appended. It has no pause or other guard. _msgSender (BigEyeNFT.sol, lines 109-116) returns ContextMixin.msgSender, the appended address when the contract calls itself, else msg.sender. approve, setApprovalForAll, transferFrom, safeTransferFrom (ERC721.sol, lines 117-181), burn (BigEyeNFT.sol line 133), mintNFT and the onlyOwner functions authorise _msgSender, so every act is open to the caller's own direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that user only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify has none (lines 89-105).
- Ruled out: anything breaking with nobody migrating: the recovery forwards all gas, and the scan lists no replay.
- Ruled out: the owner: owner() is an account without code (nonce 5271) that calls withdrawPayments and the setters directly or by relay; it is one more user of the same shortcut.
- Ruled out: holdings: 0.05 ETH from mint fees, which the owner's withdrawPayments sends out; the contract also holds its own token 172 and one unsolicited ERC-1155 token, which no function moves and which the relay does not touch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
