---
id: ctrlenter-8d45cc2b-fixed-signer
format: 2
title: A piece holder's invites stop working once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a holder with real code; the invitee sends and loses the mint, so it calls that wallet first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  name: CtrlEnter
  code: verified
  code_url: https://etherscan.io/address/0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to have their invitees mint before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: verify
  source: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  file: src/CtrlEnter.sol
  line: 230
  has: address sender = _verifyInvite(
  says: mint checks the invite of the social parent piece
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  file: src/CtrlEnter.sol
  line: 404
  has: signer = digest.recover(signature);
  says: the invite signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: holder
  source: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  file: src/CtrlEnter.sol
  line: 406
  has: require(_ownerOf(tokenId) == signer, "signer not holder");
  says: the recovered address must be the holder of the parent piece
  for:
  - action
  - evidence-1
  - justification
  - what
- id: minter
  source: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  file: src/CtrlEnter.sol
  line: 261
  has: _safeMint(msg.sender, tokenId);
  says: the new piece goes to whoever sends the mint
  for:
  - what
- id: recipient
  source: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  file: src/CtrlEnter.sol
  lines:
  - 390
  - 392
  has: require(msg.sender == recipient, "wrong recipient");
  says: an invite that names a recipient must be sent by that recipient
  for:
  - what
- id: soulbound
  source: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  file: src/CtrlEnter.sol
  line: 361
  has: require(from == address(0), "soulbound");
  says: every token transition other than a mint reverts, so a holder never changes
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
- id: next
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: nextTokenId()(uint256)
  is: 5
  says: pieces 1 to 4 exist
  for:
  - evidence-3
- id: own1
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x6df88ae5a804e2ce3a720c56c5d02cea65ca332a'
  says: holder of piece 1
  for:
  - evidence-3
- id: own2
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x6df88ae5a804e2ce3a720c56c5d02cea65ca332a'
  says: holder of piece 2, the same account
  for:
  - evidence-3
- id: own3
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: ownerOf(uint256)(address)
  args:
  - 3
  is: '0x73d4e8632ba37cc9bf9de5045e3e8834f78efa85'
  says: holder of piece 3
  for:
  - evidence-3
- id: own4
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: ownerOf(uint256)(address)
  args:
  - 4
  is: '0x625d6405dcac9c82f4b681a131d9182115448f75'
  says: holder of piece 4
  for:
  - evidence-3
- id: slots1
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: slotsRemaining(uint256)(uint8)
  args:
  - 1
  is: 1
  says: piece 1 has 1 unused slot
  for:
  - evidence-3
- id: slots2
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: slotsRemaining(uint256)(uint8)
  args:
  - 2
  is: 2
  says: piece 2 has 2 unused slots
  for:
  - evidence-3
- id: slots3
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: slotsRemaining(uint256)(uint8)
  args:
  - 3
  is: 3
  says: piece 3 has 3 unused slots
  for:
  - evidence-3
- id: slots4
  call: '0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3'
  fn: slotsRemaining(uint256)(uint8)
  args:
  - 4
  is: 3
  says: piece 4 has 3 unused slots
  for:
  - evidence-3
- id: deleg
  code: '0x73d4e8632ba37cc9bf9de5045e3e8834f78efa85'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the holder of piece 3 holds an EIP-7702 delegation, which still recovers
  for:
  - action
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d45cc2b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-196, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agreed; the card check rejected unfixed third-party (class false): the holder, the signer,
    loses its unused invites and cannot send the invitee''s mint (minter, recipient checks), so under the 15:00
    ruling it is no-vouch. I set unfixed: no-vouch and rewrote the mechanism sentence. Corrected by reader-196'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holder must be signer (CtrlEnter.sol:404-406), piece goes to msg.sender (261) who must be the named recipient (390-392), soulbound (361): the holder cannot send the invitee's mint"
  claims: "e99a6eb2a0ab198a859e919ab010f688670e81744f4fafc61782f2f850ee2326"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the invitee sends the call and loses the mint when the holder's signature fails, so it calls the holder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The invitee sends the call and loses the mint if the holder's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "bbaa3ae07a721175bd982896b0ab788d61d4c0165afdd96aee5eb5b9fee449d7"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, holder and minter show the invitee sends the mint and loses it when the holder's signature fails, so it calls that wallet first: covered"
  claims: "bbaa3ae07a721175bd982896b0ab788d61d4c0165afdd96aee5eb5b9fee449d7"
related: []
---

## What happens

A piece's holder signs invites here, and mint recovers the signature and requires it to come from the holder. Pieces never move. The invitee sends the call and loses the mint if that signature fails, so it can call the holder's wallet first, which vouches.

## Evidence

- [mint](https://etherscan.io/address/0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3#code) recovers the invite with ECDSA and requires the parent piece's holder as signer; it never asks ERC-1271.
- [Pieces](https://etherscan.io/address/0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3#code) are soulbound: every transfer reverts, so a piece's holder never changes.
- 4 [pieces](https://etherscan.io/address/0x8d45cc2b43fe5ae4c206308de7d8c01ccbecdea3#code) exist, held by three accounts, with 9 invite slots unused.

## Reviewer notes

### Mechanism

mint (lines 213-272) calls _verifyInvite (lines 380-410) for the social parent piece. It builds the EIP-712 digest of the invite (token, slot, nonce, expiration, recipient), recovers it with OpenZeppelin ECDSA.recover (line 404), which reverts when the precompile returns no address (ECDSA.sol lines 191-192), and requires _ownerOf(tokenId) == signer (line 406). The minted piece goes to msg.sender (line 261), who must be the named recipient when one is set (lines 390-392), so the invitee sends the transaction and pays the fee. _update (lines 357-362) reverts any transition other than a mint, so a piece's holder can never be replaced, and nothing else sets it. Under EIP-8151 a holder whose account takes real code no longer recovers, so its remaining invite slots cannot be used by anyone else. The invitee sends the call and loses the mint when the holder's signature fails, so it can call the holder's wallet first, whose code vouches. The holder, who loses its unused invites, cannot send the invitee's mint: the new piece goes to the sender, and an invite that names a recipient must be sent by it. The contract is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: _verifyInvite has none, and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a direct path: burnSlot (lines 277-284) lets the holder consume a slot by a direct call, but only burns it; a holder that sends mint itself gets the new piece, which it cannot pass on.
- Ruled out: an empty answer taken as a match: ECDSA.recover reverts on address(0), and _ownerOf of an existing parent is never zero (lines 226, 191-192).
- Ruled out: key state at the block: holders 0x6df88ae5a804e2ce3a720c56c5d02cea65ca332a (tokens 1 and 2, also the deployer) and 0x625d6405dcac9c82f4b681a131d9182115448f75 have no code; 0x73d4e8632ba37cc9bf9de5045e3e8834f78efa85 holds an EIP-7702 delegation, which still recovers.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
