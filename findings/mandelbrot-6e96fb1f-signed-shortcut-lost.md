---
id: mandelbrot-6e96fb1f-signed-shortcut-lost
format: 2
title: Holders with real code lose signed relayed transfers; direct calls still work
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and direct calls still transfer and approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  name: Mandelbrot
  code: verified
  code_url: https://etherscan.io/address/0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc6a79cebdcfbd3ffa280662417ea20269795f634'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code.
evidence_level: source
checks:
- id: erc721
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: contracts/ERC721Tradable.sol
  line: 24
  has: abstract contract ERC721Tradable is ContextMixin, ERC721Enumerable, NativeMetaTransaction, Ownable {
  says: the contract is an ERC-721 collection with native meta-transactions
  for:
  - what
- id: entry
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: function executeMetaTransaction(
  says: anyone can submit a user's signed call through executeMetaTransaction
  for:
  - what
- id: compare
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the user named in the call is compared with the recovered address
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the signature is recovered with ecrecover, ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after a match the contract calls itself with the signer's address appended
  for:
  - what
- id: sender
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: contracts/ERC721Tradable.sol
  line: 112
  has: return ContextMixin.msgSender();
  says: the relayed call acts as the signer through _msgSender
  for:
  - what
- id: transfer
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 151
  - 153
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom is public and accepts the holder's own call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approveall
  source: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 134
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: setApprovalForAll is public and accepts the holder's own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  is: contract
  says: the contract has code at the block
  for:
  - what
- id: domain
  call: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  fn: getDomainSeperator()(bytes32)
  is: '0x87cfa0d8b13c605eec934a0181aeeac8853acaf9d5cd8b80f16f4d0c883d2d62'
  says: the signing domain is set, so relayed signatures verify at the block
  for:
  - what
- id: supply
  call: '0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea'
  fn: totalSupply()(uint256)
  is: 1978
  says: 1,978 tokens are minted to holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e96fb1f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mandelbrot NFT with a relayed meta-transaction path: executeMetaTransaction accepts a call only if
    ecrecover returns the user named in it, with no ERC-1271 branch, while transferFrom, approve and setApprovalForAll
    stay open to the holder directly. A holder whose account takes real code loses the relayed path: PQ-19 INFORMATIONAL.
    Live at block 26438999 (code present, signing domain set; 1,978 minted). Corrections: owner, sale-state and
    relay-log claims dropped before reading. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:96-104) needs userAddress == ecrecover, no ERC-1271; public transferFrom/approve/setApprovalForAll (ERC721.sol:111-156) stay open to direct calls"
  claims: "c967a5fad696f0860064c7a478837c31c7a83add47cd209a3c24219494295bf8"
related: []
---

## What happens

This NFT collection lets holders transfer or approve by a signed message anyone relays, or by a direct call; the relay is open. The relay checks the signature with ecrecover, so a holder whose account takes real code loses it; an EIP-7702 delegation and direct calls keep working.

## Evidence

- [verify](https://etherscan.io/address/0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea#code) compares the user named in the relayed call with the address ecrecover returns.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x6e96fb1f6d8cb1463e018a2cc6e09c64ed474dea#code) are public and accept the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-39, public payable, no modifier) builds a MetaTransaction from the user's nonce, address and call data; verify (89-105) requires userAddress == ecrecover(EIP-712 digest). On a match the contract calls itself with the user's address appended (line 62); _msgSender (ERC721Tradable.sol 112) then returns that address, so approve, setApprovalForAll and transferFrom act for the signer. Guards on the path: the zero-signer check, the signing domain (read at the block), the per-user nonce and the inner call's own checks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: verify calls Solidity ecrecover (line 99), which forwards all gas.
- Ruled out: PQ-16 or PQ-17: the recovered address is compared with the user named in the call (line 98), and transferFrom and setApprovalForAll are public functions that user can call directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
