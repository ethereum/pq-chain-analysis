---
id: ccxexchange-cbded77a-rotate-signer-before-migrating
format: 2
title: CCX exchange withdrawal signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signing key moves to real code; the owner can replace that key with one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbded77a3e41c990c8510f370965845e8e44f540'
  name: CCXExchange
  code: verified
  code_url: https://etherscan.io/address/0x3685fa34397a180c0670a3ffe9c9bdb62753e75e#code
  proxy_of: '0x3685fa34397a180c0670a3ffe9c9bdb62753e75e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the sign controller with setSignController before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3685fa34397a180c0670a3ffe9c9bdb62753e75e'
  file: contracts/CCXExchange.sol
  lines:
  - 244
  - 258
  has: signController ==
  says: verifySign requires the ecrecover result to equal the stored signController
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x3685fa34397a180c0670a3ffe9c9bdb62753e75e'
  file: contracts/CCXExchange.sol
  line: 186
  has: verifySign(uniqueId, userId, msg.sender, ccxAmount, sign);
  says: withdraw checks the signature for the caller and amount
  for:
  - evidence-1
  - what
- id: pay
  source: '0x3685fa34397a180c0670a3ffe9c9bdb62753e75e'
  file: contracts/CCXExchange.sol
  line: 193
  has: require(ccx.transfer(msg.sender, ccxAmount), "CCX transfer failed");
  says: withdraw then pays the CCX to the caller
  for:
  - what
- id: rotate
  source: '0x3685fa34397a180c0670a3ffe9c9bdb62753e75e'
  file: contracts/CCXExchange.sol
  lines:
  - 265
  - 274
  has: signController = _signController;
  says: setSignController, owner-only, replaces the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x3685fa34397a180c0670a3ffe9c9bdb62753e75e'
  file: contracts/CCXExchange.sol
  line: 79
  has: require(msg.sender == owner, "Only owner can call this function");
  says: onlyOwner admits only the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcbded77a3e41c990c8510f370965845e8e44f540'
  fn: owner()(address)
  is: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  says: the proxy's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  min: 91
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: signer
  call: '0xcbded77a3e41c990c8510f370965845e8e44f540'
  fn: signController()(address)
  is: '0x1b6d4b0c899ab3df6dd84137dd27c8b6a620e8d9'
  says: the stored signing key at the block is set
  for:
  - what
- id: signer-code
  code: '0x1b6d4b0c899ab3df6dd84137dd27c8b6a620e8d9'
  is: empty
  says: the signing key's account has no code yet
  for:
  - what
- id: ccxbal
  call: '0xfa20f3acdc556ab172405e8814b0d4c4f8ae1627'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcbded77a3e41c990c8510f370965845e8e44f540'
  is: '1000000000000000000000000'
  says: the proxy holds 1,000,000 CCX
  for:
  - what
- id: ccxtoken
  call: '0xcbded77a3e41c990c8510f370965845e8e44f540'
  fn: ccxToken()(address)
  is: '0xfa20f3acdc556ab172405e8814b0d4c4f8ae1627'
  says: the token withdraw pays is CCX at 0xfa20f3ac
  for:
  - what
- id: no1271
  selector: '0x3685fa34397a180c0670a3ffe9c9bdb62753e75e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cbded77a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CCXExchange proxy (implementation 0x3685fa34, added in review): withdraw pays CCX only if ecrecover
    gives the stored signController, with no ERC-1271 path and no fixed gas. The owner, a live account without code,
    can replace it with setSignController. A migration notice: INFORMATIONAL (the row came in at LOW), impact liveness.
    Not a rated voucher finding: the signature expires and is checked in the call that pays, and the owner can already
    void it. The proxy holds 1,000,000 unpriced CCX. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: verifySign requires ecrecover == stored signController (CCXExchange.sol:244-258); owner-only setSignController (265-274) rotates it. The key has no code and the proxy holds 1,000,000 CCX. No ERC-1271 path, no duplicate."
  claims: "7c1e741071b6b98f3000c4b55195fac519b629cba94efe708977ace4e12132d8"
related: []
---

## What happens

This exchange pays CCX tokens to a user who presents a withdrawal signed with ECDSA by one stored key, the sign controller. It holds 1,000,000 CCX. If that key's account moves to real code, withdrawals stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [verifySign](https://etherscan.io/address/0x3685fa34397a180c0670a3ffe9c9bdb62753e75e#code) recovers the withdrawal signature with ecrecover and requires it to equal the stored sign controller.
- [setSignController](https://etherscan.io/address/0x3685fa34397a180c0670a3ffe9c9bdb62753e75e#code) lets the owner, an ordinary account, install a new signing key.

## Reviewer notes

### Mechanism

withdraw (CCXExchange.sol, lines 177-196) calls verifySign with msg.sender, then transfers ccxAmount of CCX to the caller. verifySign (lines 223-259) checks the expiry, marks the hash used, and requires ecrecover of the eth_sign-prefixed hash to equal the stored signController. setSignController (lines 265-274, onlyOwner) replaces it. At block 26,438,999 the proxy's signController is 0x1b6d4b0c899ab3df6dd84137dd27c8b6a620e8d9 (no code, nonce 0, presumed live) and owner is 0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03 (no code, nonce 91). The proxy holds 1,000,000 CCX (0xfa20f3ac...) and no USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySign has none (lines 244-258) and the implementation has no isValidSignature selector.
- Ruled out: a rated voucher finding: a user holds the signed withdrawal, but the operator can already void it without migrating, by replacing the key with setSignController or sweeping the CCX with withdrawTokens (lines 203-213), so migrating adds nothing.
- Ruled out: an unused implementation: this address is the proxy users call, initialized with its own owner, signer and 1,000,000 CCX.
- Ruled out: no fixed gas: the recovery is Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
