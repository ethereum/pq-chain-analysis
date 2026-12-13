---
id: contract-e7db6d87-signed-shortcut-lost
format: 2
title: Signed relay requests stop working for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code loses the relayed path; the same call still works when it
  sends it itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  code: bytecode
  code_url: https://etherscan.io/address/0xe7db6d870747d152f8442e7cc7598d480935c7db#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 330
impact: liveness
action: Tell signers to send their calls themselves before an account takes real code; an EIP-7702 delegation keeps
  signing.
evidence_level: bytecode
checks:
- id: code
  code: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  is: contract
  bytes: 3996
  says: the address runs 3,996 bytes of its own code and is not a proxy
  for:
  - notes
- id: verify-sel
  selector: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  fn: verify((address,address,uint256,uint256,uint48,bytes,bytes))
  says: the code has a verify entry point for a signed request
  for:
  - what
- id: exec-sel
  selector: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  fn: execute((address,address,uint256,uint256,uint48,bytes,bytes))
  says: the code has an execute entry point that takes a signed request
  for:
  - what
- id: batch-sel
  selector: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  fn: executeBatch((address,address,uint256,uint256,uint48,bytes,bytes)[],address)
  says: the code can run several signed requests in one call
  for:
  - notes
- id: no-1271-32
  selector: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check for a contract signer's short signature
  for:
  - notes
- id: no-1271-65
  selector: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no ERC-1271 check for a contract signer's long signature
  for:
  - notes
- id: verify-true
  call: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  at: 26424771
  fn: verify((address,address,uint256,uint256,uint48,bytes,bytes))(bool)
  args:
  - - '0x3529a9f8193cce36df81123b59cdb4250219db39'
    - '0x081599e4936d12c46bd48913b2329115cd26cbdd'
    - 0
    - 60418
    - 1794805410
    - '0x40c10f190000000000000000000000005bd33b441febc597d61c3cfc31285e12f8d8d4e90000000000000000000000000000000000000000000000878678326eac900000'
    - '0x88af7738ca6d962d85b170b5be2b0096629582d89b79b5e3414b047e8b0ef11743d483ed80ecb7335aa29075d146f989e300f20acf15c15a8ed21e61ce5bcee31c'
  is: true
  says: the real request verifies while its nonce is unused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verify-used
  call: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  at: 26424772
  fn: verify((address,address,uint256,uint256,uint48,bytes,bytes))(bool)
  args:
  - - '0x3529a9f8193cce36df81123b59cdb4250219db39'
    - '0x081599e4936d12c46bd48913b2329115cd26cbdd'
    - 0
    - 60418
    - 1794805410
    - '0x40c10f190000000000000000000000005bd33b441febc597d61c3cfc31285e12f8d8d4e90000000000000000000000000000000000000000000000878678326eac900000'
    - '0x88af7738ca6d962d85b170b5be2b0096629582d89b79b5e3414b047e8b0ef11743d483ed80ecb7335aa29075d146f989e300f20acf15c15a8ed21e61ce5bcee31c'
  is: false
  says: the same request fails in the next block, after its nonce is used
  for:
  - evidence-2
- id: relay-tx
  tx: '0x0c871d4b3ed64b0fda5d149599372ae2b19c9846d2a9bb2251d6e6e1a3dcfb8c'
  to: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  ok: true
  says: a real transaction runs a relayed request on this forwarder
  for:
  - evidence-1
  - what
- id: relayed-mint
  call: '0x081599e4936d12c46bd48913b2329115cd26cbdd'
  data: '0x40c10f190000000000000000000000005bd33b441febc597d61c3cfc31285e12f8d8d4e90000000000000000000000000000000000000000000000000de0b6b3a76400003529a9f8193cce36df81123b59cdb4250219db39'
  from: '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  is: 0x
  says: the token mints when the forwarder calls it with the signer appended
  for:
  - evidence-3
  - what
