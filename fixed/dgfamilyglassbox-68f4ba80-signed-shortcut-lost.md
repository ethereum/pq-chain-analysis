---
id: dgfamilyglassbox-68f4ba80-signed-shortcut-lost
format: 2
title: DGFamily Glass box holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; direct calls still move and approve
  boxes.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  name: DGFamilyGlassBox
  code: verified
  code_url: https://etherscan.io/address/0x68f4ba8018216542ac2ab8125166be66304dd71c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcec4d1b45c728d0a9da2d7861222552ccec4a474'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 130
impact: liveness
action: Tell holders that move their accounts to real code to call transfer, approve and reveal functions directly.
evidence_level: source
checks:
- id: exec
  source: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  file: contracts/biconomy/EIP712MetaTransaction.sol
  lines:
  - 69
  - 77
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction verifies the user's signature and then calls the contract with the user's address
    appended
  for:
  - evidence-1
  - what
- id: verify
  source: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  file: contracts/biconomy/EIP712MetaTransaction.sol
  lines:
  - 115
  - 122
  has: return signer == user;
  says: verify accepts the request only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  file: contracts/biconomy/EIP712MetaTransaction.sol
  lines:
  - 125
  - 139
  has: sender = msg.sender;
  says: msgSender is the appended user for a relayed call and the caller for a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  file: contracts/dgFamily/DGFamilyGlassBox.sol
  lines:
  - 303
  - 307
  has: _isApprovedOrOwner(msgSender(), tokenId)
  says: transferFrom authorises msgSender, so it works directly or relayed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  file: contracts/dgFamily/DGFamilyGlassBox.sol
  lines:
  - 345
  - 350
  has: msgSender() == tokenOwner
  says: approve authorises msgSender, so it works directly or relayed
  for:
  - action
  - evidence-2
  - what
- id: reveal
  source: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  file: contracts/dgFamily/DGFamilyGlassBox.sol
  lines:
  - 408
  - 413
  has: require(revealPhaseStarted, "REVEAL_PHASE_NOT_INITIATED");
  says: revealBox authorises msgSender and needs the reveal phase to have started
  for:
  - evidence-2
  - what
- id: mint
  source: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  file: contracts/dgFamily/DGFamilyGlassBox.sol
  lines:
  - 251
  - 255
  has: _safeMint(destination, tokenIndex);
  says: boxes are minted to buyers' addresses, so the tokens are the users'
  for:
  - whose
- id: supply
  call: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  fn: totalSupply()(uint256)
  is: '4935'
  says: 4,935 glass boxes have been minted, the maximum
  for:
  - what
  - whose
- id: phase
  call: '0x68f4ba8018216542ac2ab8125166be66304dd71c'
  fn: revealPhaseStarted()(bool)
  is: 'false'
  says: the reveal phase has not started at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-68f4ba80, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DGFamilyGlassBox: executeMetaTransaction accepts only the holder''s ECDSA signature; direct transferFrom,
    approve and revealBox stay open; INFORMATIONAL PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify accepts only when ecrecover returns the named user; transferFrom, approve and revealBox authorise msgSender, the caller on a direct call"
  claims: "8e20c544effe466faa2520c622a5a6fbcc6271f41284b49e30a18bdbbc4ef587"
related: []
---

## What happens

This collection of 4,935 glass box NFTs lets a holder transfer, approve or reveal a box directly or by a relayed call signed with ECDSA. A holder whose account takes real code loses the relayed call and keeps direct calls; an EIP-7702 delegation keeps both. The reveal phase has not started.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x68f4ba8018216542ac2ab8125166be66304dd71c#code) runs a call for a user only when ecrecover of the signed request returns that user.
- [msgSender](https://etherscan.io/address/0x68f4ba8018216542ac2ab8125166be66304dd71c#code) is the caller for a direct call, so transferFrom, approve and revealBox also work without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (EIP712MetaTransaction.sol, lines 52-86) builds the EIP-712 hash of (nonce, userAddress, functionSignature), and verify (lines 108-123) requires ecrecover to return userAddress. It then calls itself with userAddress appended; msgSender (lines 125-140) reads that address when the caller is the contract itself, else returns msg.sender. transferFrom, safeTransferFrom, approve and revealBox (DGFamilyGlassBox.sol) authorise msgSender(), so each is open both directly and by the relayed signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so only the relayed path stops for that holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify (lines 108-123) uses ecrecover only, so nothing asks the account itself.
- Ruled out: a lock: every act reachable by signature is also reachable by a direct call from the holder (msgSender returns msg.sender for any caller other than the contract).
- Ruled out: generate (system wallets and owner): totalSupply is 4,935, equal to MAX_PUBLIC_SUPPLY, so minting is closed and a system wallet losing its relayed path loses nothing.
- Ruled out: a rated issue: the code passes all gas to the precompile (Solidity ecrecover), there is no fixed gas amount, and the dossier lists no replays; no signature is held by another party and checked later.
- Ruled out: setApprovalForAll uses OpenZeppelin _msgSender (msg.sender), so it is open only by a direct call and is not a signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
