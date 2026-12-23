---
id: firmrelayer-6a0722e5-signed-shortcut-lost
format: 2
title: Firm relayer stops relaying for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A user who moves to real code loses only relayed requests; calling selfRelay directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36'
  name: FirmRelayer
  project: firm
  code: verified
  code_url: https://etherscan.io/address/0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call selfRelay directly, not sign relay requests, once their accounts take real code.
evidence_level: source
checks:
- id: verify
  source: '0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36'
  file: src/metatx/FirmRelayer.sol
  lines:
  - 87
  - 89
  has: return error == ECDSA.RecoverError.NoError && signer == request.from;
  says: verify recovers the request's signer with ECDSA and requires it to be the request's from address
  for:
  - evidence-1
  - justification
  - what
- id: self-relay
  source: '0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36'
  file: src/metatx/FirmRelayer.sol
  lines:
  - 148
  - 149
  has: _execute(msg.sender, calls, assertions);
  says: selfRelay runs the batch for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: append-sender
  source: '0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36'
  file: src/metatx/FirmRelayer.sol
  line: 169
  has: bytes memory payload = abi.encodePacked(call.data, asSender);
  says: each call carries the acting user's address, the same for relay and selfRelay
  for:
  - action
  - evidence-2
- id: author
  source: '0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36'
  file: src/metatx/FirmRelayer.sol
  line: 9
  has: '@author Firm (engineering@firm.org)'
  says: the verified source names Firm as its author
  for:
  - project
  - what
- id: no-1271
  bytecode: '0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36'
  is: '0'
  says: the relayer holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6a0722e5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: FirmRelayer relay checks only the ECDSA signer against request.from (lines 87-89),
    selfRelay runs the same batch directly (148-149). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: firmrelayer-6a0722e5-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "c6a6014f9cd575452c636e7113557728a8de5a2bed110946f85abb52a2c41485"
related: []
---

## What happens

Firm's relayer runs a batch of calls for a user when that user signs the request with ECDSA, or when the user calls selfRelay directly. A user whose account takes real code can no longer sign requests; an EIP-7702 delegation keeps working, and the direct call stays open.

## Evidence

- [verify](https://etherscan.io/address/0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36#code) recovers the signer with ECDSA and requires it to equal the request's from address; it never asks the account itself.
- [selfRelay](https://etherscan.io/address/0x6a0722e5e22d1d03dc3c0d254509a44f69a48d36#code) runs the same batch of calls for the caller, with no signature.

## Reviewer notes

### Mechanism

relay (lines 97-137) calls verify (lines 86-90), which recovers the EIP-712 hash of the request with OpenZeppelin tryRecover and requires the recovered address to equal request.from; on failure it reverts BadSignature. The only other guards are the per-signer nonce (lines 103-106) and a gas check against the calls' stated gas (line 120); there is no pause, owner, role or deadline. It then runs _execute as asSender = request.from, appending that address to each call's data (ERC-2771, line 169). selfRelay (lines 148-152) runs the same _execute with asSender = msg.sender and needs no signature, so a user whose account has real code keeps every act by calling selfRelay or the target directly. Under EIP-8151 the recovery returns nothing for an account with real code, so its relayed requests revert; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: verify only uses tryRecover (lines 86-90), and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: A fixed gas amount for the recovery: OpenZeppelin tryRecover calls ecrecover with all gas, so nothing here breaks with nobody migrating.
- Ruled out: A signature rechecked later: the relayer checks a signature only when relay runs it, and nobody else holds it as a claim.
- Ruled out: Holdings: the address holds 0 ETH at the block; tokens were not listed, so the card claims nothing about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
