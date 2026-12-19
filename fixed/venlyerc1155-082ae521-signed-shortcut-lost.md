---
id: venlyerc1155-082ae521-signed-shortcut-lost
format: 2
title: Relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose only relayed calls; they still call the token directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  name: VenlyERC1155
  code: verified
  code_url: https://etherscan.io/address/0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c#code
  copies: 3
  family: a1afb096287901a6d47802255eaaab8e
  upgradeable: 'no'
  admin: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to call the token directly, not through a relayer, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  file: VenlyERC1155.sol
  lines:
  - 819
  - 820
  has: ecrecover(
  says: verify compares the named holder with the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  file: VenlyERC1155.sol
  lines:
  - 766
  - 783
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction runs the signed call only after verify accepts the holder's signature
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  file: VenlyERC1155.sol
  line: 1259
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: safeTransferFrom lets the holder itself move its tokens by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  file: VenlyERC1155.sol
  line: 1232
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own approval by a direct call
  for:
  - action
  - what
- id: domain
  call: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x38cbaa5cb431cb12d3ec89cabfada0762b14f9c3916aa96304d68533bbf8d3b7'
  says: the signing domain is set at the block, so signed calls can verify
  for:
  - what
- id: nopause
  selector: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: nopaused
  selector: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  fn: paused()(bool)
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: no1271
  selector: '0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-082ae521, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VenlyERC1155 token: executeMetaTransaction checks signatures with ECDSA only, no ERC-1271; a holder
    whose account takes real code loses the relayed path and keeps direct safeTransferFrom and setApprovalForAll.
    INFORMATIONAL PQ-19; live (no pause). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (754-788) relays only after ecrecover matches userAddress (819-820), no pause/1271; safeTransferFrom (1259) and setApprovalForAll (1232) stay open directly"
  claims: "2e038278128e39a9585db4ea87e7bb570552f2a711cc8940b8797f40ec38ac15"
related: []
---

## What happens

This ERC-1155 token runs a call for a holder through a relayer when the holder signs it with ECDSA. No pause or window guards that path, so it is live. A holder whose account takes real code loses it; transfers and approvals stay open by a direct call, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c#code) accepts the call only if ECDSA recovers the named holder.
- [safeTransferFrom](https://etherscan.io/address/0x082ae5217dcce652bd0e79ddeaaf59e28afcd96c#code) also lets the holder move its tokens by calling directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 754-788) builds a MetaTransaction with the holder's nonce, requires verify (lines 810-827), which compares the named userAddress with ecrecover of the EIP-712 hash, then calls this contract with the holder's address appended. ContextMixin.msgSender (line 1514) reads that appended address when the caller is the contract itself, so every function that uses _msgSender acts for the holder. The same functions take a direct call: safeTransferFrom requires from == _msgSender() or approval (line 1259), setApprovalForAll sets the caller's approval (lines 1229-1233). The only guards on the relayed path are a non-zero signer and the per-holder nonce; the domain separator is set at the block, and the code has no pause.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: verify has none and the selector 0x1626ba7e is absent from the code.
- Ruled out: a pause or end of the relayed path: the code has no pause() or paused() selector, and getDomainSeperator is set at the block.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards all gas.
- Ruled out: a rechecked signature: the signature is checked in the same call that uses it, with a nonce the holder consumes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
