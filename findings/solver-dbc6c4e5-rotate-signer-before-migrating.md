---
id: solver-dbc6c4e5-rotate-signer-before-migrating
format: 2
title: Bungee Solver's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  name: Solver
  project: bungee
  code: verified
  code_url: https://etherscan.io/address/0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa#code
  copies: 2
  family: 7b6fae0dbc5190d435d8c1e07697ad1b
  upgradeable: 'no'
  admin: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSolverSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: match
  source: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  file: src/solver/Solver.sol
  line: 418
  has: if (!(SOLVER_SIGNER == AuthenticationLib.authenticate(messageHash, signature))) {
  says: every signed function requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  file: src/lib/AuthenticationLib.sol
  line: 25
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: actions
  source: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  file: src/solver/Solver.sol
  lines:
  - 370
  - 379
  has: SafeTransferLib.safeApprove(token, spender, amount);
  says: performActions approves tokens and runs calls from the Solver itself after the signature check
  for:
  - what
  - whose
- id: setter
  source: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  file: src/solver/Solver.sol
  lines:
  - 49
  - 51
  has: function setSolverSigner(address _solverSigner) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rescue
  source: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  file: src/solver/Solver.sol
  line: 436
  has: function rescueFunds(address token_, address rescueTo_, uint256 amount_) external onlyOwner {
  says: the owner moves funds out without a signature
  for:
  - what
  - whose
- id: owner
  call: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  fn: owner()(address)
  is: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  min: 2715
  says: the owner account has sent transactions and is live
  for:
  - action
  - justification
- id: signer
  storage: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  slot: '0x2'
  is: '0x000000000000000000000000f76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the stored signer key at the block
  for:
  - action
- id: signer-eoa
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  says: the signer account has no code at the block, so it signs today
  for:
  - notes
- id: rotated
  storage: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  slot: '0x2'
  at: 21497678
  is: '0x000000000000000000000000155e5912f02c6dcf524282e63079ec92a8656c60'
  says: an earlier signer key, since replaced
  for:
  - notes
- id: team
  source: '0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa'
  file: src/lib/AuthenticationLib.sol
  line: 6
  has: signed by Bungee Protocol
  says: the verified source names Bungee as the signing party
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dbc6c4e5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): the Bungee Solver acts only on an ECDSA signature from
    the key in slot 2 (no ERC-1271); the live owner replaces it with setSolverSigner. About $1 of the operator''s
    funds. Refuter agreed; no corrections. Its project slug (bungee) differs from the sibling Solver card 0xae68b711
    (socket); left for the owners.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored ECDSA signer that a live owner or admin can replace: a PQ-17 notice at INFORMATIONAL."
  claims: "cf300b328cd31b2140220192e8b6048ac023e53b1e2f9602e4d4d7dba1a0c0f2"
related: []
---

## What happens

This Solver runs calls and token approvals from its own balance when its stored signer key signs them with ECDSA. If that signer's account takes real code, every signed action is refused; an EIP-7702 delegation keeps working. The owner can replace the key and can rescue funds without a signature.

## Evidence

- [verifySignature](https://etherscan.io/address/0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa#code) compares the stored signer with the address ecrecover returns, with no other way to sign.
- [setSolverSigner](https://etherscan.io/address/0xdbc6c4e5107cc4878aa25afe922cd214bb67bdfa#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

performExtraction, performSettlement, performFulfilment, performBatchFulfilment and performActions each call verifySignature on a hash of chain id, this address, a nonce and the call data. verifySignature (Solver.sol line 418) requires SOLVER_SIGNER (storage slot 2) to equal AuthenticationLib.authenticate, which applies the eth_sign prefix and returns ecrecover (AuthenticationLib.sol line 25) of a 65-byte signature. After the nonce check, performActions approves the signed tokens and runs each action from the Solver's balance (lines 367-384). setSolverSigner (lines 49-51) is onlyOwner. At block 26,438,999 the signer is 0xf76e73720ec93df7e823b755e10c38a877c34bd5, an account with no code (nonce 328), which is also the owner of the other Bungee Solver 0xae68b711. The owner is 0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53, an account with no code and nonce 2,715, so it is live. The signer slot held 0x155e5912f02c6dcf524282e63079ec92a8656c60 at block 21,497,678, so the owner has rotated the key before. The address holds about 0.00035 ETH and 0.47 USDC; the owner's rescueFunds moves funds out without a signature. ecrecover is called through Solidity with all gas, so no fixed gas amount is involved.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature has none (line 418), and AuthenticationLib only calls ecrecover (lines 23-26).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; the dossier lists no replays.
- Ruled out: a signature held and acted on by another party: each signature is checked in the same call that uses it, with a nonce.
- Ruled out: an unset or code-holding key: slot 2 holds an account with no code at the block.
- Ruled out: the other Bungee Solver 0xae68b7117be0026cbd4366303f74eecbb19e4042 is a different card under its own pattern; this card covers this address alone.
- Ruled out: use: the dossier records no calls in the 90 days to the block; the last recoveries it lists are at block 21,497,678, before the key was rotated, and the live owner can still use or reconfigure it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
