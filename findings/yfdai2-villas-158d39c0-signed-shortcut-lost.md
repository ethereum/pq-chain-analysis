---
id: yfdai2-villas-158d39c0-signed-shortcut-lost
format: 2
title: Holders who move to real code lose the relayed path of this NFT collection
status: confirmed
severity: INFORMATIONAL
justification: 'A user that moves its account to real code loses the signed path but keeps the direct call: a notice.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  name: YFDAI2_Villas
  code: verified
  code_url: https://etherscan.io/address/0x158d39c053058adb4c19d16ffb06ae182f5f6ff6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55ee1293085b5c199b885c91415a10c06348aba2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and the owner to act by direct call once their accounts take real code; relayed calls stop
  for them.
evidence_level: source
checks:
- id: entry
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 1546
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the signature of the user named in the call
  for:
  - evidence-1
  - what
- id: recover
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  lines:
  - 1596
  - 1598
  has: signer ==
  says: verify compares the named user with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 1561
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call runs on the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: mixin
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 1700
  has: return ContextMixin.msgSender();
  says: _msgSender returns the appended user on a self-call
  for:
  - evidence-2
  - what
- id: direct
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 1422
  has: sender = payable(msg.sender);
  says: on a direct call _msgSender is the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 1121
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: safeTransferFrom authorises _msgSender, so it runs both relayed and direct
  for:
  - action
  - evidence-2
  - what
- id: approveall
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 1077
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for _msgSender
  for:
  - what
- id: onlyowner
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 417
  has: owner() == _msgSender()
  says: owner functions accept the owner relayed or direct
  for:
  - action
  - evidence-2
  - what
- id: nonce-only
  source: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  file: YFDAI2_Villas.sol
  line: 1551
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: the relayed path keeps a per-user nonce and no other counter
  for:
  - what
- id: code
  code: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  is: contract
  says: the contract has code at the block
  for:
  - what
- id: no1271
  bytecode: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-shifted
  bytecode: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  has: 0b135d3f
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - what
- id: domain
  call: '0x158d39c053058adb4c19d16ffb06ae182f5f6ff6'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x03542cfdac68f4c7e9d3a5a646d44b4dd31d6e4f38bc01eff6ad219585182d2c'
  says: the signing domain is set for this address on mainnet, so signed calls can verify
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
- who: r-158d39c0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YFDAI2_Villas: executeMetaTransaction ECDSA-only, runs the call as the signer; every act also
    works by direct call; live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == user and runs as that user; _msgSender is the caller on direct calls; domain separator matches"
  claims: "fe42b2dda2417f0afa002550d775276f8f0adb3a87fd407090d70aeabeb133e5"
related: []
---

## What happens

This NFT collection runs ECDSA-signed calls sent by anyone as the signing user, for transfers, approvals and owner settings. A user whose account takes real code loses this path; an EIP-7702 delegation keeps working, and direct calls still work. At the block the path is open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x158d39c053058adb4c19d16ffb06ae182f5f6ff6#code) recovers the signer with ecrecover, requires the named user and runs the call as that user.
- [_msgSender](https://etherscan.io/address/0x158d39c053058adb4c19d16ffb06ae182f5f6ff6#code) is the caller itself on a direct call, so transfers, approvals and owner functions need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1532-1566) builds the message from the user's nonce, the user and the call data, and verify (lines 1588-1604) requires a non-zero user equal to ecrecover of the EIP-712 hash. It raises the nonce (line 1551) and calls the contract itself with the user's address appended (lines 1560-1561). On that self-call ContextMixin.msgSender (lines 1406-1425) reads the appended address, and _msgSender (line 1700) returns it, so ERC721 approve, setApprovalForAll, transferFrom, safeTransferFrom (lines 1052-1123) and onlyOwner (line 417) act for the signer. On a direct call _msgSender is msg.sender (line 1422). The path's only guards are the signature and the per-user nonce; the domain separator is set once in the constructor (line 1633).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: verify (lines 1588-1604) compares only the ecrecover result; the code is read for both selector forms.
- Ruled out: PQ-16 or PQ-17: the recovered address is compared with the user named in the call, and each relayed act has a direct twin through _msgSender (line 1422).
- Ruled out: mint by signature: mintBatchNFT, giftNFT and externalMint read msg.sender, not _msgSender, so a relayed call cannot buy for the signer (lines 1749-1757, 1647, 1815).
- Ruled out: a pause or window on the relayed path: status_presale guards only mintBatchNFT (line 1750).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
