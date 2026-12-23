---
id: tokenomnibridgerouter-f700e0c1-sender-gas-limits
format: 2
title: TokenOmnibridgeRouter deliveries sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real delivery fails at its sender's gas limit under the change; the same delivery with more gas
  succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf700e0c1fd235719738cca1cdef6f41bfaef163c'
  name: TokenOmnibridgeRouter
  code: verified
  code_url: https://etherscan.io/address/0xf700e0c1fd235719738cca1cdef6f41bfaef163c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf2ce0189f46f5663715b0b9ed2a10ea924ab9b0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for safeExecuteSignaturesWithAutoGasLimit: this delivery used 12,400 more gas and
  still failed at its 409,333 limit.'
evidence_level: executed
checks:
- id: entry
  source: '0xf700e0c1fd235719738cca1cdef6f41bfaef163c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 944
  has: function safeExecuteSignaturesWithAutoGasLimit(address courier, bytes calldata _data, bytes calldata _signatures)
  says: the router's delivery entry, open to any caller
  for:
  - action
  - what
- id: dispatch
  source: '0xf700e0c1fd235719738cca1cdef6f41bfaef163c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  line: 1061
  has: IBasicForeignAMB(address(arbitraryMessageBridge)).safeExecuteSignaturesWithAutoGasLimit(_data, _signatures);
  says: a fresh delivery is a plain external call to the bridge with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: callback
  source: '0xf700e0c1fd235719738cca1cdef6f41bfaef163c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  lines:
  - 299
  - 300
  has: require(msg.sender == address(bridge));
  says: the bridge calls onTokenBridged on this router to pay the delivery out
  for:
  - what
- id: receiver
  source: '0xf700e0c1fd235719738cca1cdef6f41bfaef163c'
  file: contracts/helpers/TokenOmnibridgeBase.sol
  lines:
  - 295
  - 299
  has: Should contain coins receiver address.
  says: the bridged tokens go to a receiver named in the message
  for:
  - whose
- id: tx
  tx: '0x7657de293148bb4434919bcb4cfc9e669195f1c9ccfe465e0a5adf1653f75de2'
  to: '0xf700e0c1fd235719738cca1cdef6f41bfaef163c'
  ok: true
  says: the delivery was a direct call to this router and succeeded
  for:
  - evidence-1
- id: replay-today
  replay: '0x7657de293148bb4434919bcb4cfc9e669195f1c9ccfe465e0a5adf1653f75de2'
  run: today
  ok: true
  says: the engine reproduces the real receipt
  for:
  - evidence-1
- id: replay-8151
  replay: '0x7657de293148bb4434919bcb4cfc9e669195f1c9ccfe465e0a5adf1653f75de2'
  run: eip8151
  ok: false
  says: under EIP-8151, with its own gas limit, the delivery reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-more
  replay: '0x7657de293148bb4434919bcb4cfc9e669195f1c9ccfe465e0a5adf1653f75de2'
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas the delivery succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s commit: a successful recovery costs 200 gas more warm, 3,100 more cold'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f700e0c1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: TokenOmnibridgeRouter: a real transaction (0x7657de29) passes today, reverts under EIP-8151 and passes
    with more gas: the sender''s gas limit, which the sender raises: LOW PQ-18 (the study''s replay runs added to
    the dossier by the reader). Settled as LOW. Refuter agreed.'
related: []
---

## What happens

safeExecuteSignaturesWithAutoGasLimit hands a signed bridge message to the bridge, which checks the validators' signatures and calls this router back to pay the bridged tokens out. Under EIP-8151 a real delivery sent with today's gas limit fails; the same delivery with more gas succeeds.

## Evidence

- [This delivery](https://etherscan.io/tx/0x7657de293148bb4434919bcb4cfc9e669195f1c9ccfe465e0a5adf1653f75de2) to the router succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.
- [The router](https://etherscan.io/address/0xf700e0c1fd235719738cca1cdef6f41bfaef163c#code) calls the bridge's safeExecuteSignaturesWithAutoGasLimit with all remaining gas.

## Reviewer notes

### Mechanism

safeExecuteSignaturesWithAutoGasLimit (TokenOmnibridgeBase.sol, line 944) reads gasleft, then _dispatchEntryMessage calls the bridge's safeExecuteSignaturesWithAutoGasLimit (line 1061) as a plain external call, forwarding all gas. The bridge recovers the validators' ECDSA signatures and calls onTokenBridged (line 299) on this router, which pays the receiver named in the message. In the engine, transaction 0x7657de29 used 318,012 gas today; under EIP-8151 with its own 409,333 limit it reverts after 399,062 gas, and with 300,000 more gas it succeeds using 330,412.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the call to the bridge forwards all gas (line 1061), the router's own recovery for stranded deliveries is Solidity's ecrecover (line 846), and the replay with 300,000 more gas succeeds.
- Ruled out: a signer with code: the replay changes only the price; nobody migrated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
