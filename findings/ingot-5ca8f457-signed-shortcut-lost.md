---
id: ingot-5ca8f457-signed-shortcut-lost
format: 2
title: Ingot holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the relayed path of an account that moves to real code; its direct calls still do the
  same acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  name: Ingot
  code: verified
  code_url: https://etherscan.io/address/0x5ca8f457693220b016dc6b7195d64180f738c231#code
  copies: 1
  admin: '0x039224684fc6d9e524f202e0b2df932168f16b19'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use direct calls instead of signed relayed calls for any holder account that moves to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the signer is recovered with Solidity's built-in ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the recovered address must equal the signer argument, the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: verifycall
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the signature of userAddress
  for:
  - evidence-1
- id: zero
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 96
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER");'
  says: the named user may not be the zero address
  for:
  - notes
- id: nonce
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 52
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: each relayed call uses up the user's nonce
  for:
  - notes
- id: self
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - what
- id: msgsender
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/ERC721Tradable.sol
  line: 100
  has: return ContextMixin.msgSender();
  says: every function that uses _msgSender takes the relayed user as the caller
  for:
  - what
- id: direct
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: a direct call acts as msg.sender, so the same functions stay open without a signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/node_modules/openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transfers authorise the caller given by _msgSender
  for:
  - action
  - what
- id: onlyowner
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/node_modules/openzeppelin-solidity/contracts/access/Ownable.sol
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner functions also take the relayed user as the caller
  for:
  - notes
- id: mint
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/ERC721Tradable.sol
  line: 42
  has: function mintTo(address _to) public onlyOwner {
  says: the owner mints
  for:
  - notes
- id: burn
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/Ingot.sol
  line: 13
  has: function burn(uint256 tokenId) public onlyOwner {
  says: the owner burns
  for:
  - notes
- id: init
  source: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  file: /C/Users/boche/git/ingot-contract/contracts/ERC721Tradable.sol
  line: 35
  has: _initializeEIP712(_name);
  says: the signing domain is set once, in the constructor
  for:
  - notes
- id: code-c
  code: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  is: contract
  says: the address holds contract code at the block
  for:
  - what
- id: sel-exec
  selector: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  says: the runtime code dispatches executeMetaTransaction (0x0c53c51c)
  for:
  - what
- id: sel-1271
  selector: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no ERC-1271 selector, plain or shifted
  for:
  - what
- id: domain
  call: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  fn: getDomainSeperator()(bytes32)
  is: '0x259c3aa44a49ec178602efcd711e318d40f5c4aa241bf010313947641a0bc799'
  says: 'the signing domain is set: name Ingot, version 1, this address, chain 1'
  for:
  - what
- id: supply
  call: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens exist at the block, so holders have something to relay
  for:
  - what
- id: owner
  call: '0x5ca8f457693220b016dc6b7195d64180f738c231'
  fn: owner()(address)
  is: '0x039224684fc6d9e524f202e0b2df932168f16b19'
  says: the owner who can mint, burn and transfer ownership
  for:
  - notes
- id: owner-code
  code: '0x039224684fc6d9e524f202e0b2df932168f16b19'
  is: contract
  says: the owner is a contract with real code, so it acts by direct calls, not by signature
  bytes: 3977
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
- who: r-5ca8f457, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the Ingot NFT runs a relayed call only
    when ECDSA recovers the named user; the same acts stay open by direct call. Live: the signing domain is set
    and two tokens exist. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:33-67, verify 89-105) recovers userAddress by ecrecover; _msgSender falls back to msg.sender (ContentMixin.sol:22), so direct calls do the same acts"
  claims: "1c256ea92c535146575ae49fb4cdff20392e4ae5e053c7df1895163f47642d3e"
related: []
---

## What happens

Ingot is an NFT collection whose holders can act by a signed relayed call, checked with ECDSA against the named user. An account that takes real code loses that path; an EIP-7702 delegation keeps working, and direct calls stay open. At the block the relayed path is set up and two tokens exist.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x5ca8f457693220b016dc6b7195d64180f738c231#code) recovers the signer with ecrecover, requires the named user and calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the hash of (nonce, userAddress, functionSignature) under the EIP-712 domain set in the constructor, and verify (89-105) requires userAddress to be nonzero and equal to ecrecover's result. It then bumps the user's nonce and calls the contract itself with userAddress appended. _msgSender (ERC721Tradable.sol 94-101) reads that appended address when msg.sender is the contract (ContentMixin.sol 11-20), else msg.sender (line 22). So approve, setApprovalForAll, transferFrom, safeTransferFrom and the owner's mintTo, burn, transferOwnership and renounceOwnership can each be relayed, and each stays open to a direct call by the same account. The owner is a 3,977-byte contract, so the owner functions run by its direct calls. Guards on the signed path: the nonzero signer, the signature, the per-user nonce, the stored domain separator, and the relayed function's own checks (token ownership or approval, onlyOwner). The code has no pause, window or cap on this path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the only recovery is ecrecover at NativeMetaTransaction.sol line 99, no isValidSignature in the source, and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a stored or fixed signer (PQ-17): the recovered address is compared with the userAddress argument, not a stored key.
- Ruled out: a fixed gas amount (PQ-14): the recovery is Solidity's built-in ecrecover at line 99, with no gas argument.
- Ruled out: a signature held and acted on by another party (PQ-15): the signature is checked in the same call that uses it.
- Ruled out: the operator path through the OpenSea proxy registry (isApprovedForAll, ERC721Tradable.sol 76-89): it involves no signature and is not part of this issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
