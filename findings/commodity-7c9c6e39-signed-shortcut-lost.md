---
id: commodity-7c9c6e39-signed-shortcut-lost
format: 2
title: THING NFT holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder keeps direct transfers and approvals.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  name: Commodity
  code: verified
  code_url: https://etherscan.io/address/0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ffca049b6d8fd3ef9b21bb96389c09a003e693c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to transfer and approve by direct calls, not signed meta-transactions, once their accounts
  take real code.
evidence_level: source
checks:
- id: name
  call: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  fn: name()(string)
  is: THING
  says: the token's name is THING
  for:
  - what
- id: recover
  source: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  file: Commodity.sol
  lines:
  - 376
  - 384
  has: ecrecover(
  says: verify requires that ecrecover of the meta-transaction hash equals the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  file: Commodity.sol
  line: 342
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on this contract with the named user appended as the sender
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  file: Commodity.sol
  lines:
  - 974
  - 987
  has: sender = payable(msg.sender);
  says: the sender is the appended user only for self-calls, otherwise the direct caller
  for:
  - action
  - evidence-2
  - what
- id: transfer
  source: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  file: Commodity.sol
  lines:
  - 2090
  - 2104
  has: _ownsTokenAmount(_msgSender(), _id)
  says: safeTransferFrom lets the caller who owns the token transfer it, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval
  source: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  file: Commodity.sol
  line: 1379
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll approves for the caller, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7c9c6e39, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Commodity (THING NFTs): the relayed call runs only when ECDSA recovers the named user (no ERC-1271);
    direct transfers and approvals stay open, not paused. 1,222 tokens held by users. LOW to INFORMATIONAL PQ-19.
    Refuter agrees; no corrections. Not settled here: anything outside the signed path.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "22d84cd3656896db1a5315eafb52dbbf9f2d35923c982ae19bd1c88856caf2e4"
related: []
---

## What happens

This THING NFT contract runs a call relayed by anyone when an ECDSA signature recovers to the user named in it. A holder whose account takes real code loses that relayed path; direct transfers and approvals keep working, and an EIP-7702 delegation still signs.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e#code) runs the call only if ecrecover returns the named user; it has no ERC-1271 path.
- [safeTransferFrom and setApprovalForAll](https://etherscan.io/address/0x7c9c6e39e6d1d539acc2ec1de5cc4ab30c6bfe0e#code) act for the direct caller too; the contract is not paused.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 315-347) builds the EIP-712 hash of (nonce, userAddress, functionSignature), and verify (lines 369-386) requires userAddress != 0 and ecrecover(...) == userAddress. It then increments the nonce and calls address(this) with functionSignature followed by userAddress (line 342). ContextMixin.msgSender (lines 974-987) takes the last 20 bytes of calldata as the sender when the caller is the contract itself, else msg.sender; ERC721Tradable overrides _msgSender with it (line 1968). So every relayed function (safeTransferFrom, setApprovalForAll, approve, and the owner's functions) is also callable directly by the user, with msg.sender as the sender. Guards on the signed path: only the nonce and the signer check; relayed transfers are under whenNotPaused (line 1853), and paused() is false at the block. pause/unpause are owner-only (lines 1803-1809); the owner 0x1ffc...693c is an account without code with nonce 155. ecrecover is the Solidity builtin, which forwards all gas, so no fixed gas amount breaks under EIP-8151 by itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: verify has none, and the runtime code holds no 0x1626ba7e selector.
- Ruled out: a rated finding (signature-rechecked or fixed-gas-recovery): the signature is checked in the same call that uses it, and ecrecover forwards all gas.
- Ruled out: a closed path: paused() is false at the block, and the owner who can pause is a live account without code (nonce 155); the meta-transaction entry point itself has no pause guard.
- Ruled out: the contract holding value: 0 ETH at the block; the 1,222 minted tokens are held by accounts (ownerOf(2) is 0x1a34...bb21), not by the contract.
- Ruled out: use of the signed path: getNonce is 0 for the owner and for the mint address; other users' use was not read (it needs logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
