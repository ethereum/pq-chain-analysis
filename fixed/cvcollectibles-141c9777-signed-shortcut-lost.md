---
id: cvcollectibles-141c9777-signed-shortcut-lost
format: 2
title: Relayed signed calls stop for ExtinctEggs Vox users with real-code accounts
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code, and the direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  name: cvCollectibles
  code: verified
  code_url: https://etherscan.io/address/0x141c9777f9162d1424468fc0f58cbe4935a8687a#code
  copies: 35
  family: 4afdb87a34e953a440449c3c76f01746
  upgradeable: 'no'
  admin: '0x263108604e0c9e1f6cdcf698e160cd563635a328'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transfers and approvals directly from an account that has real code instead of through a relayer.
evidence_level: source
checks:
- id: ecdsa
  source: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  file: cvCollectibles.sol
  lines:
  - 1389
  - 1391
  has: ecrecover(
  says: verify() returns true only when ecrecover of the signed message equals the named user
  for:
  - evidence-1
  - justification
  - what
- id: verify-call
  source: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  file: cvCollectibles.sol
  lines:
  - 1338
  - 1341
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature of the user it acts for
  for:
  - evidence-1
- id: relay
  source: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  file: cvCollectibles.sol
  lines:
  - 1353
  - 1355
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  file: cvCollectibles.sol
  lines:
  - 1192
  - 1204
  has: sender = payable(msg.sender);
  says: outside a relayed self-call the acting user is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  file: cvCollectibles.sol
  line: 855
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: a holder transfers its own tokens by calling safeTransferFrom directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval
  source: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  file: cvCollectibles.sol
  line: 828
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the direct caller's approval
  for:
  - action
  - evidence-2
- id: name
  call: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  fn: name()(string)
  is: ExtinctEggs Vox
  says: the collection's name at the block
  for:
  - what
- id: minted
  storage: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  slot: '0x9'
  is: 0
  says: 'the token counter is 0: no token has been minted'
  for:
  - what
- id: owner
  call: '0x141c9777f9162d1424468fc0f58cbe4935a8687a'
  fn: owner()(address)
  is: '0x263108604e0c9e1f6cdcf698e160cd563635a328'
  says: the owner who can mint
  for:
  - notes
- id: owner-eoa
  code: '0x263108604e0c9e1f6cdcf698e160cd563635a328'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x263108604e0c9e1f6cdcf698e160cd563635a328'
  min: 781
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-141c9777, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ExtinctEggs Vox (CVCollectibles): relayed calls accept only the user''s ECDSA signature, no ERC-1271
    path; transfers, approvals and minting work directly. No token minted yet, but the live owner can mint. A migration
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed. Reader''s correction before
    the refuter: confirmed with whose empty, so it stays a candidate with whose open. 34 copies not read.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "05be1caf159e2ea91656e1e098b61467e18d2cf037aad5b2fa6975f39b0627be"
related: []
---

## What happens

This ExtinctEggs Vox collection runs a call for a user when a relayer brings that user's ECDSA signature. A user whose account takes real code loses this relayed path but can still call directly; an EIP-7702 delegation keeps working. No token has been minted yet.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x141c9777f9162d1424468fc0f58cbe4935a8687a#code) runs the call only if ecrecover returns the named user.
- [safeTransferFrom and setApprovalForAll](https://etherscan.io/address/0x141c9777f9162d1424468fc0f58cbe4935a8687a#code) act for the direct caller with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1325-1358) builds a MetaTransaction with the user's nonce, requires verify(), which (lines 1381-1395) compares userAddress with ecrecover of the EIP-712 hash, then self-calls with the user's address appended. msgSender() (lines 1187-1206) takes that appended address on a self-call and msg.sender otherwise, and _msgSender is overridden to use it, so every ERC-1155 function (safeTransferFrom, safeBatchTransferFrom, setApprovalForAll) and the owner functions (mint, setURI, transferOwnership) act for the direct caller as well. Under EIP-8151 ecrecover returns nothing for a user with real code, so verify() fails for it; the same act stays open by a direct call. At the block the owner is an account with no code and nonce 781, and the token counter (slot 9, read after slot 7 = owner, slot 8 = creator, slot 10 = name) is 0, so nothing has been minted; the owner can still mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: an ERC-1271 path: verify() (lines 1381-1395) uses ecrecover only, so a user with real code is not asked another way; this does not remove the notice because the direct call stays open.
- Ruled out: a fixed gas amount: the runtime bytecode calls the precompile with all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a closed path: nothing has been minted (counter 0), but the owner is an account with no code that has sent 781 transactions and can mint through mint() (lines 1436-1444), so the path can open again.
- Ruled out: copies: 34 other addresses run this code; their state was not read here.
- Ruled out: activity: the dossier's row says 7 transactions in 90 days while its use section says none; neither is written on the card.

### Questions

- Whose money is at stake? No token is minted yet and the contract holds nothing; no check backs whose.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
