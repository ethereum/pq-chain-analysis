---
id: warpedapeyachtclub-9c4f461b-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  name: WarpedApeYachtClub
  code: verified
  code_url: https://etherscan.io/address/0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03401caab704aa026533e0e49620245efffc222b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders moving their accounts to real code to approve and transfer by direct calls; relayed signed
  calls will fail.
evidence_level: source
checks:
- id: entry
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: function executeMetaTransaction( address userAddress, bytes memory functionSignature, bytes32 sigR, bytes32
    sigS, uint8 sigV ) public payable returns (bytes memory) {
  says: executeMetaTransaction is a public entry that takes the user, the call data and an ECDSA signature
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER"); return signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)),
    sigV, sigR, sigS );'
  says: verify accepts the signature only if ecrecover returns the named signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: user-arg
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 48
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the signer checked is userAddress, the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress)
    );
  says: the contract then calls itself with the signed call data and the user's address appended
  for:
  - evidence-1
  - what
- id: ctx-self
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: on that self-call the sender is taken from the appended address
  for:
  - evidence-1
  - what
- id: ctx-direct
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on a direct call the sender is msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: twin-approve
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 136
  - 137
  has: function setApprovalForAll(address operator, bool approved) public virtual override { _setApprovalForAll(_msgSender(),
    operator, approved);
  says: setApprovalForAll acts for the caller, so a holder can approve by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twin-transfer
  source: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: caller is not token owner nor approved");'
  says: transferFrom acts for the caller, so a holder can transfer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-shifted
  bytecode: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-2
  - what
- id: entry-sel
  selector: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed-call entry
  for:
  - what
- id: domain
  call: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0xec678a97a454f615ba125c5bee9a2e851f1b3bc1760f9a98335670c49fe76ae6'
  says: the EIP-712 domain the signatures are checked against is set (nonzero)
  for:
  - what
- id: supply
  call: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  fn: totalSupply()(uint256)
  args: []
  is: 226
  says: 226 tokens have been minted, so holders exist who can act through the relayed path
  for:
  - what
- id: can-mint
  call: '0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6'
  fn: canMint()(bool)
  args: []
  is: true
  says: minting is still open at the block (next id within maxSupply)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9c4f461b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): NFT holders whose accounts take real code
    lose relayed signed calls. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:33-67, verify 89-105) checks ecrecover == userAddress; _msgSender falls back to msg.sender (ContentMixin.sol:11-22), so direct calls remain; no ERC-1271"
  claims: "fb5aa24cbed0f1ba5edafae93ccbad4f69dd09b2c1e8841b4c9879368a8118ed"
related: []
---

## What happens

This NFT runs any of its functions for a user who signs a relayed call with ECDSA; a holder can also call them directly. Under EIP-8151 a holder whose account takes real code loses the signed path, not the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6#code) requires ecrecover to return the user named in the call, then runs the call as that user.
- The [contract](https://etherscan.io/address/0x9c4f461bb62a8a113cd7aa60b7c8269dcc1580e6#code) has no ERC-1271 check; approve and transfer act for the direct caller.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the message from nonces[userAddress], userAddress and the call data, and verify (89-105) requires userAddress != 0 and ecrecover of the EIP-712 hash to equal userAddress. The nonce goes up by one; the contract then calls itself with the call data and userAddress appended. _msgSender (ERC721Tradable.sol 95-102) takes the appended address when the caller is the contract itself, else msg.sender (ContentMixin.sol 11-22). So every function reached this way (approve, setApprovalForAll, transfers, mintTo for minters, owner functions) is also callable directly. The domain separator is set once in the constructor. No pause, flag or window guards the entry; the per-user nonce is the only counter. A relayed mint also needs onlyMinter (minters are set by the owner) and canMint, which reads true at the block. The domain separator reads nonzero and 226 tokens are minted, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: no isValidSignature in the source, and neither 0x1626ba7e nor its shifted form is in the runtime code.
- Ruled out: an unused implementation: the address is not a proxy, has no external initializer (the domain is set in the constructor) and has 226 tokens minted at the block.
- Ruled out: a lost-only path (PQ-16/PQ-17): the recovered address is the user named in the call, and each relayed function acts for msg.sender on a direct call.
- Ruled out: a fixed gas amount: the precompile is reached through Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
