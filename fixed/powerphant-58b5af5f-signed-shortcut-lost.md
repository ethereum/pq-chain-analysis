---
id: powerphant-58b5af5f-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose gasless relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the relayed path; its direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  name: Powerphant
  code: verified
  code_url: https://etherscan.io/address/0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf#code
  copies: 2
  family: ee763f7e2f9ac76982e32d2dd90a0ea1
  upgradeable: 'no'
  admin: '0xed5c00132ae1ec02a4efae1b4dd8fb84e969e347'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders and the owner to call this contract directly, not by signed relayed calls, once their accounts
  take real code.
evidence_level: source
checks:
- id: entry
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the public entry point for relayed calls
  for:
  - evidence-1
  - what
- id: recover
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the recovered address must equal the userAddress argument passed as signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the user's calldata and address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself takes the sender from the appended address
  for:
  - evidence-1
  - what
- id: direct
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call acts for its direct sender, so each function stays open by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transfers check the caller given by _msgSender
  for:
  - evidence-2
- id: ownerguard
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner functions check the caller given by _msgSender
  for:
  - evidence-2
- id: mint
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/ERC721Tradable.sol
  line: 42
  has: function mintTo(address _to) public onlyOwner {
  says: minting is owner-only
  for:
  - evidence-2
- id: domaininit
  source: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  file: project:/contracts/ERC721Tradable.sol
  line: 35
  has: _initializeEIP712(_name);
  says: the signing domain is set in the constructor
  for:
  - evidence-3
- id: code
  code: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  is: contract
  says: the address holds contract code at the block
  for:
  - evidence-3
- id: no1271
  bytecode: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: nopause
  selector: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  fn: paused()
  absent: true
  says: the runtime code has no paused() function
  for:
  - evidence-3
- id: domain
  call: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  fn: getDomainSeperator()(bytes32)
  is: '0x45fc858a8833750e1e72ce36f12080b1829103d90811c29777bb09bf0e754795'
  says: the EIP-712 domain for Powerphant at this address on chain 1 is set, so relayed signatures verify
  for:
  - evidence-3
- id: owner
  call: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  fn: owner()(address)
  is: '0xed5c00132ae1ec02a4efae1b4dd8fb84e969e347'
  says: the owner who can mint and set the token URI
  for:
  - evidence-2
- id: ownercode
  code: '0xed5c00132ae1ec02a4efae1b4dd8fb84e969e347'
  is: empty
  says: the owner is an account without code at the block
  for:
  - evidence-2
- id: supply
  call: '0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf'
  fn: totalSupply()(uint256)
  is: 1
  says: one token has been minted, held by a user the relayed path serves
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-58b5af5f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the Powerphant NFT runs any of its functions
    for a user whose relayed call recovers by ECDSA; the same functions stay open to direct calls. Live: the domain
    is set and nothing pauses it. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol 89-105) requires ecrecover to equal userAddress; msgSender (ContentMixin.sol 22) keeps every function open by direct call; domain set, no pause, no 1271"
  claims: "42321199fd22e908ed0f0abea2d4f964623b12734907c2fe0157aac88c8080c1"
related: []
---

## What happens

This NFT collection runs any of its functions for a user who signs a relayed call with ECDSA; the same functions stay open to the user's direct call. A holder or owner whose account takes real code loses only the relayed path; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf#code) recovers the signer by ECDSA, requires the user named in the call, then acts as that user.
- [Transfers](https://etherscan.io/address/0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf#code) check the caller (the sender, outside a relay); mintTo needs the [owner](https://etherscan.io/address/0xed5c00132ae1ec02a4efae1b4dd8fb84e969e347).
- The [code](https://etherscan.io/address/0x58b5af5f98b2f17c76b7c493cf79ec05a9f0aedf#code) has no ERC-1271 check and no pause; its signing domain is set at the block, so the relayed path is live.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the typed hash over the user's nonce, address and calldata, and verify (89-105) requires the argument userAddress to be non-zero and equal to ecrecover's answer. It then bumps the nonce and calls itself with userAddress appended; the overridden _msgSender (ERC721Tradable.sol 65-72, ContentMixin.sol 6-25) reads that address when the caller is the contract itself, else msg.sender. So every public function (transfers, approvals, and the owner's mintTo, setBaseTokenURI, transferOwnership) runs either by relayed signature or by direct call. The domain separator is set once in the constructor (ERC721Tradable.sol 35); no other code sets it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the source has no isValidSignature and the runtime code lacks 0x1626ba7e.
- Ruled out: a stored signer key (PQ-17): the recovered address is compared with the user named in the call, never with stored state.
- Ruled out: a lost act (PQ-16): every relayed function is also callable directly, where _msgSender is msg.sender (ContentMixin.sol 22).
- Ruled out: an implementation not in use: the contract has a constructor that set its domain and owner at this address; it is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
