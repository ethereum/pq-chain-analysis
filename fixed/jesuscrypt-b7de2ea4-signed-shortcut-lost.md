---
id: jesuscrypt-b7de2ea4-signed-shortcut-lost
format: 2
title: NFT holders lose relayed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its account to real code; direct transfers and approvals stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  name: JesusCrypt
  code: verified
  code_url: https://etherscan.io/address/0xb7de2ea4b1692a957e9b8070765617daa89fb5e9#code
  copies: 1
  admin: '0x726fbdc42e6679766b12fabc629b7e1e3a2150d7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that relayed transfers stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: entry
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public and carries no pause or other modifier
  for:
  - what
- id: recover
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify recovers the signer of the meta-transaction with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the recovered address must equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: (bool success, bytes memory returnData) = address(this).call(
  says: after the check the contract calls itself with the signed function call
  for:
  - evidence-1
  - what
- id: append
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signer's address is appended to the inner call
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: contracts/ERC721Tradeable.sol
  line: 107
  has: return ContextMixin.msgSender();
  says: _msgSender is taken from ContextMixin
  for:
  - what
- id: ctx
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: contracts/common/meta-transactions/ContextMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: on a self-call the sender is read from the appended address, so the inner call acts as the signer
  for:
  - what
- id: direct
  source: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the caller, so a holder can transfer by a direct call
  for:
  - action
  - justification
  - what
- id: code
  code: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  is: contract
  says: the address holds contract code at the block
  for:
  - evidence-1
- id: no1271
  bytecode: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  has: 631626ba7e
  absent: true
  says: the runtime code never pushes the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  has: 630b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted right one bit
  for:
  - evidence-1
  - what
- id: domain
  call: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x1015facd2fefdc07133e8cc8dcc3142fad144df818a1e4524743939d0d606f53'
  says: the EIP-712 domain separator is set for name JesusCrypt, version 1, this address and chain 1, so signed
    calls can verify
  for:
  - what
- id: supply
  call: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  fn: totalSupply()(uint256)
  args: []
  is: 49
  says: 49 tokens exist at the block, so there are holders who can use the relayed path
  for:
  - what
- id: owner
  call: '0xb7de2ea4b1692a957e9b8070765617daa89fb5e9'
  fn: owner()(address)
  args: []
  is: '0x726fbdc42e6679766b12fabc629b7e1e3a2150d7'
  says: who holds the owner settings that can also be relayed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7de2ea4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): NFT holders lose relayed transfers once
    their accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:33-67) ecrecovers the signer with no 1271 or modifier and self-calls as it; ERC721/Ownable use _msgSender, so direct calls stay open"
  claims: "8b0e54779a2ed1efb61ec82293ed46dbc31ed359399d1ab3515d10e1bfaf8ff6"
related: []
---

## What happens

This NFT contract runs a relayed call for a holder who signs it with ECDSA, then acts as that holder: transfers, approvals, owner settings. A holder whose account takes real code can no longer sign it; direct calls keep working, as does an EIP-7702 delegation.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb7de2ea4b1692a957e9b8070765617daa89fb5e9#code) recovers the signer with ecrecover, asks no ERC-1271, then acts as that signer.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) has no modifier. verify (lines 89-105) requires userAddress to be non-zero and equal to ecrecover of the EIP-712 hash of (current nonce, userAddress, functionSignature) under the domain separator set once in the constructor (ERC721Tradeable.sol line 43). It bumps the user's nonce and calls the contract itself with userAddress appended (lines 61-62); _msgSender (ERC721Tradeable.sol line 107, ContextMixin.sol lines 11-23) then returns that address, so ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll (ERC721.sol lines 116, 136-139, 158, 183) and Ownable's onlyOwner (Ownable.sol line 42) act for the signer. Each of these is also callable directly by the holder or owner. No pause, flag or window sits on this path: Pausable and whitelistActive gate only mint (JesusCrypt.sol lines 46, 67, 74), which uses msg.sender, not _msgSender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature, and the runtime code has neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a proxy or implementation: the address is a plain contract whose constructor sets the domain separator; no public initializer exists.
- Ruled out: a relayed mint: mint pays and mints to msg.sender, which is the contract itself on the relayed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
