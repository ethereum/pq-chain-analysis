---
id: universalrouter-d92a36b0-signed-shortcut-lost
format: 2
title: Universal Router route signers whose accounts take real code lose signed routes
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a route signer that moves its account to real code; execute still runs the commands,
  unsigned.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  name: UniversalRouter
  project: uniswap
  code: verified
  code_url: https://etherscan.io/address/0xd92a36b0000531ef3063ded4de20a0783308446c#code
  copies: 3
  family: 772da20887cc7487fc6c699e22760869
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19627
impact: liveness
action: Tell route signers to sign from a plain or EIP-7702 delegated account, not one with real code; execute leaves
  hooks no signer.
evidence_level: source
checks:
- id: signed
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/UniversalRouter.sol
  lines:
  - 49
  - 67
  has: _setSignatureContext(commands, inputs, intent, data, verifySender, nonce, signature, deadline);
  says: executeSigned verifies the signature and sets the signed context, then runs the commands
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/base/RouteSigner.sol
  line: 63
  has: signer = ECDSA.recover(digest, signature);
  says: the route signer is recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/lib/v4-periphery/lib/v4-core/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 145
  has: if (signer == address(0)) {
  says: a zero result from ecrecover is an invalid signature, so recover reverts
  for:
  - action
  - what
- id: tstore
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/base/RouteSigner.sol
  line: 73
  has: tstore(ROUTE_SIGNER_SLOT, signer)
  says: the recovered signer is stored as the route's signed context
  for:
  - evidence-1
  - what
- id: context
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/UniversalRouter.sol
  lines:
  - 91
  - 93
  has: function signedRouteContext() external view returns (address signer, bytes32 intent, bytes32 data)
  says: signedRouteContext returns the signer, intent and data to whoever reads it during the call
  for:
  - what
- id: execute
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/UniversalRouter.sol
  lines:
  - 40
  - 46
  has: function execute(bytes calldata commands, bytes[] calldata inputs, uint256 deadline)
  says: execute runs the same commands for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: locker
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/base/Lock.sol
  line: 18
  has: Locker.set(msg.sender);
  says: the lock records the external caller
  for:
  - justification
  - what
- id: msgsender
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/base/Dispatcher.sol
  lines:
  - 46
  - 48
  has: return _getLocker();
  says: msgSender is the caller that took the lock, not the route signer
  for:
  - justification
  - what
- id: payer
  source: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  file: src/pkgs/universal-router/contracts/base/Dispatcher.sol
  line: 81
  has: 'address payer = payerIsUser ? msgSender() : address(this);'
  says: commands that pay from the user pay from msgSender
  for:
  - justification
  - what
- id: selector
  selector: '0xd92a36b0000531ef3063ded4de20a0783308446c'
  fn: executeSigned(bytes,bytes[],bytes32,bytes32,bool,bytes32,bytes,uint256)
  says: the deployed code has executeSigned
  for:
  - evidence-1
- id: team
  ref: https://github.com/Uniswap/contracts/blob/9c82a78ce2edaeb2e5afea45e38a4b0bacad1f5c/deployments/1.md#L1377
  says: Uniswap's own mainnet deployment list names this address its Universal Router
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
- who: r-d92a36b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what-2: the route signer need not be the caller (RouteSigner.sol 54); a third-party
    signer has no direct call, and execute gives hooks no signed context, so it is not the same act; action: ''call
    execute directly'' fits only signers who are the caller; the card should tell route signers to keep signing
    with a key that still recovers (an EOA or EIP-7702 delegated account) before their accounts take real code (the
    card was edited after this answer)'
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap Universal Router (verified): executeSigned recovers a route signer with OpenZeppelin
    ECDSA.recover, which reverts on a zero result, and stores it in transient storage for hooks; execute runs the
    same commands without a signature. Re-rated from LOW to INFORMATIONAL PQ-19: a route signer whose account takes
    real code can no longer sign routes. The refuter objected that the route signer need not be the caller (RouteSigner.sol
    line 54 binds the sender only with verifySender), so ''the signer can still call execute'' was wrong; the reader
    rewrote the justification, the second sentence and the action (sign from a plain or EIP-7702 delegated account;
    execute leaves hooks no signer) and added the point to ruled_out. Project uniswap from Uniswap''s deployment
    list.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSigned recovers the route signer only via ECDSA.recover (RouteSigner.sol:63, OZ rejects a zero ecrecover) and tstores it; execute (UniversalRouter.sol:40-46) runs the same commands unsigned"
  claims: "0fc948654d8948e12c253e227ce254cad244109b13a75271ab716bbdaab60b88"
related: []
---

## What happens

Uniswap's Universal Router runs swap commands for its caller; executeSigned also recovers an ECDSA signer and passes it to hooks. A signer whose account takes real code can no longer sign a route; an EIP-7702 delegation keeps working. execute still runs the same commands, but hooks see no signer.

## Evidence

- [executeSigned](https://etherscan.io/address/0xd92a36b0000531ef3063ded4de20a0783308446c#code) recovers the signer with ECDSA and stores it for hooks; execute runs the same commands with no signature.

## Reviewer notes

### Mechanism

executeSigned (UniversalRouter.sol, lines 49-67) calls _setSignatureContext (RouteSigner.sol, lines 35-77): it hashes the commands, inputs, intent, data, an optional sender, nonce and deadline as EIP-712, recovers the signer with ECDSA.recover (line 63), marks the signer's nonce used and stores signer, intent and data in transient storage (lines 72-76), which signedRouteContext returns to hooks. OpenZeppelin's tryRecover (ECDSA.sol, lines 142-145) treats a zero result from ecrecover as an invalid signature, so under EIP-8151 executeSigned reverts for a signer whose account has real code. The router never pays from the signer: execute's lock stores msg.sender (Lock.sol line 18), msgSender returns it (Dispatcher.sol lines 46-48), and payer-is-user commands pay from msgSender (Dispatcher.sol line 81). execute(bytes,bytes[],uint256) (UniversalRouter.sol lines 40-46) runs the same commands with no signature; hooks then read an empty signed context.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: _setSignatureContext calls ECDSA.recover only (RouteSigner.sol line 63), with no code check or isValidSignature call.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover, no other party holds a signature the router re-checks later (the signature is checked in the same call that uses it), and the scan lists no replays for this code.
- Ruled out: funds at stake in the router: payer-is-user commands pay from msgSender, the caller that took the lock, never from the signer; the address holds nothing at the block (tool facts).
- Ruled out: a closed path: executeSigned has no pause, owner or phase; only the caller's deadline and the signer's nonce guard it. The router has no admin (tool facts: not upgradeable).
- Ruled out: use: the dossier records 19,627 transactions calling this address in the 90 days to the block; no read here shows how many used executeSigned, so the card states no use. Two other addresses run this code; this card covers this address only.
- Ruled out: a direct path for the signer: the route signer need not be the caller (RouteSigner.sol line 54 binds the sender only when verifySender is set), so a signer that is not the sender has no direct call of its own, and execute gives hooks no signer; the act it keeps is running the commands, unsigned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
