---
id: nft-bc71df77-signed-shortcut-lost
format: 2
title: Ukraine Freedom Art users whose accounts take real code lose signed relays
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves to real code, and the same transfers, approvals and owner acts stay open
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xbc71df779f870a66c3c62953d140f274b65ab8ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51331b2f84a804bb9eac3da7c3f2bdb36ba81852'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and the owner to act by direct calls once their accounts take real code; signed relayed calls
  stop.
evidence_level: source
checks:
- id: name
  call: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  fn: name()(string)
  is: Ukraine Freedom Art
  says: the collection's name is Ukraine Freedom Art
  for:
  - what
- id: selector
  selector: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry is in the deployed code
  for:
  - what
- id: recover
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: contracts/ERC721Tradable.sol
  line: 96
  has: return ContextMixin.msgSender();
  says: the token uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions accept the owner as direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  file: contracts/ERC721Tradable.sol
  line: 54
  has: function mintTo(address _to, string memory _tokenURI) public onlyOwner {
  says: minting is mintTo, open to the owner only
  for:
  - what
- id: no-1271
  bytecode: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: domain
  call: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  fn: getDomainSeperator()(bytes32)
  is: '0x09c6dedf3aaf09ac3f33fd6b4bc8120fc93b84f9f029e7c83cb85cf813921013'
  says: the EIP-712 domain is set, so signatures verify here
  for:
  - what
- id: supply
  call: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  fn: totalSupply()(uint256)
  is: '3'
  says: 3 tokens exist at the block
  for:
  - what
- id: holder1
  call: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x0757270B36E5f2B0803813693f248ce998B99e89'
  says: token 1 is held by 0x0757270b
  for:
  - what
- id: holder-bal
  call: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0757270B36E5f2B0803813693f248ce998B99e89'
  is: '3'
  says: 0x0757270b holds all three tokens
  for:
  - what
- id: holder-code
  code: '0x0757270b36e5f2b0803813693f248ce998b99e89'
  is: contract
  says: the holder is an account with code
  for:
  - what
- id: owner
  call: '0xbc71df779f870a66c3c62953d140f274b65ab8ca'
  fn: owner()(address)
  is: '0x51331B2F84A804bb9Eac3DA7C3F2bDB36Ba81852'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0x51331b2f84a804bb9eac3da7c3f2bdb36ba81852'
  is: empty
  says: the owner is an account without code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bc71df77, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ukraine Freedom Art: OpenSea NativeMetaTransaction ECDSA-only; live owner key can still relay
    owner acts; every act has a direct path; nobody relies on a relay: INFORMATIONAL notice, refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: executeMetaTransaction (NativeMetaTransaction.sol:96-104) needs ecrecover == userAddress, with no ERC-1271 path. transferFrom, approve and onlyOwner use _msgSender, which is msg.sender on direct calls."
  claims: "4f7cd06222436d3951229fcb92578c4d51a38231c8f2f70117503dd3bfb72bff"
related: []
---

## What happens

Ukraine Freedom Art is an NFT whose holders and owner can transfer, approve or mint by a relayed call they sign with ECDSA. An account that takes real code loses that call; direct calls still work, as does an EIP-7702 delegation. Three tokens exist, all in one contract account.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbc71df779f870a66c3c62953d140f274b65ab8ca#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [transferFrom, approve, setApprovalForAll and mintTo](https://etherscan.io/address/0xbc71df779f870a66c3c62953d140f274b65ab8ca#code) take the direct caller when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) requires verify(userAddress, ...) (89-105: signer != 0 and signer == ecrecover of the EIP-712 hash under the contract's domain), bumps nonces[userAddress], then calls the contract itself with functionSignature ++ userAddress (61-63). ERC721Tradable overrides _msgSender with ContextMixin.msgSender (ERC721Tradable.sol line 96), which returns the appended address when msg.sender is the contract (ContentMixin.sol 11) and msg.sender otherwise (line 22). So approve, setApprovalForAll, transferFrom and the onlyOwner functions (mintTo, transferOwnership, renounceOwnership) act for the signer in a relayed call and for the direct caller otherwise. There is no pause and no sale; minting is mintTo, owner only. At the block totalSupply is 3, tokens 1 to 3 are held by 0x0757270b36e5f2b0803813693f248ce998b99e89, an account with code (which cannot sign with ECDSA for itself today, so it already uses direct calls), and the owner 0x51331b2f is an account without code (nonce 11).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds no 1626ba7e selector; verify compares only with ecrecover.
- Ruled out: a gas problem: the recovery is a plain ecrecover with all gas forwarded.
- Ruled out: an unused address: the contract is not a proxy, has its own domain separator, and 3 tokens exist at the block.
- Ruled out: a stored operator key: the recovered address is compared only with the userAddress argument, never with a stored signer, so no key rotation applies.
- Ruled out: a signature another party holds and relies on: a relayed call executes at once and its nonce is consumed, so nothing is checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
