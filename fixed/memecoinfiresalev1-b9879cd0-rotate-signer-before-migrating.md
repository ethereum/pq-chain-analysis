---
id: memecoinfiresalev1-b9879cd0-rotate-signer-before-migrating
format: 2
title: 'MemecoinFiresaleV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The firesale and refunds are closed. If the owner reopens one, a signer with real code breaks it; it can be replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9879cd06c904c2fdbc75d03534929b5e842f3a0'
  name: MemecoinFiresaleV1
  code: verified
  code_url: https://etherscan.io/address/0x8726e455769d5c58c4ad8453c0c4b7ae116f3113#code
  proxy_of: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  copies: 2
  family: 9570ae10544b2ac6f5ab73552996e2a3
  upgradeable: 'yes'
  admin: '0x21e14f503b03f43ebc4b779261d787183a54ec4b'
value:
  usd: 1999
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  file: contracts/firesale/MemecoinFiresaleV1.sol
  line: 147
  has: return signedHash.recover(_signature) == signer;
  says: _checkValidity recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  file: contracts/firesale/MemecoinFiresaleV1.sol
  line: 180
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb9879cd06c904c2fdbc75d03534929b5e842f3a0'
  fn: signer()(address)
  is: '0xe582e9da118f5752ad5971c12989702d5470ebef'
  says: The signer it keeps in storage is 0xe582e9da118f5752ad5971c12989702d5470ebef at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe582e9da118f5752ad5971c12989702d5470ebef'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: reserve-condition
  source: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  file: 'contracts/firesale/MemecoinFiresaleV1.sol'
  line: 221
  has: 'if (firesaleState != FiresaleState.OPENING) revert FiresaleNotOpening();'
  says: 'A reserve runs only while the firesale is opening'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: finished
  call: '0xb9879cd06c904c2fdbc75d03534929b5e842f3a0'
  fn: 'firesaleState()(uint8)'
  is: 2
  says: 'The firesale is FINISHED at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund-condition
  source: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  file: 'contracts/firesale/MemecoinFiresaleV1.sol'
  line: 114
  has: 'if (block.timestamp > refundStartDate + _MAX_REFUND_PERIOD) revert RefundExpired();'
  says: 'A refund runs only within 69 days of the refund start'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: refund-start
  call: '0xb9879cd06c904c2fdbc75d03534929b5e842f3a0'
  fn: 'refundStartDate()(uint256)'
  is: 1698998400
  says: 'The refund window started long before the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-setter
  source: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  file: 'contracts/firesale/MemecoinFiresaleV1.sol'
  lines:
  - 162
  - 163
  has: 'function setFiresaleState(FiresaleState _state) external onlyOwner {'
  says: 'The owner can reopen the firesale'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: refund-setter
  source: '0x8726e455769d5c58c4ad8453c0c4b7ae116f3113'
  file: 'contracts/firesale/MemecoinFiresaleV1.sol'
  lines:
  - 170
  - 173
  has: 'function setRefundStartDate(uint256 _refundStartDate) external onlyOwner {'
  says: 'The owner can start a new refund window'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb9879cd06c904c2fdbc75d03534929b5e842f3a0'
  fn: 'owner()(address)'
  is: '0x21e14f503b03f43ebc4b779261d787183a54ec4b'
  says: 'The owner can reopen the paths and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x21e14f503b03f43ebc4b779261d787183a54ec4b'
  is: 'contract'
  says: 'The owner is a contract'
  for:
  - evidence-3
  - notes
- id: owner-threshold
  call: '0x21e14f503b03f43ebc4b779261d787183a54ec4b'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'The owner multisig needs two signatures'
  for:
  - notes
- id: owner-safe-nonce
  call: '0x21e14f503b03f43ebc4b779261d787183a54ec4b'
  fn: 'nonce()(uint256)'
  is: 11
  says: 'The owner multisig has executed transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkValidity (MemecoinFiresaleV1.sol:147) checks stored EOA signer, no 1271; state FINISHED, refund window expired; owner Safe can reset both and setSigner"
  claims: "4ed902d1a4d7b1fea74e502ca219e9364e2eb8c7ef6a19deb1c4f183387f8bb3"
related: []
---

## What happens

MemecoinFiresaleV1's signed reserve and refund are shut: the firesale is finished and the refund window is over. The owner can reopen either; then both need the stored signer's ECDSA signature, and fail if it takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [reserve and refund](https://etherscan.io/address/0x8726e455769d5c58c4ad8453c0c4b7ae116f3113#code) need the opening or finished state, refund also its window, then the stored signer's ECDSA signature.
- [setFiresaleState, setRefundStartDate, setSigner](https://etherscan.io/address/0x8726e455769d5c58c4ad8453c0c4b7ae116f3113#code) reopen either path and replace the signer; only the owner can call them.
- The firesale is finished and refunds expired; the owner is [0x21e1…ec4b](https://etherscan.io/address/0x21e14f503b03f43ebc4b779261d787183a54ec4b), a multisig contract.

## Reviewer notes

### Mechanism

_checkValidity (contracts/firesale/MemecoinFiresaleV1.sol, line 139) recovers a signer on line 147 and tests it on line 147 against the signer it keeps in storage (signer() returns 0xe582e9da118f5752ad5971c12989702d5470ebef). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/firesale/MemecoinFiresaleV1.sol, line 180) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature paths are dormant: firesaleState() is 2 (FINISHED) and reserve (line 221) needs OPENING; refund needs refundStartDate (1,698,998,400) plus 69 days to be ahead (line 114), long passed. The owner, a Safe-style 2-of-3 multisig with Safe nonce 11, can reopen reserve with setFiresaleState (line 162) or refunds with a later setRefundStartDate (line 170); the paths are not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the finished firesale and expired refund window and the owner's setters that reopen them; migration notice and rating stand.
