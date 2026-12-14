---
id: aircraftinsignia-3cde234d-signed-shortcut-lost
format: 2
title: Aircraft Insignia NFT holders whose accounts take real code lose relayed calls
status: candidate
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder whose account takes real code; direct calls still move its NFTs.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  name: AircraftInsignia
  code: verified
  code_url: https://etherscan.io/address/0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b#code
  copies: 2
  family: 0311731c0471fa64bab928ec4f55061c
  upgradeable: 'no'
  admin: '0xc2dc4e13f22c07c747bc070ebc16d3da3cdf24eb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call transfers and approvals directly, not through signed relayed calls, once their accounts
  take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  file: contracts/AircraftInsignia.sol
  lines:
  - 1545
  - 1553
  has: signer ==
  says: verify() accepts the call only if ecrecover returns the user named in it
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  file: contracts/AircraftInsignia.sol
  lines:
  - 1510
  - 1511
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the signed call and the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  file: contracts/AircraftInsignia.sol
  line: 1358
  has: if (msg.sender == address(this)) {
  says: when the contract calls itself, the appended address is taken as the caller
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  file: contracts/AircraftInsignia.sol
  line: 660
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token for its owner or an approved caller, including a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve
  source: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  file: contracts/AircraftInsignia.sol
  line: 640
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records an approval for whoever calls it directly
  for:
  - action
  - what
- id: supply
  call: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  fn: totalSupply()(uint256)
  is: '135'
  says: 135 tokens exist
  for:
  - whose
- id: notpaused
  call: '0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b'
  fn: paused()(bool)
  is: 'false'
  says: the paused flag, which gates only mint, is off
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cde234d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: NFT meta-transaction relay is ECDSA-only (no ERC-1271), direct transfer
    and approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "be158ee4e8d6fbc15c4d3a7973b8c360cccf5930ed24acc5eb6c75a88f99b41f"
related: []
---

## What happens

This NFT collection runs any of its functions for a holder who signs the call with ECDSA; a relayer submits it. Nothing pauses that path. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and direct calls still transfer and approve.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b#code) accepts a call only if ECDSA recovers the user it names, then runs it as that user.
- [transferFrom and safeTransferFrom](https://etherscan.io/address/0x3cde234dc3afcf3d5db9354c9a44d06f863a0c4b#code) also accept the owner's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1482-1516) builds the EIP-712 hash of (nonce, from, functionSignature), requires verify() to return true, which compares userAddress with ecrecover of that hash (lines 1538-1556), bumps the nonce, and calls address(this) with the user's address appended. _msgSender (line 1724, via ContextMixin lines 1353-1372) reads the appended address when the caller is the contract itself, else msg.sender. So transferFrom, safeTransferFrom, approve and setApprovalForAll (lines 613-686) act for the signer by relay and for the owner by a direct call. mint() needs msg.value equal to basePrice and the relayed self-call sends no value, so minting is direct only. No ERC-1271 path. At the block, paused is false (it gates only mint), 135 tokens exist out of 380, the owner is an account without code with nonce 33.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verify() compares only the ecrecover result (lines 1538-1556), and isValidSignature does not appear in the source.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (Solidity ecrecover forwards all gas), and no other party holds a signature it already acted on; a relayer that holds an unsubmitted call can be bypassed by the holder's direct call.
- Ruled out: a proxy or a copy in use here: the code hash read at the block matches the dossier's, and the address is not a proxy (the tool read upgradeable no).

### Questions

- When was executeMetaTransaction last used at this address? The MetaTransactionExecuted logs were not read beyond a narrow window, so the card says the path is open but not whether anyone still relays through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
