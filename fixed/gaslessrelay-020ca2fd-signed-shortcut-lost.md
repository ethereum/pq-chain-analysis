---
id: gaslessrelay-020ca2fd-signed-shortcut-lost
format: 2
title: Gasless token transfers stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Users whose accounts take real code lose the gasless relay; their tokens stay in their own accounts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  name: GaslessRelay
  code: verified
  code_url: https://etherscan.io/address/0x020ca2fd64017aa0ace4972c32478ab86c92a318#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9e17459cbf0f840853c54cffebe251b52563dca'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell users to send tokens directly, not through the relay, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  file: GaslessRelay.sol
  line: 201
  has: address signer = ECDSA.recover(digest, signature);
  says: the request's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  file: GaslessRelay.sol
  line: 202
  has: if (signer != req.from) revert InvalidSignature();
  says: the recovered address must be the request's sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: executor
  source: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  file: GaslessRelay.sol
  lines:
  - 147
  - 151
  has: external onlyExecutor nonReentrant whenNotPaused
  says: only the stored executor submits relayed transfers
  for:
  - what
- id: transfers
  source: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  file: GaslessRelay.sol
  lines:
  - 250
  - 251
  has: token.safeTransferFrom(req.from, req.to, recipientAmount);
  says: the tokens are pulled from the sender's own account, not held by the relay
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no1271
  bytecode: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: notpaused
  call: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  fn: paused()(bool)
  is: false
  says: the relay is not paused at the block
  for:
  - notes
- id: executor-key
  call: '0x020ca2fd64017aa0ace4972c32478ab86c92a318'
  fn: executor()(address)
  is: '0x9391a82be87907aed94035d950d23883072f438d'
  says: the executor is set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-020ca2fd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GaslessRelay: relays token transfers only on the owner''s ECDSA signature (no ERC-1271 path),
    pulling tokens straight from the owner''s account; owners whose accounts take real code keep the token''s own
    transfer. Not paused, fees set, executor live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed;
    no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only check of a key the holder or a live admin controls, an INFORMATIONAL notice"
  claims: "ce3c8d95413ad389f9576f60b1bca4d91378c9af93a36cd9ef827fd0507828ec"
related: []
---

## What happens

GaslessRelay moves a user's tokens when the user signs the transfer with ECDSA and the relay's executor submits it. A user whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working. The tokens stay in the user's account, which can still send them directly.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x020ca2fd64017aa0ace4972c32478ab86c92a318#code) recovers the signer with ECDSA and reverts unless it is the request's sender.
- [_executeTransfers](https://etherscan.io/address/0x020ca2fd64017aa0ace4972c32478ab86c92a318#code) pulls the fee and the amount from the sender's own account.

## Reviewer notes

### Mechanism

execute (lines 147-165) is callable only by the stored executor while the contract is not paused. It checks deadline, nonce and fee (_validateRequest), then _verifySignature (lines 184-203) builds the EIP-712 digest of the ForwardRequest, recovers it with OpenZeppelin ECDSA.recover and reverts with InvalidSignature unless the signer equals req.from. An optional token permit is tried and, if it fails, the existing allowance is checked (lines 209-235). _executeTransfers (lines 241-261) pulls the flat fee to feeRecipient and the rest to req.to with safeTransferFrom from req.from. The contract never holds user tokens; under EIP-8151 a req.from with real code makes ecrecover return nothing, OZ reverts, and the relay refuses that user, who keeps moving tokens directly through the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for senders with code: the source has none and the runtime code lacks the isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover through Solidity, which forwards the available gas; the dossier lists no replays.
- Ruled out: a closed path: paused() is false at the block, the executor is a live EOA, and the owner is an EOA that can pause or rotate the executor.
- Ruled out: a signature held and acted on later by another party: the signature is checked in the same call that moves the tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
