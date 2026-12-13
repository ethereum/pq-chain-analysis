---
id: cryptocardserc1155wrapper-3a7dc718-signed-shortcut-lost
format: 2
title: Cryptocards wrapper holders moving to real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder keeps every direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  name: CryptocardsERC1155Wrapper
  code: verified
  code_url: https://etherscan.io/address/0x3a7dc718eaf31f0a55988161f3d75d7ca785b034#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7e0c211fb088e42aa9fd936b0a9c52985fbd273'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 79
impact: liveness
action: Tell holders to call the wrapper directly, not by relayed signature, once their accounts take real code.
evidence_level: source
checks:
- id: relay
  source: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 63
  has: verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match" );
  says: executeMetaTransaction requires the user's signature, then calls the contract itself on the user's behalf
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: signer == ecrecover(
  says: verify() accepts the signature only if ECDSA recovers the named user
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code either
  for:
  - notes
- id: direct
  source: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: outside a relayed call, the acting user is the direct caller
  for:
  - action
  - justification
  - what
- id: transfer-auth
  source: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  file: ERC1155.sol
  line: 134
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: a transfer is allowed to the holder itself or its approved operator, whether it calls directly or by relay
  for:
  - action
  - justification
- id: unwrap
  source: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  file: contracts/CryptocardsERC1155Wrapper.sol
  lines:
  - 112
  - 113
  has: _burnBatch(_msgSender(), _ids, _quantities); ERC1155V1Wrapper(cardsWrapperV1).safeBatchTransferFrom(address(this),
    _msgSender(), _ids, _quantities, "");
  says: unwrapping burns the caller's wrapped cards and sends it the first-version cards
  for:
  - action
  - evidence-2
  - what
  - whose
- id: mint
  source: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  file: contracts/CryptocardsERC1155Wrapper.sol
  lines:
  - 137
  - 142
  has: _mint(from, id, value, "");
  says: first-version cards sent here are minted as wrapped cards to their sender
  for:
  - evidence-2
  - what
  - whose
- id: v1
  call: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  fn: cardsWrapperV1()(address)
  is: '0x86a68f655018389658f657257fd6d0c337c09351'
  says: the first-version cards contract this wrapper holds
  for:
  - notes
- id: escrow
  call: '0x86a68f655018389658f657257fd6d0c337c09351'
  fn: balanceOfBatch(address[],uint256[])(uint256[])
  args:
  - - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
    - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  - - 1
    - 4
    - 6
    - 7
    - 8
    - 9
    - 10
    - 11
    - 12
    - 13
    - 16
    - 17
    - 18
    - 19
    - 20
    - 21
    - 22
    - 23
    - 24
    - 25
    - 26
    - 27
    - 28
    - 29
    - 30
    - 31
    - 32
    - 33
    - 34
    - 35
    - 36
    - 37
    - 38
    - 39
    - 40
    - 41
    - 42
    - 43
    - 44
    - 45
    - 46
    - 47
    - 48
    - 49
    - 50
    - 51
    - 52
    - 53
    - 54
    - 55
    - 56
    - 57
    - 58
    - 61
    - 62
    - 63
    - 64
    - 65
    - 66
    - 67
    - 68
    - 69
    - 70
    - 71
  is:
  - 1
  - 50
  - 9
  - 73
  - 8
  - 79
  - 93
  - 94
  - 47
  - 44
  - 43
  - 76
  - 178
  - 48
  - 44
  - 84
  - 187
  - 184
  - 183
  - 176
  - 71
  - 190
  - 93
  - 189
  - 9
  - 188
  - 9
  - 172
  - 50
  - 180
  - 48
  - 180
  - 193
  - 187
  - 92
  - 100
  - 198
  - 190
  - 97
  - 97
  - 100
  - 196
  - 180
  - 176
  - 179
  - 165
  - 195
  - 198
  - 190
  - 181
  - 100
  - 200
  - 189
  - 98
  - 183
  - 185
  - 200
  - 190
  - 47
  - 179
  - 84
  - 10
  - 47
  - 75
  says: the wrapper holds first-version cards of every id it ever received, read one id at a time in one batch
  for:
  - evidence-2
  - what
  - whose
- id: spam
  call: '0xb50919a1bccdaf8ac83c4a0bbe23a93b5a5902df'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  - 0
  is: 1
  says: the one other token ever sent here, an unsolicited airdrop, is still held
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  is: 0
  says: the wrapper holds no ETH
  for:
  - notes
- id: nopause
  selector: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: nopaused
  selector: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: nowithdraw
  selector: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  fn: withdraw()
  absent: true
  says: the code has no withdraw function for the owner
  for:
  - notes
- id: owner
  call: '0x3a7dc718eaf31f0a55988161f3d75d7ca785b034'
  fn: owner()(address)
  is: '0xb7e0c211fb088e42aa9fd936b0a9c52985fbd273'
  says: the owner, who can only set token URIs and pass on ownership
  for:
  - notes
- id: owner-eoa
  code: '0xb7e0c211fb088e42aa9fd936b0a9c52985fbd273'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a7dc718, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cryptocards ERC1155 wrapper: relayed calls are accepted only when ecrecover returns the named user,
    with no ERC-1271 path and no pause; transfer, approve and unwrap still work by direct call. Confirmed INFORMATIONAL
    PQ-19, live. whose users: wrapped cards are minted to whoever sends first-version cards and burned on unwrap;
    it holds 187 of 200 cards of id 22 and 0 ETH. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts only ecrecover == user (NativeMetaTransaction.sol:96-104), no 1271 or pause; direct calls stay via msgSender (ContentMixin.sol:22); path stated live"
  claims: "e1eb043dbe4dc3e194c0afee8696836326701d339877a865118c31d18c2a3a80"
related: []
---

## What happens

This wrapper holds first-version Cryptocards for its wrapped-card holders, who transfer, approve or unwrap directly or by a relayed call signed with ECDSA. Its signed path has no pause and is live. A holder whose account takes real code loses it but keeps direct calls; EIP-7702 delegations work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3a7dc718eaf31f0a55988161f3d75d7ca785b034#code) runs a call only if ECDSA recovers the named user, and never asks a signer with real code.
- [The wrapper](https://etherscan.io/address/0x3a7dc718eaf31f0a55988161f3d75d7ca785b034#code) holds first-version cards for its holders; unwrapping burns wrapped cards and pays them back to the caller.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed hash of (nonce, userAddress, functionSignature), requires verify(), which compares userAddress with ecrecover (lines 96-104), bumps the nonce and calls the contract itself with userAddress appended. msgSender (ContentMixin.sol, lines 6-25) reads that appended address only when the caller is the contract itself, else msg.sender. So safeTransferFrom, safeBatchTransferFrom, setApprovalForAll (ERC1155.sol), unwrapToERC1155V1Cards and bulkPreBuyCollectible run for the signer by relay, or for the caller directly. Wrapping: the first-version contract sends cards here and onERC1155Received/BatchReceived (lines 130-165) mint the same ids and amounts to the sender. Unwrapping (lines 110-114) burns them and returns the first-version cards. The owner (an account with no code, nonce 323) has only setURI, setCustomURI, transferOwnership and renounceOwnership; none moves tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify() compares with ecrecover only, and neither ERC-1271 selector is in the code; this is ECDSA only, not ECDSA first.
- Ruled out: a pause or window on the signed path: no paused() or pause() selector, and executeMetaTransaction checks only the signature, a nonzero user and the nonce.
- Ruled out: an owner sweep: no withdraw() selector and no owner function that moves cards or ETH; ETH balance is 0.
- Ruled out: holdings: Etherscan lists ERC-1155 transfers from the first-version cards contract (64 ids, balances read with balanceOfBatch) and one spam airdrop token (balance 1); no ERC-20 or ERC-721 transfers.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas forwarded, and the signature is checked once, when the relayed call runs; no other party relies on it later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
