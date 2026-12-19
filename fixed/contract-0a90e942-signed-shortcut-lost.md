---
id: contract-0a90e942-signed-shortcut-lost
format: 2
title: Gasless token transfers stop for senders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed relay stops for a sender whose account takes real code; direct transfers still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  code: decompiled
  code_url: code/0xe550fb82e8af8471d50de3cdd9a999f3e97c9dabf140d5c9c9e003ad54565be1.sol
  copies: 2
  family: cc1db3d482bf3fb9d000f27d42c19982
  admin: '0xcb6d0fcb0964dae03baf75917639dbeebd84ea35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell senders whose accounts take real code to transfer tokens directly; this relayer accepts only ECDSA
  signatures.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  has: 5b600060018888888860405160008152602001
  says: the code prepares a staticcall to the ecrecover precompile (address 1)
  for:
  - action
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  has: 5b6020604051602081039080840390855afa
  says: the recovery staticcall forwards all remaining gas
  for:
  - notes
- id: sigcheck
  bytecode: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  has: 5446523a207369676e6174757265206d69736d61746368
  says: 'the code reverts with ''TFR: signature mismatch'' when the recovered address is not the request''s sender'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call for a signer with code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: worker-gate
  bytecode: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  has: 5452463a204e6f74206120776f726b6572
  says: the relay function refuses callers that are not workers
  for:
  - what
- id: worker
  call: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  fn: isWorker(address)(bool)
  args:
  - '0xc345eeba869223464fac3470870794769212f370'
  is: 'true'
  says: the worker that sends the relayed transactions is enabled
  for:
  - what
- id: owner
  call: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  fn: owner()(address)
  is: '0xcb6d0fcb0964dae03baf75917639dbeebd84ea35'
  says: the owner, who adds and removes workers
  for:
  - notes
- id: owner-eoa
  code: '0xcb6d0fcb0964dae03baf75917639dbeebd84ea35'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: add-worker
  selector: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  fn: addWorker(address)
  says: the owner can enable workers
  for:
  - notes
- id: no-pause
  selector: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  fn: paused()
  absent: true
  says: the contract has no pause flag
  for:
  - notes
- id: permit-msg
  bytecode: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  has: 5446523a207065726d69742f616c6c6f77616e636520696e76616c6964
  says: the contract pulls the tokens by permit or an existing allowance
  for:
  - what
- id: relay-tx
  tx: '0x4b4002a1f1afdfef8d370ee59aadaeb23004a2ebb9aad03f3ae6490025b26b98'
  to: '0x0a90e94250f15b256ceba7a6633068f0bad6f193'
  ok: true
  says: a worker's relayed request to this contract succeeded
  for:
  - evidence-2
  - what
- id: relay-logs
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26412303
  to: 26412303
  topics:
  - '0x0000000000000000000000005079b1085858c36b478489cf6eb33d57f9febbe0'
  has: 560d4dcf38276f6af3592e43e5ab152df29db6e1
  says: in that block USDC moves from the signing holder to a recipient
  for:
  - evidence-2
  - what
- id: usdc-impl
  storage: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd'
  says: USDC runs implementation 0x4350...02dd
  for:
  - justification
  - what
- id: usdc-transfer
  selector: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  fn: transfer(address,uint256)
  says: a holder can move USDC with a direct transfer call
  for:
  - justification
  - what
- id: replay-delegated
  replay: '0x4b4002a1f1afdfef8d370ee59aadaeb23004a2ebb9aad03f3ae6490025b26b98'
  run: eip8151_signer_delegated
  ok: false
  says: with a 7702 delegation at the signer the same relayed transfer also reverts
  for:
  - what
- id: usdc-lib
  bytecode: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  has: 73800c32eaa2a6c93cf4cb51794450ed77fbfbb172
  says: USDC's implementation calls the SignatureChecker library at 0x800c32ea
  for:
  - what
- id: lib-1271
  bytecode: '0x800c32eaa2a6c93cf4cb51794450ed77fbfbb172'
  has: 631626ba7e
  says: that library calls isValidSignature (ERC-1271) for a signer with code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a90e942, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-21 to PQ-19 INFORMATIONAL candidate on bytecode: ERC-20 transfer relayer, ECDSA only; direct
    token transfer remains; what-2 corrected (a token permit may refuse a delegation) with the refuter''s checks;
    refuter re-checked and agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gasless token transfers stop for senders whose accounts take real code: all 17 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers"
  claims: "9ac6aee96916d811249d66868ab8245b77890624e33e16b579f6a053b145d263"
related: []
---

## What happens

This relayer moves a user's ERC-20 tokens when a worker submits a request the user signed with ECDSA. A user whose account takes real code loses it; the relayer still accepts a 7702 delegation, but a token permit used with it may not. That user can still call the token's own transfer.

## Evidence

- [The code](https://etherscan.io/address/0x0a90e94250f15b256ceba7a6633068f0bad6f193#code) recovers the signer with ecrecover, reverts with "TFR: signature mismatch" and has no ERC-1271 check.
- [A relayed transfer](https://etherscan.io/tx/0x4b4002a1f1afdfef8d370ee59aadaeb23004a2ebb9aad03f3ae6490025b26b98) sends a holder's USDC to two recipients on that holder's signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiled reading. Function 0x9a2d0f25 takes a request (from, token, total value, nonce, transfer calls, deadline, permit v, r, s) and the user's 65-byte signature. Guards in order: the caller must be a worker (isWorker, 'TRF: Not a worker'); a reentrancy flag; the deadline must not have passed and be at most 5,400 seconds away; value above zero; each call must be the token's transfer(address,uint256) with a positive amount; the nonce must equal getNonce(from). It then builds the EIP-712 digest (domain name changerplus), recovers the signer with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas) and reverts with 'TFR: signature mismatch' unless it equals from. It increments the nonce, tries the token's permit in a try/catch, requires the allowance ('TFR: permit/allowance invalid') and pulls each amount with transferFrom from the user. 0x11f56bf7 batches requests for workers by delegate-calling this contract itself. There is no pause flag. The owner 0xcb6d...ea35, an account without code, adds and removes workers; worker 0xc345...f370 is enabled, so the path is live, and the owner could reopen it if all workers were removed. A user can raise its own nonce directly (0x3aefed20) to cancel a request.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: entry or registration: the signed request moves the user's own tokens, which the user can also send directly through the token, so this is a lost signed shortcut, not an entry by signature.
- Ruled out: an ERC-1271 path for a sender with code: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards gas(), so nothing breaks with nobody migrating.
- Ruled out: the replay of 0x4b4002a1... with code at the signer reverts, but not cited: USDC's permit in the same transaction checks the same signer, so the revert does not isolate this contract's check.
- Ruled out: a pause or dormancy: no paused() selector or pause flag in the code; a worker is enabled and the address had 18 transactions in the 90 days to the block.
- Ruled out: funds kept by the contract: tokens go from the user straight to the recipients by transferFrom; the tool reads no ETH and no priced tokens held.
- Ruled out: an upgrade path: the only delegatecall targets the contract's own address (a batch of its own functions).
- Ruled out: copies: one more address runs this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
