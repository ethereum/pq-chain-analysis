---
id: contract-3bd01fcb-signed-shortcut-lost
format: 2
title: Relayed token transfers stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user who moves its own account to real code loses the relayed path; it can still send its
  tokens directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  code: decompiled
  code_url: code/0x869c062e16093e2d7fbfa5c1b488bf06905867b19aae66bd73c6d0ed2aa25969.sol
  copies: 2
  family: 3dba3514fdace6030ba0338bbed30886
  upgradeable: 'no'
  admin: '0xcb6d0fcb0964dae03baf75917639dbeebd84ea35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 314
impact: liveness
action: Accept ERC-1271 signatures from request senders, so a user whose account takes real code can still be relayed.
evidence_level: executed
checks:
- id: real-tx
  tx: '0x0ee633f22bcdbb9c09b834f34912879cc4b6283dc663c178b15e5b551a0673d9'
  to: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  ok: true
  says: a real transaction this contract executed for one of its workers
  for:
  - evidence-1
  - what
- id: worker
  call: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  fn: isWorker(address)(bool)
  args:
  - '0x7319c7bd7f9ee5dba80fc23345229fc9804f7ff2'
  is: true
  says: the sender of that transaction is one of the contract's workers
  for:
  - evidence-1
- id: pulled
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000002e4fadd84676119bccbf918c7cad36216f120c08'
  from: 26435510
  to: 26435510
  count: 2
  has: 000000000000000000000000560d4dcf38276f6af3592e43e5ab152df29db6e1
  says: in that transaction two transfers of the token leave the request's sender for a recipient it names
  for:
  - evidence-1
  - what
- id: allowance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2e4fadd84676119bccbf918c7cad36216f120c08'
  - '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the contract moves the sender's tokens under an unlimited approval it holds
  for:
  - what
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e4fadd84676119bccbf918c7cad36216f120c08'
  is: 58807
  says: the sender's tokens sit in its own account, not in the contract
  for:
  - justification
  - what
- id: real-request
  call: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  data: '0x7496dea5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002600000000000000000000000002e4fadd84676119bccbf918c7cad36216f120c08000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000792c49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afc785a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000560d4dcf38276f6af3592e43e5ab152df29db6e1000000000000000000000000000000000000000000000000000000000002ead9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000e4bce984879d382f55480e1fce482b1301c4cd770000000000000000000000000000000000000000000000000000000000764170000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc78da16187ead23f69ae6dd2276dee64153eeea2ed4e97f366db576323acc5560bd3bec5af9fcd6bb83b5c7eab6ce1702aa5a043fba66c9b3068d658e44d7231b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7319c7bd7f9ee5dba80fc23345229fc9804f7ff2'
  at: 26435509
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the real request passes every check at the state before its transaction
  for:
  - what
- id: other-sender
  call: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  data: '0x7496dea5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000792c49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afc785a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000560d4dcf38276f6af3592e43e5ab152df29db6e1000000000000000000000000000000000000000000000000000000000002ead9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000e4bce984879d382f55480e1fce482b1301c4cd770000000000000000000000000000000000000000000000000000000000764170000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc78da16187ead23f69ae6dd2276dee64153eeea2ed4e97f366db576323acc5560bd3bec5af9fcd6bb83b5c7eab6ce1702aa5a043fba66c9b3068d658e44d7231b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7319c7bd7f9ee5dba80fc23345229fc9804f7ff2'
  at: 26435509
  reverts_with: 'TFR: signature mismatch'
  says: the same request with another sender is refused as a signature mismatch
  for:
  - evidence-2
  - what
