---
id: stakedrouterreceiver-26d8da52-rotate-signer-before-migrating
format: 2
title: Bungee solver receiver stops if its signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26d8da52e56de71194950689ccf74cd309761324'
  name: StakedRouterReceiver
  project: bungee
  code: verified
  code_url: https://etherscan.io/address/0x26d8da52e56de71194950689ccf74cd309761324#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new solver signer with setSolverSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: compare
  source: '0x26d8da52e56de71194950689ccf74cd309761324'
  file: src/solver/StakedRouterReceiver.sol
  line: 574
  has: if (!(SOLVER_SIGNER == AuthenticationLib.authenticate(messageHash, signature))) {
  says: the recovered address must equal the stored solver signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x26d8da52e56de71194950689ccf74cd309761324'
  file: src/lib/AuthenticationLib.sol
  line: 25
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: refund
  source: '0x26d8da52e56de71194950689ccf74cd309761324'
  file: src/solver/StakedRouterReceiver.sol
  lines:
  - 104
  - 128
  has: 'CurrencyLib.transfer({token: token, recipient: refundTo, amount: amount});'
  says: a refund is paid out after the signature check
  for:
  - what
- id: setter
  source: '0x26d8da52e56de71194950689ccf74cd309761324'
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
  source: '0x26d8da52e56de71194950689ccf74cd309761324'
  file: src/utils/Ownable.sol
  line: 19
  has: if (msg.sender != _owner) {
  says: owner functions check the caller directly, not a signature
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x26d8da52e56de71194950689ccf74cd309761324'
  fn: owner()(address)
  is: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  min: 2715
  says: the owner account has sent transactions
  for:
  - evidence-2
- id: signer
  storage: '0x26d8da52e56de71194950689ccf74cd309761324'
  slot: 2
  is: '0x000000000000000000000000f76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the stored solver signer at the block, a different account from the owner
  for:
  - action
  - what
- id: eoa
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: usetx
  tx: '0x6fd2e30ebcb07f78923543a72225833cae9344c33022e8b2af9fc34f3a214491'
  to: '0x26d8da52e56de71194950689ccf74cd309761324'
  ok: true
  says: a call to this contract that recovered the signer succeeded
  for:
  - evidence-3
- id: team
  source: '0x26d8da52e56de71194950689ccf74cd309761324'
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
- who: r-26d8da52, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bungee StakedRouterReceiver (verified): every signed function (refunds, fulfilments, actions)
    compares plain ecrecover with the stored solver signer (slot 2, codeless, 328 txs); no ERC-1271, no pause. The
    owner (codeless, 2,715 txs) rotates it with setSolverSigner and can move funds with rescueFunds. It breaks only
    if the signer''s holder moves that account to real code: migration notice, LOW to INFORMATIONAL, same pattern.
    Refuter agreed; no corrections. Candidate: whose is an open question (the solver''s float or users'' refunds).'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature requires SOLVER_SIGNER == ecrecover result (StakedRouterReceiver.sol:574, AuthenticationLib.sol:25); owner-only setSolverSigner (82-84) by direct call; signer and owner codeless"
  claims: "6a4237db89e153d88bda588092e001fc60c4a1de3235122e1cbf7ff9e5a10768"
related: []
---

## What happens

This Bungee solver contract pays refunds and runs fulfilments only on an ECDSA signature from its stored signer. The signer is set and nothing pauses it. If the signer's account moves to real code, signed calls fail; an EIP-7702 delegation keeps working. The owner can set a new signer directly.

## Evidence

- The [verified source](https://etherscan.io/address/0x26d8da52e56de71194950689ccf74cd309761324#code) recovers each signature with ecrecover and requires it to match the stored signer.
- The [owner](https://etherscan.io/address/0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53), an account without code, can replace the signer with setSolverSigner.
- A [signed call](https://etherscan.io/tx/0x6fd2e30ebcb07f78923543a72225833cae9344c33022e8b2af9fc34f3a214491) sent by a relayer succeeded on this contract.

## Reviewer notes

### Mechanism

refundRequest, both performFulfilment overloads, performBatchFulfilment and performActions each call verifySignature on a hash of their arguments (chain id, this address, nonce) before marking the nonce used. verifySignature (StakedRouterReceiver.sol line 574) compares SOLVER_SIGNER (storage slot 2) with AuthenticationLib.authenticate, which applies the eth_sign prefix and calls the ecrecover builtin (AuthenticationLib.sol line 25), and reverts InvalidSigner on mismatch. There is no ERC-1271 or code-size branch. setSolverSigner (lines 82-84) is onlyOwner; Ownable checks msg.sender == _owner (Ownable.sol line 19), so the owner calls it directly, with no signature. At block 26,438,999 slot 2 holds 0xf76e...4bd5 (no code, nonce 328) and owner() is 0x0e1b...1e53 (no code, nonce 2,715), a different account; nominee() is unset. rescueFunds (line 593) lets the owner move held funds out directly without a signature. The dossier counts no call to this address in the 90 days before the block; the last recovery in its public table is at block 24,384,224, so the path is idle but open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature and AuthenticationLib have none (StakedRouterReceiver.sol lines 573-580; AuthenticationLib.sol lines 10-26).
- Ruled out: a fixed gas amount for the recovery: the code uses the Solidity ecrecover builtin, which forwards enough gas; the dossier lists no replay for this code.
- Ruled out: an unset or contract signer: slot 2 holds 0xf76e...4bd5, which has no code at the block and has sent 328 transactions.
- Ruled out: a closed path: no pause, phase or window guards the signed functions; the signer and owner are set.
- Ruled out: a signature another party relies on later: each signature is consumed in the same call that checks it, with a nonce, so nothing is rechecked later.
- Ruled out: a proxy or copy: the address is not a proxy and the dossier lists no copies; the signer 0xf76e...4bd5 is also the owner and signer of another StakedRouterReceiver (0x5d84f33b...954d), which has its own card.

### Questions

- Whose money is what this address holds: the solver's own float to fulfil requests, or users' funds awaiting refundRequest? The source does not say, and the holdings (about 11 USD, 7 tokens) were not traced to their senders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
