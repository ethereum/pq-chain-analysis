---
id: pixilnft-868743da-signed-shortcut-lost
format: 2
title: PixilNFT relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and the direct call stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  name: PixilNFT
  code: verified
  code_url: https://etherscan.io/address/0x868743daaf2cf5d3c5b90981232113c3a666fbba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7adad5f58ad063e1a8f174c61777b66872c8b65'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call transfers and approvals directly once their accounts take real code; relayed calls
  stop for them.
evidence_level: source
checks:
- id: exec
  source: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  file: meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify() for the named user before it runs the call
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  file: meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: verify accepts only when ecrecover of v, r, s returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: selector
  selector: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call function is in the deployed code
  for:
  - what
- id: direct
  source: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, which is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  file: meta-transactions/ContextMixin.sol
  lines:
  - 11
  - 21
  has: sender = payable(msg.sender);
  says: _msgSender returns msg.sender for any call not made by the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minted
  call: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  fn: currentTokenId()(uint256)
  is: '398'
  says: 398 tokens minted, above freeMint's limit of 250
  for:
  - notes
- id: owner
  call: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  fn: owner()(address)
  is: '0xb7adad5f58ad063e1a8f174c61777b66872c8b65'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xb7adad5f58ad063e1a8f174c61777b66872c8b65'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: mint-sender
  source: '0x868743daaf2cf5d3c5b90981232113c3a666fbba'
  file: PixilNFT.sol
  lines:
  - 48
  - 50
  has: function mintTo(address _to) public payable { if (msg.sender != owner()) require(msg.value >= cost,
  says: mintTo asks for payment unless msg.sender itself is the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-868743da, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PixilNFT''s executeMetaTransaction accepts only an ECDSA (v, r, s) signature, no ERC-1271; a holder
    whose account takes real code loses the relayed call and keeps direct calls. INFORMATIONAL PQ-19; live (no pause,
    flag or window). Refuter agreed. Correction after verify_card: paid minting cannot go through the relayed call,
    since mintTo checks msg.sender (PixilNFT.sol 48-50), which is the contract itself there; the author had said
    it works for the owner.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs only ecrecover==user (NativeMetaTransaction.sol:33-47,97-104), no pause; ContextMixin.sol:11-21 keeps direct calls; freeMint closed (398>250)"
  claims: "97fa7c775303834e5a791e0911549ea002d33b2976ec7b2b365378163fa89d37"
related: []
---

## What happens

PixilNFT runs any of its functions for a holder through a relayed call signed with that holder's ECDSA key. The path has no pause or switch and is open at the block. A holder whose account takes real code loses it; direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x868743daaf2cf5d3c5b90981232113c3a666fbba#code) runs a call only when ecrecover of the given v, r, s returns the named user; it has no ERC-1271 path.
- [Transfers and approvals](https://etherscan.io/address/0x868743daaf2cf5d3c5b90981232113c3a666fbba#code) act for the direct caller when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 33-67) builds a MetaTransaction from the user's nonce, the user address and the call data, and requires verify(): signer == ecrecover(EIP-712 hash, v, r, s) (lines 89-105). It then calls the contract itself with the user address appended. _msgSender (PixilNFT.sol line 102) uses ContextMixin: when msg.sender is the contract it reads the appended address, else it returns msg.sender (ContextMixin.sol lines 11-21). So every ERC721 transfer and approval, and the owner's onlyOwner functions, run the same by a direct call. executeMetaTransaction has no pause, flag or window; nothing in the contract can turn it off. Paid minting cannot go through the relayed call: mintTo checks msg.sender, which is the contract itself in a relayed call, and no ETH is forwarded; freeMint is closed for good: currentTokenId is 398 at the block, above the 250 limit, and only grows.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verify compares only the ecrecover result with the user (lines 98-104); there is no code-size branch or isValidSignature call.
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call that forwards the remaining gas; no replay is listed for this code.
- Ruled out: the owner: 0xb7adad5f58ad063e1a8f174c61777b66872c8b65 has no code at the block; its onlyOwner calls stay open directly.
- Ruled out: holdings: the ETH balance is 0 at the block and Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to it up to the block; the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
