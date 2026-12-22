---
id: csnft1155-560263af-signed-shortcut-lost
format: 2
title: CSNFT1155 holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost; holders still transfer and approve by calling the token directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x560263afa604bdda3613c424288c951614ba764d'
  name: CSNFT1155
  code: verified
  code_url: https://etherscan.io/address/0x560263afa604bdda3613c424288c951614ba764d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc8bec64383ccab72862e2c00e8e1c272a42d5cb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders who use relayed calls to send transfers and approvals directly before their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x560263afa604bdda3613c424288c951614ba764d'
  file: CSNFT1155.sol
  lines:
  - 1396
  - 1398
  has: signer ==
  says: verify() accepts only when ecrecover of the typed hash equals the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x560263afa604bdda3613c424288c951614ba764d'
  file: CSNFT1155.sol
  lines:
  - 1359
  - 1361
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction calls the contract itself with the signer's address appended, so the call runs as
    that user
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x560263afa604bdda3613c424288c951614ba764d'
  file: CSNFT1155.sol
  lines:
  - 1189
  - 1201
  has: sender = payable(msg.sender);
  says: the sender is msg.sender unless the call comes from the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x560263afa604bdda3613c424288c951614ba764d'
  file: CSNFT1155.sol
  lines:
  - 2052
  - 2053
  has: return ContextMixin.msgSender();
  says: _msgSender, used by every gated function, is that relay-aware sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x560263afa604bdda3613c424288c951614ba764d'
  file: CSNFT1155.sol
  lines:
  - 1574
  - 1580
  has: whenNotPaused onlyApproved(from)
  says: safeTransferFrom moves a holder's own tokens when the holder or its approved operator calls
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: paused
  call: '0x560263afa604bdda3613c424288c951614ba764d'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: no1271
  bytecode: '0x560263afa604bdda3613c424288c951614ba764d'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - notes
- id: no1271legacy
  bytecode: '0x560263afa604bdda3613c424288c951614ba764d'
  has: 6320c13b0b
  absent: true
  says: the code never pushes the legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-560263af, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4990f973de47ab998976e246c7ee1656506dff3221d64b1f307ea2d26d3d1408"
related: []
---

## What happens

This ERC-1155 token runs a call for a holder through a relayer when the holder's ECDSA signature recovers to the address named in the call. It is not paused, so the relayed path is open. A holder whose account takes real code loses it and still calls directly; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x560263afa604bdda3613c424288c951614ba764d#code) compares the ECDSA signer with the user named in the call, then runs the call as that user.
- [safeTransferFrom](https://etherscan.io/address/0x560263afa604bdda3613c424288c951614ba764d#code) accepts a holder's own direct call, since the sender is msg.sender unless the call comes from the relay.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1330-1366) builds the typed hash of (nonce, from, functionSignature), requires verify() to return true, bumps the nonce and calls itself with the user's address appended. verify (lines 1388-1406) compares userAddress with ecrecover of the typed hash; there is no ERC-1271 branch. _msgSender (line 2052) uses ContextMixin.msgSender (lines 1188-1204), which reads the appended address only when msg.sender is the contract itself and otherwise returns msg.sender. So every function gated on _msgSender (safeTransferFrom and safeBatchTransferFrom through onlyApproved, setApprovalForAll, burn, mint and the creator functions) is open to the holder's own direct call. The recovery uses Solidity's ecrecover, which forwards all gas, so no fixed gas amount breaks under the change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no PUSH4 of 0x1626ba7e or 0x20c13b0b (bytecode checks no1271, no1271legacy).
- Ruled out: a pause closing the path: paused() is false at the block (check paused); the owner 0xbc8bec64383ccab72862e2c00e8e1c272a42d5cb could pause it later.
- Ruled out: a breakage with nobody migrating: ecrecover is the Solidity builtin with all gas forwarded, and the dossier lists no replays for this code.
- Ruled out: the code read at the block hashes to the dossier's code hash 0xff9c7aad...5319.
- Ruled out: when the relayed path was last used was not read; the latest call before the block (2026-10-22) emitted ApprovalForAll and no MetaTransactionExecuted log in blocks 26,249,514 to 26,251,513.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
