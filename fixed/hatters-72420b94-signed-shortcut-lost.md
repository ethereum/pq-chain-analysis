---
id: hatters-72420b94-signed-shortcut-lost
format: 2
title: Hatters holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and the same transfers and approvals stay open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72420b94cb54d9237023e887f590b95551b6595a'
  name: Hatters
  code: verified
  code_url: https://etherscan.io/address/0x72420b94cb54d9237023e887f590b95551b6595a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80319b22fc81d700485b915fee3d2d9c69dc3839'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code; signed relayed
  calls stop.
evidence_level: source
checks:
- id: name
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: /contracts/Hatters.sol
  line: 11
  has: contract Hatters is ERC721Tradable {
  says: the contract in code is Hatters, an ERC721 token
  for:
  - what
- id: recover
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: /contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: /contracts/ERC721Tradable.sol
  line: 71
  has: return ContextMixin.msgSender();
  says: the token uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: /contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - what
- id: no-guard
  source: '0x72420b94cb54d9237023e887f590b95551b6595a'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 52
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: executeMetaTransaction checks only the signature and advances the user's nonce; no pause or window
  for:
  - what
- id: no-1271
  bytecode: '0x72420b94cb54d9237023e887f590b95551b6595a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x72420b94cb54d9237023e887f590b95551b6595a'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
  - what
- id: selector
  selector: '0x72420b94cb54d9237023e887f590b95551b6595a'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry is in the deployed code
  for:
  - what
- id: domain
  call: '0x72420b94cb54d9237023e887f590b95551b6595a'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0xbd44ec395a47973d8fa503b206893cfc92132721a59549516de07a95c5d49d57'
  says: the EIP-712 domain for this address and chain 1 is set, so signatures verify here
  for:
  - what
- id: supply
  call: '0x72420b94cb54d9237023e887f590b95551b6595a'
  fn: totalSupply()(uint256)
  args: []
  is: 2073
  says: 2,073 tokens exist at the block, so holders have something to transfer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72420b94, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hatters NFT: relayed meta-transactions need the user''s ECDSA signature; direct calls act for
    the caller; 2,073 tokens. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed after one read. Correction by the reader: one evidence line was reworded; no claim changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay runs a call for the ecrecover result, no ERC-1271 (recover, selfcall, no-1271); direct transfer and approve take the caller (direct-sender, direct-approve)"
  claims: "9c22c7e4a8fb98ea99509db9b65f42d814b61f691ef224127b3d35c317acc950"
related: []
---

## What happens

Hatters is an NFT whose holders can transfer or approve tokens through a relayed call they sign with ECDSA. A holder whose account takes real code loses that signed call; direct calls keep working, and an EIP-7702 delegation still signs. The signed path is open at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x72420b94cb54d9237023e887f590b95551b6595a#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x72420b94cb54d9237023e887f590b95551b6595a#code) take the direct caller when the call is not relayed.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the struct from nonces[userAddress], requires verify(), which requires userAddress != 0 and userAddress == ecrecover(EIP-712 hash) (89-105), increments the nonce (52) and calls the contract itself with the user address appended (61-62). ContextMixin.msgSender (ContentMixin.sol 6-25) returns that appended address when msg.sender is the contract, else msg.sender; ERC721Tradable overrides _msgSender with it (71). ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom, and onlyOwner, use _msgSender. The domain separator is set once in the constructor (ERC721Tradable.sol 35) with the name THEM Hatters (Hatters.sol 27). No pause, window or cap sits on executeMetaTransaction; the only guards are the signature, the nonzero user and the per-user nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify() (NativeMetaTransaction.sol 89-105) calls ecrecover only, and the runtime code is read for neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a lost act: every relayed function reads _msgSender, which is msg.sender on a direct call (ContentMixin.sol 22), so the holder or the owner does the same act directly.
- Ruled out: signed buying as a lost act: the relayed self-call sends no ETH (NativeMetaTransaction.sol 61-62), and buyOne and buyMany mint to msg.sender and require msg.value to cover the price (Hatters.sol 47-49, 70-73); the DAO functions check msg.sender directly (Hatters.sol 35), so none of them is a working relayed path to lose.
- Ruled out: an unused implementation: the address is not a proxy, and its constructor set its own name and domain separator (ERC721Tradable.sol 35, Hatters.sol 27).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
