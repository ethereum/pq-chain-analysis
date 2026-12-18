---
id: yellowfunkie-cryptobrotherhood-85571220-signed-shortcut-lost
format: 2
title: Relayed NFT actions stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a user whose account takes real code loses only the relayed path and keeps direct
  calls.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  name: YellowFunkie_CryptoBrotherhood
  code: verified
  code_url: https://etherscan.io/address/0x85571220fa24ad901ab48dfb99c331a7bccadf9c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a6f526b46296460ff9751c6add48911b2346951'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn users to call approve and transfers directly once their accounts take real code; relayed calls then
  fail.
evidence_level: source
checks:
- id: execute
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: public payable returns (bytes memory)
  says: executeMetaTransaction is public and payable, so any caller can submit a signed meta-transaction
  for:
  - evidence-2
  - what
- id: recover
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: the signature is recovered with ecrecover and compared with the signer address
  for:
  - action
  - evidence-1
  - what
- id: named
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the signer the signature must recover is the user named in the call
  for:
  - evidence-1
  - what
- id: selfcall
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the user's address appended to the call data
  for:
  - evidence-2
  - what
- id: appended
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 20
  has: mload(add(array, index))
  says: a self-call reads the caller from the last 20 bytes of calldata
  for:
  - evidence-2
  - what
- id: direct
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: a direct call resolves the caller to msg.sender
  for:
  - action
  - evidence-3
  - justification
  - what
- id: msgsender
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/ERC721Tradable.sol
  lines:
  - 134
  - 141
  has: return ContextMixin.msgSender();
  says: the collection resolves the caller through the meta-transaction helper
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 111
  - 115
  has: require(_msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve checks the caller resolved by the collection's sender helper
  for:
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 151
  - 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom checks the caller resolved by the collection's sender helper
  for:
  - evidence-3
  - justification
  - what
- id: total
  call: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  fn: totalSupply()(uint256)
  is: 4
  says: four tokens are minted at the block
  for:
  - evidence-3
- id: no1271
  bytecode: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 signature check selector
  for:
  - notes
- id: ownerfn
  source: '0x85571220fa24ad901ab48dfb99c331a7bccadf9c'
  file: E/Robots/NFT/contract_YellowFunkies/contracts/ERC721Tradable.sol
  lines:
  - 53
  - 64
  has: function setSpecialMintAddress(address _nftSpecialMintAddress) public onlyOwner
  says: the owner setters change metadata and the special mint address, not the recovery
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns empty output when the recovered account has real code, except a delegation indicator
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-85571220, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YellowFunkie_CryptoBrotherhood: executeMetaTransaction recovers the signer with ecrecover and
    requires it to equal the named user, then self-calls as that user; direct approve and transfers resolve the
    caller to msg.sender. No ERC-1271 selector; four tokens are minted. Re-rated LOW to INFORMATIONAL (PQ-19): only
    the relayed path stops when a user''s account takes real code; direct calls remain. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: The collection's meta-transaction recovers the signer with ecrecover and compares it to the named user; direct approve and transfers resolve the caller to msg.sender; no ERC-1271 selector is present and four tokens exist."
  claims: "7f3b10aa07c765936cc385c0fc7a8c6c2203130943578038eddb6e5f51ba61c0"
related: []
---

## What happens

This NFT collection lets a user sign a meta-transaction any relayer submits. It recovers the signer with ECDSA, requires the named user, and calls as that user. A user with real code loses only the relayed path; direct approve and transfer calls still work, and an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x85571220fa24ad901ab48dfb99c331a7bccadf9c#code) recovers the signer with ecrecover and requires it to equal the user named in the call.
- [executeMetaTransaction](https://etherscan.io/address/0x85571220fa24ad901ab48dfb99c331a7bccadf9c#code) calls back into the contract with the user's address appended, so the call runs as that user.
- [ERC-721 approve and transfers](https://etherscan.io/address/0x85571220fa24ad901ab48dfb99c331a7bccadf9c#code) take the caller from the same helper, which is the direct caller on a normal call; four tokens are minted.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 33-67) builds a MetaTransaction with nonces[userAddress], userAddress and functionSignature, requires verify(userAddress, metaTx, r, s, v) (lines 46-49), increments the nonce and calls address(this) with functionSignature and userAddress appended (lines 61-62). verify (lines 89-105) requires signer != address(0) and returns signer == ecrecover(typed hash, v, r, s), so the recovered address must equal the user named in the call. In the inner call msg.sender is the contract, so ContentMixin.msgSender() reads the last 20 bytes of calldata (lines 11-20); on a direct call it returns msg.sender (lines 21-22). ERC721Tradable._msgSender returns that value (lines 134-141), and approve (line 115), setApprovalForAll (lines 135-138), transferFrom (line 153) and safeTransferFrom (line 169) check _msgSender(). Under EIP-8151 ecrecover returns empty output for an account with real code, so verify returns false and the relayed call reverts; an EIP-7702 delegation still recovers, and direct calls are unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: verify only calls ecrecover (NativeMetaTransaction.sol lines 89-105), and the runtime code has no 0x1626ba7e selector.
- Ruled out: not a proxy or an unused implementation: the tool read no proxy slot and no DELEGATECALL, and four tokens are minted at this address (totalSupply 4).
- Ruled out: nothing fails with nobody migrating: ecrecover is called by Solidity's builtin with all gas, the dossier has no replay or real transaction failing under EIP-8151 alone, and no guard blocks the path.
- Ruled out: the direct path exists: approve, setApprovalForAll, transferFrom and safeTransferFrom resolve the caller through _msgSender, which returns msg.sender on a direct call, so the same acts stay open.
- Ruled out: not a signature another party holds and checks later: it is checked in the same call that uses it (a relayed call), so this is a notice and not a rated finding.
- Ruled out: the signed path is live: executeMetaTransaction is public with no pause, cap or window; the collection's owner setters change metadata and the special mint address, not the recovery.
- Ruled out: copies: 1 (no other address runs this code); the address holds 0 ETH and no priced tokens at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
