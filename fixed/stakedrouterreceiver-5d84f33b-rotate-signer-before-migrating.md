---
id: stakedrouterreceiver-5d84f33b-rotate-signer-before-migrating
format: 2
title: Bungee solver receiver stops if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  name: StakedRouterReceiver
  project: bungee
  code: verified
  code_url: https://etherscan.io/address/0x5d84f33b7c9214df23fd86a0861ac923af99954d#code
  copies: 1
  admin: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Set a new solver signer with setSolverSigner before the signer and owner account moves to real code.
evidence_level: source
checks:
- id: compare
  source: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  file: src/solver/StakedRouterReceiver.sol
  line: 574
  has: if (!(SOLVER_SIGNER == AuthenticationLib.authenticate(messageHash, signature))) {
  says: the recovered address must equal the stored solver signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  file: src/lib/AuthenticationLib.sol
  line: 25
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: refund
  source: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  file: src/solver/StakedRouterReceiver.sol
  lines:
  - 104
  - 128
  has: 'CurrencyLib.transfer({token: token, recipient: refundTo, amount: amount});'
  says: a refund is paid out after the signature check
  for:
  - what
- id: setter
  source: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  file: src/solver/StakedRouterReceiver.sol
  lines:
  - 82
  - 84
  has: function setSolverSigner(address _solverSigner) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  file: src/utils/Ownable.sol
  line: 19
  has: if (msg.sender != _owner) {
  says: owner functions check the caller directly, not a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  fn: owner()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  slot: 2
  is: '0x000000000000000000000000f76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the stored solver signer is the same account as the owner
  for:
  - action
  - evidence-2
  - what
- id: eoa
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  min: 328
  says: the owner account has sent transactions
  for:
  - evidence-2
- id: usetx
  tx: '0x4b863256132c111fe342184fafe9f5bba68dc7609df0eb5d8130a99aaf2453a5'
  to: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  ok: true
  says: a call to this contract that recovered the signer succeeded
  for:
  - evidence-3
- id: team
  source: '0x5d84f33b7c9214df23fd86a0861ac923af99954d'
  file: src/solver/StakedRouterReceiver.sol
  line: 14
  has: requests on Bungee Protocol
  says: the verified source names Bungee Protocol
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d84f33b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakedRouterReceiver (Bungee, verified): signed actions count only from the stored solver signer
    (ecrecover), the same key as the owner; the owner can replace it with setSolverSigner by a direct call: migration
    notice, INFORMATIONAL (PQ-17), down from the study''s LOW; impact liveness since rescueFunds moves funds without
    a signature. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature line 574 compares SOLVER_SIGNER with ecrecover (AuthenticationLib:25); onlyOwner setSolverSigner lines 82-84; owner == slot 2 == 0xf76e..., no code"
  claims: "56c39ba280ebd76234e9882242992a969c9cd15c0a92e2a529ac9ff3cb3002ed"
related: []
---

## What happens

This Bungee solver contract runs refunds, swaps and fulfilments only with an ECDSA signature from its stored solver signer, which is also its owner. If that account moves to real code, signed calls fail; an EIP-7702 delegation keeps working. The owner can still set a new signer by a direct call.

## Evidence

- The [verified source](https://etherscan.io/address/0x5d84f33b7c9214df23fd86a0861ac923af99954d#code) recovers each signature with ecrecover and requires it to match the stored signer.
- The [owner](https://etherscan.io/address/0xf76e73720ec93df7e823b755e10c38a877c34bd5), an account without code that is also the signer, can replace the signer with setSolverSigner.
- A [signed call](https://etherscan.io/tx/0x4b863256132c111fe342184fafe9f5bba68dc7609df0eb5d8130a99aaf2453a5) sent by a relayer succeeded on this contract.

## Reviewer notes

### Mechanism

refundRequest, both performFulfilment overloads, performBatchFulfilment and performActions each call verifySignature on a hash of their arguments before marking the nonce used. verifySignature (StakedRouterReceiver.sol line 574) compares SOLVER_SIGNER (storage slot 2) with AuthenticationLib.authenticate, which applies the eth_sign prefix and calls ecrecover (AuthenticationLib.sol line 25), and reverts InvalidSigner on mismatch. There is no ERC-1271 or code-size branch. setSolverSigner (line 82) is onlyOwner; Ownable checks msg.sender == _owner (Ownable.sol line 19), so the owner keeps calling it directly after its account takes real code. At block 26,438,999 slot 2 and owner() are both 0xf76e...4bd5, an account with no code and nonce 328. rescueFunds (line 593) lets the owner move held funds directly without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature and AuthenticationLib have none (lines 573-580; AuthenticationLib lines 10-26).
- Ruled out: a fixed gas amount for the recovery: the code uses the Solidity ecrecover builtin, which forwards enough gas; no replay is listed for this code.
- Ruled out: an unset or contract signer: slot 2 holds 0xf76e...4bd5, which has no code at the block.
- Ruled out: a closed path: no pause or phase guards the signed functions; the signer is set. The last recoveries in the dossier's public table are at block 24,683,703 (March 2026); the three latest calls traced (block 26,340,665-26,340,675) are rescueFunds calls (selector 0x6ccae054), so recent use of the signed path between those blocks is not established.
- Ruled out: a signature another party relies on later: each signature is consumed in the same call that checks it, with a nonce, so nothing is rechecked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