- id: direct-mint
  call: '0x081599e4936d12c46bd48913b2329115cd26cbdd'
  data: '0x40c10f190000000000000000000000005bd33b441febc597d61c3cfc31285e12f8d8d4e90000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3529a9f8193cce36df81123b59cdb4250219db39'
  is: 0x
  says: the signer mints the same way from its own account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: trusted
  call: '0x081599e4936d12c46bd48913b2329115cd26cbdd'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xe7db6d870747d152f8442e7cc7598d480935c7db'
  is: true
  says: the AUDM token names this forwarder as trusted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e7db6d87, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code, 3,996 bytes, not a proxy, holds nothing. The ERC-2771 forwarder runs a relayed call
    only while the request''s own ECDSA signature recovers to the account named in it; verify returns false for
    a changed from or a bad signature and execute reverts with the recovered-vs-from error. An account whose code
    takes real code loses the relay and can still send the same call itself; AUDM''s isTrustedForwarder is true
    for it, and a relayed mint in tx 0x0c871d4b and the signer''s direct mint both succeed. PQ-19, INFORMATIONAL,
    liveness. The refuter also showed the error selectors the author could not find in a plain grep are pushed as
    PUSH4 then SHL 0xe1 in the deployed code, so the executing code is the card''s. Evidence level bytecode, so
    the card stays a candidate.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers the request's ECDSA signer and compares it with the named from (false for a changed from or bad signature), execute reverts otherwise, and the signer's direct mint succeeds; a relayed mint ran on chain."
  claims: "806d517a9bafdc3d1e126e3a4275a6416960d473b4781a26ed9f17a718605bf5"
related: []
---

## What happens

The forwarder runs an account's call on another contract, so the signer pays no gas. A request counts when its signature recovers to the account named in it; AUDM trusts the forwarder. An account that takes real code stops recovering, so its relayed calls stop; it can still send them itself.

## Evidence

- The forwarder ran [this request](https://etherscan.io/tx/0x0c871d4b3ed64b0fda5d149599372ae2b19c9846d2a9bb2251d6e6e1a3dcfb8c) and the token minted for the recipient it named.
- Its [signature check](https://etherscan.io/address/0xe7db6d870747d152f8442e7cc7598d480935c7db#code) returns true for that request before its nonce is used, and false in the next block.
- [The AUDM stablecoin](https://etherscan.io/address/0x081599e4936d12c46bd48913b2329115cd26cbdd#code) mints when the forwarder calls it with the signer appended, and when the signer calls it directly.

## Reviewer notes

### Mechanism

execute(request) checks msg.value against request.value, then validates three things: a static call to request.to's isTrustedForwarder(address(this)), request.deadline >= block.timestamp, and an ECDSA recovery over the EIP-712 digest of the request's fields (from, to, value, gas, the signer's nonce, deadline, keccak256(data)) compared with request.from. When all three hold it consumes nonces[from], calls request.to with request.data followed by request.from, and emits ExecutedForwardRequest. verify() returns the same three flags without executing. executeBatch runs each request the same way and refunds unused value to the refundReceiver. The ECDSA recovery of the request's own signer is the only signature check: there is no ERC-1271 branch, and the forwarder stores no key of its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a fixed-gas recovery: the code gives the recovery precompile all remaining gas, so the change's extra cost is not capped and nothing fails on activation day for this reason.
- Ruled out: Not another party's signature: the relayer and the batch's refund receiver sign nothing; the only signature checked is the request's own, recovered against the account named in it.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the code, so a signer whose account has real code is not asked through that account instead.
- Ruled out: Nothing is locked by the signer's migration: the token mints to the same recipient when the signer sends the call itself, and both the relayed and the direct call succeed at the block.
- Ruled out: Not a fixed signer: the forwarder keeps no key list; it accepts any account's request that recovers to its own from, so no rotation is needed and no other key is involved.
- Ruled out: An EIP-7702 delegation still recovers under the change, so a delegated signer keeps using the relay.
- Ruled out: The address is in use: 330 transactions in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
