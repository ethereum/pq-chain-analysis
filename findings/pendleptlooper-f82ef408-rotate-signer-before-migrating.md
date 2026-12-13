---
id: pendleptlooper-f82ef408-rotate-signer-before-migrating
format: 2
title: PT Looper halts if its checker account gets real code or a delegation
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the checker account gets code; the owner, a Safe, can set a new checker first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf82ef4080a53b71093f9c470676fc80e2adc4263'
  name: PendlePTLooper
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b#code
  proxy_of: '0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new checker with setChecker before the current checker account gets real code or an EIP-7702 delegation.
evidence_level: source
checks:
- id: nocode
  source: '0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b'
  file: lib/pendle-core-v2/contracts/pt-looping/PTLooperBase.sol
  line: 55
  has: 'require(checker.code.length == 0, "PTLooper: non-EOA checker");'
  says: execute reverts whenever the checker account has any code
  for:
  - action
  - evidence-1
  - what
- id: sig
  source: '0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b'
  file: lib/pendle-core-v2/contracts/pt-looping/PTLooperBase.sol
  line: 58
  has: SignatureChecker.isValidSignatureNow(checker, _hashExecution(execution), checkerSig)
  says: execute needs the checker's signature on the batch
  for:
  - evidence-1
  - what
- id: setchecker
  source: '0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b'
  file: lib/pendle-core-v2/contracts/pt-looping/PTLooperBase.sol
  lines:
  - 93
  - 96
  has: function setChecker(address checker_) external onlyOwner {
  says: the owner can replace the checker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pendle
  source: '0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b'
  file: lib/pendle-core-v2/contracts/pt-looping/PTLooperBase.sol
  line: 100
  has: return "Pendle PT Looper";
  says: the contract signs its batches under the name Pendle PT Looper
  for:
  - project
  - what
- id: whose
  source: '0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b'
  file: lib/pendle-core-v2/contracts/pt-looping/PendlePTLooper.sol
  line: 48
  has: _boxWithdraw(box, owner, tokensToOwner[i], amount);
  says: the batches move tokens of users' position boxes to those users
  for:
  - whose
- id: owner
  call: '0xf82ef4080a53b71093f9c470676fc80e2adc4263'
  fn: owner()(address)
  is: '0xe6f0489ed91dc27f40f9dbe8f81fccbfc16b9cb1'
  says: the owner at the block
  for:
  - justification
  - what
- id: ownersafe
  code: '0xe6f0489ed91dc27f40f9dbe8f81fccbfc16b9cb1'
  is: contract
  says: the owner is a contract (a Safe proxy)
  for:
  - justification
  - what
- id: checker
  call: '0xf82ef4080a53b71093f9c470676fc80e2adc4263'
  fn: checker()(address)
  is: '0xe49f7e2e021ce8e5db7520dbd7a89e8ae4570acd'
  says: a checker is set at the block
  for:
  - what
- id: checkereoa
  code: '0xe49f7e2e021ce8e5db7520dbd7a89e8ae4570acd'
  is: empty
  says: the checker account has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f82ef408, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle''s PT Looper proxy (verified): the executor''s batches run only with a signature from
    the stored checker key, and execute refuses a checker account with any code (line 55, a 7702 delegation included),
    so the ERC-1271 fallback is never reached. The owner, a 3-signature Safe, can set a new checker with setChecker.
    Nothing breaks under EIP-8151 alone; a PQ-17 migration notice, INFORMATIONAL (was LOW). The refuter agreed;
    no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute needs a code-less checker and its signature (PTLooperBase.sol:55,58); onlyOwner setChecker (93-96) replaces it; node shows Safe owner and code-less checker"
  claims: "8d5e91c40e942ce9621a381ea280c82f3e367d27b5240406518c98615e3c63ad"
related: []
---

## What happens

Pendle's PT Looper runs its executor's batches only with an ECDSA signature from a stored checker key, and only while that account has no code. If the checker account takes real code, or even an EIP-7702 delegation, every batch reverts until the owner, a Safe, sets a new checker.

## Evidence

- [execute](https://etherscan.io/address/0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b#code) requires a checker without code and its signature on the batch; setChecker lets the owner replace it.

## Reviewer notes

### Mechanism

The proxy runs PendlePTLooper. execute (PTLooperBase.sol, lines 51-71) requires msg.sender to be the stored executor, the executor and the stored checker to have no code (lines 54-55), an unexpired deadline, and SignatureChecker.isValidSignatureNow(checker, EIP-712 hash of the batch, checkerSig) (lines 57-60); it then delegatecalls each call of the batch, which is how settleBox, increaseLoopPosition, decreaseLoopPosition and swapBridgeWithdrawAll (all onlyExecutor) run. setChecker (lines 93-96) is onlyOwner; owner() is a Safe proxy at the block, pendingOwner is zero. At the block the checker 0xe49f7e2e021ce8e5db7520dbd7a89e8ae4570acd has no code and nonce 0 (never sent a transaction, presumed live). Because line 55 reads code length, a checker with any code, a 23-byte EIP-7702 delegation included, is refused today with or without EIP-8151; EIP-8151 alone adds nothing on this path, and the ERC-1271 fallback in SignatureChecker is never reached for a checker with code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner signatures in approveRequest (lines 132-143): an owner can call it directly (msg.sender == owner), and SignatureChecker falls back to ERC-1271 (SignatureChecker.sol lines 24-29), so a box owner with real code is not refused; no separate notice.
- Ruled out: the executor is checked by msg.sender and code length, not by a signature.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.tryRecover, which forwards all gas.
- Ruled out: whether box owners can take their funds out of their position boxes without this contract is decided in the box contracts, not here; the card does not claim funds get stuck.
- Ruled out: the implementation 0x9835a4e15fd34f8d3217beffaa011fab9b8bea0b alone: its own row was settled as removed; this card is about the proxy, which has its own owner, executor and checker set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
