---
id: cryptocardsclub-dbbd7bb1-signed-shortcut-lost
format: 2
title: CryptoCards Club holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost; holders still transfer and approve by calling the token directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  name: CryptoCardsClub
  code: verified
  code_url: https://etherscan.io/address/0xdbbd7bb1e34588597162055a47012e52f561b4c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7e0c211fb088e42aa9fd936b0a9c52985fbd273'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders who use relayed calls to send transfers and approvals directly before their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer ==
  says: verify() accepts only when ecrecover of the typed hash equals the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: function executeMetaTransaction(
  says: executeMetaTransaction is public with no modifier
  for:
  - what
- id: relay
  source: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signer's address appended, so the call runs as that user
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: the sender is msg.sender unless the call comes from the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  file: contracts/ERC1155Tradable.sol
  line: 216
  has: return ContextMixin.msgSender();
  says: _msgSender, used by the transfer and approval functions, is that relay-aware sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  lines:
  - 124
  - 126
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: safeTransferFrom moves a holder's tokens when the holder or its approved operator calls
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  lines:
  - 103
  - 104
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll sets the caller's own approval
  for:
  - action
- id: nopause
  selector: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  fn: paused()
  absent: true
  says: the contract has no paused() function
  for:
  - what
- id: no1271
  bytecode: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - notes
- id: no1271legacy
  bytecode: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  has: 6320c13b0b
  absent: true
  says: the code never pushes the legacy ERC-1271 selector
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: bal1
  call: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  - 1
  is: '0'
  says: the contract holds none of its own token id 1
  for:
  - notes
- id: bal2
  call: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  - 2
  is: '0'
  says: the contract holds none of its own token id 2
  for:
  - notes
- id: bal3
  call: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  - 3
  is: '0'
  says: the contract holds none of its own token id 3
  for:
  - notes
- id: bal4
  call: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  - 4
  is: '0'
  says: the contract holds none of its own token id 4
  for:
  - notes
- id: bal5
  call: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  - 5
  is: '0'
  says: the contract holds none of its own token id 5
  for:
  - notes
- id: owner
  call: '0xdbbd7bb1e34588597162055a47012e52f561b4c8'
  fn: owner()(address)
  is: '0xb7e0c211fb088e42aa9fd936b0a9c52985fbd273'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0xb7e0c211fb088e42aa9fd936b0a9c52985fbd273'
  is: empty
  says: the owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dbbd7bb1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Crypto Cards Club (ERC-1155): executeMetaTransaction checks only ECDSA, no ERC-1271; a holder whose
    account takes real code loses the relayed call and keeps direct safeTransferFrom and setApprovalForAll. INFORMATIONAL
    PQ-19; live (only a per-user nonce guards it). Refuter agreed. After verify_card I dropped an unbacked sentence
    citing Etherscan''s transfer lists.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() is ECDSA-only (NativeMetaTransaction.sol:97-104), no ERC-1271 or pause in code; ContextMixin returns msg.sender for direct calls, so direct transfer/approval remain; path live"
  claims: "b8ff10ce4bf8f955d9cdd155bd4283d72b7594fa0208aecb62c05bbfa828a617"
related: []
---

## What happens

This ERC-1155 token runs a holder's call through a relayer when the holder's ECDSA signature recovers to the user named in the call; no pause guards this path, so it is open. A holder whose account takes real code loses it and still calls directly; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xdbbd7bb1e34588597162055a47012e52f561b4c8#code) compares the ECDSA signer with the user named in the call, then runs the call as that user.
- [safeTransferFrom](https://etherscan.io/address/0xdbbd7bb1e34588597162055a47012e52f561b4c8#code) accepts a holder's own direct call, since the sender is msg.sender unless the call comes from the relay.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction, lines 33-67) builds the typed hash of (nonce, from, functionSignature), requires verify() to return true, bumps the user's nonce and calls the contract itself with the user's address appended. verify (lines 89-105) compares userAddress with ecrecover of the typed hash; there is no ERC-1271 branch. The path has no pause, window or cap: only the per-user nonce. _msgSender (ERC1155Tradable line 216) uses ContextMixin.msgSender, which reads the appended address only when msg.sender is the contract itself and otherwise returns msg.sender. So safeTransferFrom, safeBatchTransferFrom and setApprovalForAll are open to the holder's own direct call, and the owner's functions to the owner's direct call. The recovery is Solidity's ecrecover with all gas forwarded, so no fixed gas amount breaks under the change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code pushes neither 0x1626ba7e nor 0x20c13b0b (checks no1271, no1271legacy).
- Ruled out: a pause closing the path: the code has no paused() selector and executeMetaTransaction has no guard but the nonce (checks nopause, entry).
- Ruled out: assets held: ETH balance 0 and balanceOf(self) 0 for each of token ids 1 to 5 (checks eth, bal1-bal5).
- Ruled out: a breakage with nobody migrating: ecrecover forwards all gas and the dossier lists no replays for this code.
- Ruled out: the owner 0xb7e0c211fb088e42aa9fd936b0a9c52985fbd273 is an account without code at the block (checks owner, ownercode); its mint and URI functions do not touch the relayed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
