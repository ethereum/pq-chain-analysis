---
id: bungeereceiver-8a774c1b-rotate-signer-before-migrating
format: 2
title: Bungee receiver stops if its solver signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  name: BungeeReceiver
  code: verified
  code_url: https://etherscan.io/address/0x8a774c1b73998a54ff09341f3cff8a0010bba7f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0bbff6311b7f245761a7846d3ce7b1b100c1836'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new signer with setSolverSigner before the solver signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  file: src/common/lib/AuthenticationLib.sol
  line: 27
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with the ecrecover builtin
  for:
  - evidence-1
  - what
- id: match
  source: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  file: src/BungeeReceiver.sol
  line: 200
  has: if (SOLVER_SIGNER != AuthenticationLib.authenticate(messageHash, signature)) {
  says: the recovered address must equal the stored solver signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  file: src/BungeeReceiver.sol
  line: 154
  has: CurrencyLib.transfer(payload.bridgedToken, payload.target, payload.outputAmount);
  says: after the signature check the bridged token is sent to the target
  for:
  - what
- id: rotate
  source: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  file: src/BungeeReceiver.sol
  lines:
  - 109
  - 115
  has: function setSolverSigner(address _solverSigner) external onlyOwner {
  says: the owner can replace the stored solver signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  file: src/common/utils/Ownable.sol
  lines:
  - 23
  - 24
  has: if (msg.sender != _owner) {
  says: onlyOwner admits only the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  fn: owner()(address)
  is: '0xb0bbff6311b7f245761a7846d3ce7b1b100c1836'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xb0bbff6311b7f245761a7846d3ce7b1b100c1836'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xb0bbff6311b7f245761a7846d3ce7b1b100c1836'
  is: 910
  says: the owner has sent 910 transactions
  for:
  - evidence-2
- id: signer
  call: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  fn: SOLVER_SIGNER()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the stored solver signer at the block
  for:
  - evidence-3
- id: signercode
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  says: the signer has no code yet
  for:
  - evidence-3
- id: usetx
  tx: '0x3e21fe19ad5f2e6232125a7384de4abf208ceb87ee05f8ed2993219fdeb6468c'
  to: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  ok: true
  says: a call to executeDestPayload here succeeded at block 26,076,085
  for:
  - evidence-3
- id: backend
  source: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  file: src/BungeeReceiver.sol
  lines:
  - 17
  - 18
  has: Backend constructs and signs a `DestPayload`
  says: the contract's own comments say the team's backend signs each payload
  for:
  - action
- id: rescuerole
  call: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc4c453d647953c0fd35db5a34ee76e60fb4abc3a8fb891a25936b70b38f29253'
  - '0xb0bbff6311b7f245761a7846d3ce7b1b100c1836'
  is: true
  says: the owner holds RESCUE_ROLE
  for:
  - notes
- id: nominee
  call: '0x8a774c1b73998a54ff09341f3cff8a0010bba7f1'
  fn: nominee()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a774c1b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BungeeReceiver (verified): executeDestPayload checks an ECDSA signature against one stored solver
    signer, no ERC-1271 path; the owner (a live account, nonce 910) can replace it with setSolverSigner: migration
    notice, INFORMATIONAL (PQ-17), down from the study''s LOW; impact liveness, since the owner''s rescue role moves
    held tokens without a signature. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeDestPayload checks ecrecover against SOLVER_SIGNER (BungeeReceiver.sol:200), owner EOA (nonce 910) can setSolverSigner; node shows the cited tx calls executeDestPayload (0x2b7ead8b)."
  claims: "c12807dc9738a3a9ebaba94931c4c2403100a91abf9b24681345d53c664618db"
related: []
---

## What happens

executeDestPayload forwards bridged tokens to a target only with an ECDSA signature from the stored solver signer. If that signer's account takes real code, each call reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [executeDestPayload](https://etherscan.io/address/0x8a774c1b73998a54ff09341f3cff8a0010bba7f1#code) recovers the signature with ecrecover and reverts unless it matches the stored solver signer.
- [setSolverSigner](https://etherscan.io/address/0x8a774c1b73998a54ff09341f3cff8a0010bba7f1#code) lets the owner, an account without code that has sent 910 transactions, replace the signer.
- The stored [signer](https://etherscan.io/address/0xf76e73720ec93df7e823b755e10c38a877c34bd5) has no code; a [signed call](https://etherscan.io/tx/0x3e21fe19ad5f2e6232125a7384de4abf208ceb87ee05f8ed2993219fdeb6468c) succeeded here.

## Reviewer notes

### Mechanism

executeDestPayload (BungeeReceiver.sol, lines 132-159) requires a non-zero target, hashes the chain id, this address, the payload and the calldata hash, and calls _verifySignature (lines 199-203), which reverts with InvalidSigner unless SOLVER_SIGNER equals AuthenticationLib.authenticate: an EIP-191 personal-sign digest recovered with the ecrecover builtin (AuthenticationLib.sol, line 27). It then consumes the nonce and quote id, transfers outputAmount of the bridged token to the target (line 154) and calls the CalldataExecutor. setSolverSigner (lines 109-115, onlyOwner, non-zero) replaces the signer, so an empty recovery never matches. At block 26,438,999 the signer and the owner are accounts without code, the owner has sent 910 transactions and holds RESCUE_ROLE, and no ownership transfer is pending. The source comments say the backend signs each payload (lines 17-18).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for the signer: _verifySignature compares the ecrecover result only (lines 199-203).
- Ruled out: funds-locked: rescueFunds (line 167) lets a RESCUE_ROLE holder move held tokens or ETH without a signature, and the owner holds that role, so the impact is liveness.
- Ruled out: grantRole and revokeRole as ways to replace the signer (the old note): they only manage RESCUE_ROLE; setSolverSigner is the setter.
- Ruled out: a fixed gas amount: the ecrecover builtin forwards the gas it needs; the scanner reports no gas constant, and the dossier lists no replays for this code.
- Ruled out: whose money the small USDT balance is: not shown, left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
