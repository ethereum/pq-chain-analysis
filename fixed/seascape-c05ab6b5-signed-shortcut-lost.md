---
id: seascape-c05ab6b5-signed-shortcut-lost
format: 2
title: Seascape NFT holders whose accounts take real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call the collection directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  name: Seascape
  code: verified
  code_url: https://etherscan.io/address/0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa87b8af3ab67a7f991f45afe87063d138d0d61d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts will take real code to call transfers and approvals directly; relayed signed
  calls stop for them.
evidence_level: source
checks:
- id: entry
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: NativeMetaTransaction.sol
  line: 48
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the signature of the named user
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: NativeMetaTransaction.sol
  lines:
  - 99
  - 100
  has: ecrecover(
  says: the signer is recovered with ecrecover and compared with the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: NativeMetaTransaction.sol
  line: 99
  has: signer ==
  says: the named user must equal the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: NativeMetaTransaction.sol
  line: 97
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER");'
  says: the only other guard is a non-zero user
  for:
  - what
- id: relay
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: NativeMetaTransaction.sol
  line: 62
  has: address(this).call(
  says: the relayed call data runs on the contract itself with the user appended
  for:
  - what
- id: sender
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself acts for the appended user
  for:
  - what
- id: sender-use
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: Seascape.sol
  line: 121
  has: return ContextMixin.msgSender();
  says: Seascape uses that user as the sender of every call
  for:
  - what
- id: direct-transfer
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: ERC721.sol
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: a holder transfers its token by calling transferFrom itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval
  source: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  file: ERC721.sol
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: a holder sets approvals by calling setApprovalForAll itself
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-pause
  selector: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  fn: paused()
  absent: true
  says: the contract has no pause
  for:
  - what
- id: meta-sel
  selector: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay function is in the deployed code
  for:
  - notes
- id: supply
  call: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  fn: totalSupply()(uint256)
  is: 12
  says: 12 tokens exist at the block
  for:
  - what
- id: owner
  call: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  fn: owner()(address)
  is: '0xa87b8af3ab67a7f991f45afe87063d138d0d61d3'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xa87b8af3ab67a7f991f45afe87063d138d0d61d3'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xa87b8af3ab67a7f991f45afe87063d138d0d61d3'
  is: 0
  says: the owner has sent no transaction
  for:
  - notes
- id: direct-tx
  tx: '0x344942005c9449548cd9d9dc55ac94c5c0ab65d7beaf848c7798180f54b16009'
  to: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  ok: true
  says: a holder's direct transferFrom succeeded on 2026-10-31
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: own-nft
  call: '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c05ab6b5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Seascape NFT: executeMetaTransaction checks only ECDSA, no ERC-1271; a holder whose account takes
    real code loses the relayed call and keeps direct transfer and approve (a holder''s own transferFrom succeeded).
    INFORMATIONAL PQ-19; live (no pause, flag or window; domain set). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires user == ecrecover (NativeMetaTransaction.sol:97-100), no 1271 or pause; direct transferFrom stays open (ERC721.sol:158; tx 0x3449\u2026 is a holder's own call)"
  claims: "5323258a19b82c0c23e56f4cf4e4af810f260b8c26dfca8819a57e36fb36f757"
related: []
---

## What happens

Seascape, an NFT collection of 12 tokens, lets a user transfer or approve by a relayed ECDSA signature, or by calling it directly. A user whose account takes real code keeps only the direct call; an EIP-7702 delegation still signs. Live: no pause or flag guards the relay.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc05ab6b5d736b2ee93bbcb70c8dc7da4188b798a#code) requires the named user to equal the ECDSA-recovered signer, with no contract-signature path.
- [A holder transferred a token by a direct call](https://etherscan.io/tx/0x344942005c9449548cd9d9dc55ac94c5c0ab65d7beaf848c7798180f54b16009) on 2026-10-31.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds the message from the user's nonce, the user's address and the call data, requires verify (48): the user is not zero (97) and equals the ecrecover of the EIP-712 hash (99-100). It bumps the nonce (53) and calls the contract itself with the user's address appended (62). msgSender (ContentMixin.sol, 11-17) takes that appended address when the caller is the contract itself, and Seascape uses it as _msgSender (Seascape.sol, 121), so transferFrom, approve and setApprovalForAll (ERC721.sol 116, 138, 158) and the owner's functions (Ownable.sol 42) act for the signer. Under EIP-8151 the recovery returns nothing for a user whose account has real code, so the relayed call reverts; an EIP-7702 delegation still recovers. The same user still calls the functions directly. No pause, flag or window guards the relay (no paused selector); only the per-user nonce. Owner at the block: 0xa87b8af3ab67a7f991f45afe87063d138d0d61d3, an account without code that has sent no transaction (presumed live); its functions can be relayed or called directly too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: verify compares the recovered address only (lines 97-100), and the ERC-1271 selector 0x1626ba7e is absent from the code, so only a 65-byte ECDSA signature passes, which keeps the notice.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; the scan found no gas constant.
- Ruled out: a closed path: no pause or flag exists; the only guards are a non-zero user and the per-user nonce.
- Ruled out: a rechecked signature: the signature is used once at relay time and nobody else relies on it later.
- Ruled out: holdings: the contract holds 0 ETH and none of its own tokens at the block; Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to it (a lead only), and the owner's withdraw (Seascape.sol 68-69) sends ETH out. The card says nothing of holdings.
- Ruled out: copies: the dossier names no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