- id: nonce-free
  call: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  fn: getNonce(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  at: 26435509
  is: 0
  says: that other sender's nonce is zero, so the nonce check is not what refuses it
  for:
  - evidence-2
  - what
- id: worker-gate
  call: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  data: '0x7496dea5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002600000000000000000000000002e4fadd84676119bccbf918c7cad36216f120c08000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000792c49000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afc785a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000560d4dcf38276f6af3592e43e5ab152df29db6e1000000000000000000000000000000000000000000000000000000000002ead9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000e4bce984879d382f55480e1fce482b1301c4cd770000000000000000000000000000000000000000000000000000000000764170000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc78da16187ead23f69ae6dd2276dee64153eeea2ed4e97f366db576323acc5560bd3bec5af9fcd6bb83b5c7eab6ce1702aa5a043fba66c9b3068d658e44d7231b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  at: 26435509
  reverts_with: 'TRF: Not a worker'
  says: a sender that is not a worker is refused by the main entry
  for:
  - notes
- id: no-1271
  selector: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer's account through ERC-1271
  for:
  - action
  - evidence-2
- id: replay-today
  replay: '0x0ee633f22bcdbb9c09b834f34912879cc4b6283dc663c178b15e5b551a0673d9'
  run: today
  ok: true
  says: the replayed transaction succeeds today
  for:
  - notes
- id: replay-code
  replay: '0x0ee633f22bcdbb9c09b834f34912879cc4b6283dc663c178b15e5b551a0673d9'
  run: eip8151_signer_code
  ok: false
  says: with real code at the sender's account the same transaction reverts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: replay-delegated
  replay: '0x0ee633f22bcdbb9c09b834f34912879cc4b6283dc663c178b15e5b551a0673d9'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at that account still recovers
  for:
  - evidence-3
  - justification
  - what
- id: replay-price
  replay: '0x0ee633f22bcdbb9c09b834f34912879cc4b6283dc663c178b15e5b551a0673d9'
  run: eip8151
  ok: true
  says: the higher recovery price alone does not break it
  for:
  - notes
- id: all-gas
  bytecode: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  has: 6020604051602081039080840390855afa158015
  says: the recovery call forwards all gas to the precompile
  for:
  - notes
- id: direct
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb000000000000000000000000560d4dcf38276f6af3592e43e5ab152df29db6e1000000000000000000000000000000000000000000000000000000000000e5b7'
  from: '0x2e4fadd84676119bccbf918c7cad36216f120c08'
  is: 0x
  says: the sender can move its remaining tokens by calling the token itself
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: domain
  call: '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - changerplus
  - '2'
  - 1
  - '0x3bd01fcbe46ab949e1f70a129831bc1c2937128a'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the signed request is typed to this contract's own domain
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bd01fcb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 14,428-byte code; moved from entry-by-own-signature-only to signed-shortcut-lost (PQ-19).
    The code relays a signed transfer: the request''s EIP-712 digest recovers to the request''s from, and the token
    transfers leave that sender under its allowance. A user whose account takes real code loses only the relayed
    path; it can still transfer the tokens directly, so nothing is locked and nothing breaks at activation. The
    study''s replays pass today and under EIP-8151 and fail only with real code at the signer, and pass with an
    EIP-7702 delegation. The second entry point 0x1f911c10 runs the same checks without the worker gate, so the
    gate is not what closes the path. Refuter rebuilt the digest and agreed. INFORMATIONAL, confirmed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified relay read from bytecode and a decompilation: the request's EIP-712 digest recovers to the request's sender, the tokens leave that sender under its allowance, and no ERC-1271 exists, so an account with real code loses only the relayed path and can still transfer directly. INFORMATIONAL PQ-19."
  claims: "c64f3c71e1d4091fc1340db6d2addefcc4e363baff787e4909966b8501a24e64"
related: []
---

## What happens

The contract executes a user's signed request and pulls that user's tokens to the recipients it names. The signature must recover to the request's sender. An account that takes real code can no longer sign here: its relayed transfers stop, but it still holds its tokens and can send them directly.

## Evidence

- [The transaction](https://etherscan.io/tx/0x0ee633f22bcdbb9c09b834f34912879cc4b6283dc663c178b15e5b551a0673d9) a worker sent: two token transfers leave the request's sender's account for the recipients the request names.
- [The contract](https://etherscan.io/address/0x3bd01fcbe46ab949e1f70a129831bc1c2937128a#code) refuses the same request with another sender and never asks the sender's account for a signature.
- [The same transaction](https://etherscan.io/tx/0x0ee633f22bcdbb9c09b834f34912879cc4b6283dc663c178b15e5b551a0673d9) replayed with real code at the sender's account reverts; with an EIP-7702 delegation it passes.

## Reviewer notes

### Mechanism

The code at this address is not verified (14,428 bytes); it was read from bytecode and a decompilation. Entry 0x7496dea5 takes a request and a signature: the request names a sender, a token, a value, a nonce, a bytes[] of calls and an expiry. It requires the caller to be in the worker mapping (slot 2, 'TRF: Not a worker') and enters the reentrancy guard (slot 5). Both entry points then run the same three helpers: field validation (expiry within 5,400 s, value > 0, data non-empty, each call a token transfer of a positive amount), the nonce check (nonces[from] == nonce, slot 6), and one helper that hashes the request under the EIP-712 domain (the domain answers with name 'changerplus', version '2'; 66 bytes are hashed), recovers the signer with ECDSA (STATICCALL to 0x01 with all gas), requires recovered == request.from ('TFR: signature mismatch'), then calls token.transferFrom(from, to, amount) for each element of data (selector 0xa9059cbb) and sets nonces[from] = nonce + 1. No ERC-1271 call exists (0x1626ba7e absent). A second entry, 0x1f911c10, reaches the same three helpers without the worker gate and without the guard, so the gate is not what closes the path for a sender with code: the recovery is.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount: the recovery call forwards all gas to the precompile (GAS before the STATICCALL), and the replay under EIP-8151 alone passes with 134,025 gas against the transaction's 163,554 limit, so no sender's gas limit fails either.
- Ruled out: A locked balance: the contract holds nothing, and the sender's tokens stay in its own account under an unlimited approval, so it can move them by calling the token itself.
- Ruled out: A stored key: the recovered address is compared with the request's sender, not with a stored, immutable or constant address.
- Ruled out: A replayed request: the transaction consumes the sender's nonce (getNonce went from 0 to 1), and replaying it at its own block reverts with 'TFR: nonce mismatch'.
- Ruled out: An upgrade path: the EIP-1967 implementation slot is empty and there is no upgrade function; the only DELEGATECALL targets this contract itself, so it cannot replace the code.
- Ruled out: The second entry point (0x1f911c10) lets anyone submit a request, so the worker gate is not the only way in; it still requires the sender's own signature (the same request with another sender reverts there too).
- Ruled out: The study counts two addresses with this code; the facts and every read here are this address's own, and the other copy was not read.
- Ruled out: The code is unverified: every sentence here rests on an on-chain read, a call, the real transaction or the study's replay, not on source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
