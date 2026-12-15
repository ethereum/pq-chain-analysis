---
id: malevichpunks-44bc7a4a-signed-shortcut-lost
format: 2
title: MalevichPunks holders on real-code accounts lose signed meta-transactions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  name: MalevichPunks
  code: verified
  code_url: https://etherscan.io/address/0x44bc7a4a9ba4702759885922567b0d99e0f46300#code
  copies: 1
  upgradeable: 'no'
  admin: '0x951d038ebe709fa89440b6569982c34add1c1211'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 41
impact: liveness
action: Tell holders to call the contract directly, not by signed meta-transaction, once their accounts take real
  code.
evidence_level: source
checks:
- id: nft
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: contracts/MalevichPunks.sol
  line: 69
  has: ) ERC721Tradable("MalevichPunks", "MAPU", _proxyRegistryAddress) {
  says: the contract is the MalevichPunks ERC-721 token (symbol MAPU)
  for:
  - what
- id: recover
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 105
  has: signer == ecrecover(toTypedMessageHash(digest), sigV, sigR, sigS);
  says: verifySignature accepts a signature only if ecrecover returns the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: user-signer
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 47
  - 55
  has: verifySignature( userAddress, hashMetaTransaction(metaTx),
  says: executeMetaTransaction checks the signature against userAddress, the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 68
  - 70
  has: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress)
    );
  says: the signed call runs any function of the contract with the signer appended as sender
  for:
  - evidence-1
  - what
- id: nonzero
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 103
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER");'
  says: 'an empty recovery never matches: userAddress must be non-zero'
  for:
  - what
- id: direct
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: contracts/ERC721Tradable.sol
  lines:
  - 95
  - 97
  has: function _msgSender() internal view override returns (address sender) { return ContextMixin.msgSender();
    }
  says: every function's sender comes from ContextMixin.msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctx-direct
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: contracts/common/meta-transactions/ContextMixin.sol
  lines:
  - 7
  - 19
  has: '} else { sender = payable(msg.sender); }'
  says: outside a relayed call the sender is the caller itself
  for:
  - action
  - evidence-2
  - what
- id: transfer
  source: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom authorises the direct caller, so a holder transfers without a signature
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  fn: paused()
  absent: true
  says: nor a paused flag getter
  for:
  - what
- id: domain
  call: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  fn: getDomainSeparator()(bytes32)
  args: []
  is: '0x636cba14ebc68e0460aa96bb09001010cc11f747fb510724ef673cb667367eda'
  says: the EIP-712 domain of MalevichPunks on chain 1 at this address is set, so signed meta-transactions verify
    at the block
  for:
  - what
- id: in-use
  call: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  fn: totalSupply()(uint256)
  args: []
  is: 10000
  says: 'all 10,000 tokens were minted at this address: it is in use, not a bare implementation, and the supply
    cap is reached'
  for:
  - notes
- id: stage
  call: '0x44bc7a4a9ba4702759885922567b0d99e0f46300'
  fn: mintStage()(uint8)
  args: []
  is: 6
  says: 'the mint stage is 6, the last: mintLucky, which needs stage 5, can no longer run'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44bc7a4a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): MalevichPunks holders on real-code accounts
    lose signed meta-transactions. The refuter agreed; after its answer (kept as refute-before-edit.json) a card
    check found the note that minting works by direct call false (supply 10,000 is full and mintStage is 6), so
    the note now names only transfers and approvals; the second card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == userAddress with no ERC-1271 (NativeMetaTransaction.sol 47-55, 105); _msgSender falls back to msg.sender (ContextMixin 18), so direct calls remain"
  claims: "0c43de0cccaac459521f51a5a84703fca2b47b38240fc1ca9c998849830d6bf0"
related: []
---

## What happens

MalevichPunks, an NFT collection, runs any of its functions for a holder who signs an ECDSA meta-transaction, with no pause. A holder whose account moves to real code loses this signed path and keeps direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x44bc7a4a9ba4702759885922567b0d99e0f46300#code) runs a call for userAddress only if ecrecover returns that address; it has no ERC-1271 path.
- On a direct call [_msgSender](https://etherscan.io/address/0x44bc7a4a9ba4702759885922567b0d99e0f46300#code) is the caller itself, so transfers and approvals stay open to the holder's own account.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 34-74) builds the EIP-712 digest of (nonce, userAddress, functionSignature) under the domain set in the constructor (EIP712Base.sol 32-42, called from ERC721Tradable 40), requires userAddress != 0 and ecrecover(digest) == userAddress (96-106), bumps the nonce and calls address(this) with userAddress appended (68-69). ContextMixin.msgSender (ContextMixin.sol 6-21) takes that appended address when msg.sender is the contract and msg.sender otherwise; ERC721Tradable._msgSender (95-97) uses it, so transfers and approvals (transferFrom, approve, setApprovalForAll) work by direct call from the holder's own account. Minting is closed at the block: totalSupply is 10,000, the cap mint checks (MalevichPunks.sol 84), and mintStage is 6, so mintLucky (stage 5, line 141) cannot run. No pause or owner switch sits on executeMetaTransaction; the domain separator is read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: verifySignature (NativeMetaTransaction.sol 96-106) is plain ecrecover; the code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: A proxy or an unused implementation: the address is not a proxy, its own totalSupply is 10,000 (every token minted here); its initializer (_initializeEIP712) is internal and ran in the constructor.
- Ruled out: mintLucky (MalevichPunks.sol 133-168) recovers the stored permitter, set only in the constructor (line 71). It needs mintStage == 5 and totalSupply + 3 <= 1500; at the block mintStage is 6, the cap of nextMintStage (182-191, it only rises), and totalSupply is 10,000 with no public burn: closed for good, no separate card.
- Ruled out: A fixed gas amount: the precompile is reached through Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
