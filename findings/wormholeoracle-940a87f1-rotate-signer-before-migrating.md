---
id: wormholeoracle-940a87f1-rotate-signer-before-migrating
format: 2
title: 'Solvers who delivered go unpaid if Wormhole guardians take real code'
status: confirmed
severity: CRITICAL
justification: 'If seven guardians'' accounts take real code, solvers who delivered aren''t paid; only guardians can change keys first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  name: WormholeOracle
  code: verified
  code_url: https://etherscan.io/address/0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x712e90032d8f44be276a903e1769d64dd1c7f45a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: funds-loss
unfixed: third-party
action: 'Have solvers settle open orders, and let new orders name another oracle, before seven guardians take real code.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 124
  has: address signatory = ecrecover(hash, v, r, s);
  says: each guardian signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 128
  has: if (signatory == address(0)) revert InvalidSignatory();
  says: an empty recovery reverts the message
  for:
  - evidence-1
  - what
- id: match
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 144
  has: if (signatory != guardianSet.keys[guardianIndex]) revert VMSignatureInvalid();
  says: the recovered address must equal the guardian key at that index
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 55
  has: getGuardianSet(guardianSetIndex);
  says: the guardian set is read from the Wormhole contract
  for:
  - justification
  - what
- id: wormhole
  call: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  fn: WORMHOLE()(address)
  args: []
  is: '0x98f3c9e6E3fAce36bAAd05FE09d375Ef1464288B'
  says: the oracle points at Wormhole's core contract
  for:
  - what
- id: "x-store"
  source: "0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c"
  file: "src/integrations/oracles/wormhole/WormholeOracle.sol"
  line: 97
  has: "_attestations[remoteChainId][remoteSenderIdentifier][application][payloadHash] = true;"
  says: "a verified message marks the fill as proven"
  for:
  - what
  - justification
  - notes
- id: "x-ask"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrowLIFI.sol"
  line: 77
  has: "IInputOracle(inputOracle).efficientRequireProven(proofSeries);"
  says: "the escrow asks the order's oracle for the proof"
  for:
  - action
  - what
  - justification
  - notes
- id: "x-pay"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrow.sol"
  line: 622
  has: "SafeERC20.safeTransfer(IERC20(token), destination, amount);"
  says: "the escrow then pays the deposit out"
  for:
  - what
  - justification
  - notes
- id: "x-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: "x-refund-expiry"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrow.sol"
  line: 443
  has: "_validateTimestampHasPassed(order.expires);"
  says: "refund needs only that the order has expired"
  for:
  - what
  - justification
  - notes
- id: "x-refund-user"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrow.sol"
  line: 446
  has: "_resolveLock(orderId, order.inputs, order.user, OrderStatus.Refunded);"
  says: "the refund pays the inputs back to the order user"
  for:
  - action
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-940a87f1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at WormholeVerifier.sol:124 compared with guardian key at line 144 (reverts line 128); quorum check at line 78; no ERC-1271 or alternate signer path in source."
  claims: "73d758bd4ed437d3ce5751f2782953a56075a43ef815ed0a32a843e1f83c5769"
- who: "skylenet:T-01a2c1b5-8235-758e-8f95-533c2df06642, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers each guardian key and reverts on zero or mismatch; quorum is 13 of 19, so seven coded guardians leave 12 and the escrow refunds users at expiry while the solver goes unpaid."
  claims: "dcb27a5c03a4dc2983ee4e2f8ad084241c14417d185627073e46d6397645d912"
related: []
---

## What happens

Escrows that use this oracle pay a solver once Wormhole guardians signed that it delivered on the other chain. Nobody can make a guardian vouch: if seven of the 19 take real code, no proof passes, users are refunded at expiry and a solver that already delivered isn't paid.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c#code) recovers each signature with ecrecover and reverts unless it equals the guardian key at its index.

## Reviewer notes

### Mechanism

receiveMessage calls parseAndVerifyVM, which reads the guardian set from the Wormhole core contract (immutable WORMHOLE_STATE) and runs verifySignatures: ecrecover per signature, revert if zero (InvalidSignatory) or if it differs from the key at the given index (VMSignatureInvalid). Under EIP-8151 ecrecover returns nothing for a guardian account with real code, so any VAA carrying that guardian's signature reverts; a relayer can use other guardians' signatures as long as the count meets quorum. Anyone may send receiveMessage with a signed message. The solver loses: it has delivered, and the escrow asks only this oracle, which the order names. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL, like contract-705d9f3f: people who did nothing lose funds, and the only change is a guardian set the guardians sign themselves.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for guardians with code: verifySignatures has none.
- Ruled out: the owner (admin) of this contract cannot change the guardian keys: they are read from the Wormhole contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
