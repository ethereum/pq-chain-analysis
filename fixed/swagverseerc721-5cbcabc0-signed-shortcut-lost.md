---
id: swagverseerc721-5cbcabc0-signed-shortcut-lost
format: 2
title: NFT users whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code; the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  name: SWAGverseERC721
  code: verified
  code_url: https://etherscan.io/address/0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e#code
  copies: 1
  admin: '0xd09ad2889901e94521ae579fbeb2cd85cc5965de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users and relayers that accounts with real code must call transfers, approvals and mints directly,
  not by meta-transaction.
evidence_level: source
checks:
- id: user
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction verifies the signature against the user named in the call
  for:
  - evidence-1
  - what
- id: compare
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER"); return signer == ecrecover('
  says: verify requires the user to be nonzero and equal to the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the signed call and the user's address appended
  for:
  - what
- id: entry
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: function executeMetaTransaction( address userAddress, bytes memory functionSignature, bytes32 sigR, bytes32
    sigS, uint8 sigV ) public payable returns (bytes memory) {
  says: 'the relayed entry carries no modifier: no pause, owner switch or window'
  for:
  - what
- id: mixin-relay
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: on a self-call, msgSender reads the appended user from calldata
  for:
  - evidence-2
  - what
- id: mixin-direct
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on any other call, msgSender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/SWAGverseERC721.sol
  lines:
  - 123
  - 125
  has: function _msgSender() internal override view returns (address sender) { return ContextMixin.msgSender();
  says: _msgSender, used by the ERC-721 and owner checks, is ContextMixin.msgSender
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom checks _msgSender, so a holder can transfer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - what
- id: mint
  source: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  file: /home/haocherhong/Development/SWAGFinance/swagverse-nfts/contracts/SWAGverseERC721.sol
  line: 133
  has: require(canMint(msgSender()), "Caller is not minter");
  says: mintTo checks msgSender, so a minter can mint by a direct call
  for:
  - action
  - evidence-2
  - what
- id: no1271
  bytecode: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  has: 0b135d3f
  absent: true
  says: nor the selector's shifted form
  for:
  - evidence-1
  - what
- id: code
  code: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  is: contract
  says: the contract is deployed at the block
  for:
  - what
- id: domain
  call: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x870265f92abea98ca798823c708534061c18b23033c701d95ca7bed283ae0998'
  says: the EIP-712 domain was set in the constructor at this address, so signed calls verify
  for:
  - what
- id: no-pause
  selector: '0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e'
  fn: pause()
  absent: true
  says: the runtime code has no pause function
  for:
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
- who: r-5cbcabc0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the SWAGverse NFT runs a relayed call only
    when ECDSA recovers the named user; transfers, approvals and mints stay open by direct call. Live: the signing
    domain is set and nothing pauses it. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover == userAddress (NativeMetaTransaction.sol 46-49, 96-104), no 1271; _msgSender is msg.sender on direct calls (ContentMixin.sol 22, SWAGverseERC721.sol 123-133)"
  claims: "47af79a54f7cf2d0ed0fba586699725aefd53dfae66bba611c0e7c60db2b0615"
related: []
---

## What happens

This NFT contract runs its functions for a user who signs a meta-transaction with ECDSA for a relayer to send. A signer whose account takes real code stops matching; an EIP-7702 delegation keeps working. The same acts stay open by direct call; the relayed path has no switch and is live at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e#code) runs a call only if ecrecover returns the user named in it; it has no ERC-1271 check.
- [_msgSender](https://etherscan.io/address/0x5cbcabc0c95cd62fd93051db0f162868d1b9ab2e#code) is the signed user on a relayed call, else the caller, so transfers, approvals and mints work by direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify: userAddress nonzero and equal to ecrecover of that hash (89-105), bumps the user's nonce, then calls itself with the user's address appended. ContextMixin.msgSender (ContentMixin.sol 11-23) returns those appended 20 bytes when the caller is the contract itself, else msg.sender; _msgSender is overridden to it (SWAGverseERC721.sol 123-126) and mintTo uses it directly (133). So transfers and approvals (OpenZeppelin ERC721 156, 137), mintTo and the owner functions each run by direct call as well. The entry has no modifier, pause or window; the only per-user state is the nonce. The domain separator is set once in the constructor with this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature or SignatureChecker in any source file; the bytecode has neither 1626ba7e nor 0b135d3f.
- Ruled out: a stored or fixed signer (PQ-17): the recovered address is compared with the user named in the call, never with a stored key.
- Ruled out: own-signature-only exit (PQ-16): every relayed function reads the user through _msgSender, which is msg.sender on a direct call.
- Ruled out: an implementation used only behind proxies: the constructor sets the domain with address(this), the minter and the registry; there is no initializer for a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
