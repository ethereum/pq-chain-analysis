---
id: midnightrunner-321b125c-signed-shortcut-lost
format: 2
title: Midnight Runner Pass holders lose relayed transfers if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  name: MidnightRunner
  code: verified
  code_url: https://etherscan.io/address/0x321b125cf85b0e9fbcf6554a71adb10d8138388a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders to approve and transfer by direct calls once their accounts take real code; relayed signed
  calls stop.
evidence_level: source
checks:
- id: recover
  source: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 99
  has: ecrecover(
  says: verify() requires the recovered ECDSA signer to equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
- id: relay-sender
  source: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  file: contracts/GeneticChain721.sol
  lines:
  - 334
  - 338
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user in a relayed call, else the direct caller
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  file: contracts/geneticchain/ERC721SequentialB.sol
  line: 153
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder as caller
  for:
  - action
  - evidence-2
  - what
- id: transfer-direct
  source: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  file: contracts/geneticchain/ERC721SequentialB.sol
  line: 192
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved operator as caller
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  fn: totalSupply()(uint256)
  is: '568'
  says: 568 passes exist, held by their owners
  for:
  - whose
- id: locked
  call: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  fn: isLocked()(bool)
  is: 'true'
  says: the contract is locked, so minting is closed
  for:
  - notes
- id: owner
  call: '0x321b125cf85b0e9fbcf6554a71adb10d8138388a'
  fn: owner()(address)
  is: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
  is: 236
  says: the owner is a live account that sends transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-321b125c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Midnight Runner Pass NFT: executeMetaTransaction relays a holder''s approve or transfer only when
    ecrecover returns the named user (lines 89-105), no ERC-1271; direct approve, setApprovalForAll, transferFrom
    and safeTransferFrom accept the holder as caller. A holder whose account takes real code loses only the relayed
    path: PQ-19, INFORMATIONAL. isLocked closes only minting, which never went through the relay; the relay stays
    open at the block. Refuter agreed on every part. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: meta-transaction verify() requires ecrecover == user, then calls itself with the user appended; approve and transferFrom accept the holder directly; the lock closes only minting"
  claims: "ba2a924ad5753bbde888d0e549608cced980b7f07aab7d40dd8efcbbcc63a99e"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() requires the recovered ECDSA signer to equal the named user (NativeMetaTransaction.sol:97-99) and the relayed self-call appends the user's address for _msgSender (61-63; GeneticChain721.sol:334-338); approve and transferFrom authorize _msgSender, so the holder's direct calls keep working (ERC721SequentialB.sol:153, 192); 568 passes exist, minting is locked and the owner is a live account (nonce 236)"
  claims: "ba2a924ad5753bbde888d0e549608cced980b7f07aab7d40dd8efcbbcc63a99e"
related: []
---

## What happens

Midnight Runner Pass is an NFT whose holders approve and transfer by direct calls, or by a relayed call they sign with ECDSA. A holder whose account takes real code can no longer use the relayed call; direct calls still work, and an EIP-7702 delegation keeps the relayed call working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x321b125cf85b0e9fbcf6554a71adb10d8138388a#code) runs a call as the user only if ecrecover returns that user.
- [transferFrom and approve](https://etherscan.io/address/0x321b125cf85b0e9fbcf6554a71adb10d8138388a#code) accept the direct caller as the holder, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, requires verify() (lines 89-105: signer == ecrecover of the EIP-712 hash, no ERC-1271), increments the nonce and calls the contract itself with the user's address appended. _msgSender (GeneticChain721.sol, lines 334-338) returns ContextMixin.msgSender, which reads that appended address when msg.sender is the contract itself, else msg.sender. approve, setApprovalForAll, transferFrom and safeTransferFrom (ERC721SequentialB.sol, lines 148-218) authorise _msgSender, so the same acts are open to the holder's direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that holder only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify has none (lines 89-105).
- Ruled out: mint by relay: mint checks msg.sender (ownsPass, line 129), not _msgSender, and the contract is locked at the block (isLocked true), so minting is closed anyway and unaffected by the relay.
- Ruled out: anything breaking with nobody migrating: the recovery forwards all gas, and the scan lists no replay that fails.
- Ruled out: the owner's functions: owner() is an account without code (nonce 236) and calls onlyOwner directly or by relay; it is one more user of the same shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
