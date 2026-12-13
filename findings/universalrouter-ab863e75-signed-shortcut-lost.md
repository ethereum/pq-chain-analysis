---
id: universalrouter-ab863e75-signed-shortcut-lost
format: 2
title: UniversalRouter signed routes stop working for signers with real code
status: candidate
severity: INFORMATIONAL
justification: Only a signer that moves its account to real code loses signed routes; the same commands still run
  unsigned.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  name: UniversalRouter
  code: verified
  code_url: https://etherscan.io/address/0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3120
impact: liveness
action: Before an account that signs routes takes real code, call execute directly instead, or keep an EIP-7702
  delegation.
evidence_level: source
checks:
- id: recover
  source: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  file: contracts/base/RouteSigner.sol
  line: 63
  has: signer = ECDSA.recover(digest, signature);
  says: executeSigned recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tstore
  source: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  file: contracts/base/RouteSigner.sol
  line: 73
  has: tstore(ROUTE_SIGNER_SLOT, signer)
  says: the recovered signer is stored in transient storage for the duration of the call
  for:
  - evidence-1
  - what
- id: context
  source: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  file: contracts/UniversalRouter.sol
  lines:
  - 91
  - 92
  has: return _signedRouteContext();
  says: signedRouteContext exposes the stored signer to other contracts during the call
  for:
  - what
- id: zero-reverts
  source: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  file: lib/v4-periphery/lib/v4-core/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 145
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is an InvalidSignature error, which recover throws
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  has: 1626ba7e
  absent: true
  says: the router's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: execute
  source: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  file: contracts/UniversalRouter.sol
  line: 70
  has: function execute(bytes calldata commands, bytes[] calldata inputs) public payable override isNotLocked
  says: execute runs the same commands without a signature
  for:
  - action
  - justification
  - what
- id: payer
  source: '0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb'
  file: contracts/base/Dispatcher.sol
  line: 83
  has: 'address payer = payerIsUser ? msgSender() : address(this);'
  says: commands pay from the caller's own tokens, not from the router
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab863e75, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a migration notice must say what to do first; it should tell signers that
    signed routes stop once their account takes real code, and that execute or an EIP-7702 delegation keeps working.
    (the card was edited after this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xab863e75 is a UniversalRouter: executeSigned recovers the signer with ECDSA only, with no ERC-1271
    path, and reverts on an empty recovery, so a signer whose account takes real code loses signed routes; execute
    runs the same commands without a signer, and a 7702 delegation still works. PQ-19, INFORMATIONAL (re-rated from
    LOW), candidate: who signs routes and which hooks read the signer is open. Refuter''s one objection (empty action)
    held and was corrected.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: executeSigned recovers with ECDSA (RouteSigner.sol:63) and reverts on zero (ECDSA.sol:142-145); no 1271 selector in bytecode; execute (UniversalRouter.sol:70) runs the same commands unsigned"
  claims: "540a016dd274400d0a9f328e3ca3a509c024ee4ce405d12c83eb77db8091e9ec"
related: []
---

## What happens

executeSigned runs swap commands under an ECDSA signature and records the signer for hooks to read. A signer whose account takes real code no longer recovers, so the call reverts; an EIP-7702 delegation keeps working. execute still runs the same commands, without a signer.

## Evidence

- [executeSigned](https://etherscan.io/address/0xab863e752bf67d8dcdd929eaae9be9dc83fb3bbb#code) recovers the signer with ECDSA and stores it for the commands; a failed recovery reverts.

## Reviewer notes

### Mechanism

executeSigned (UniversalRouter.sol 49-67) calls _setSignatureContext (RouteSigner.sol 35-77): it hashes the commands, inputs, intent, data, optional msg.sender, nonce and deadline as EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (line 63), marks the signer's nonce used and stores signer, intent and data in transient storage, which signedRouteContext (lines 91-92) exposes to hooks during the call. OpenZeppelin's tryRecover returns InvalidSignature when ecrecover gives address(0) (ECDSA.sol 142-145) and recover throws it, so under EIP-8151 a signer with real code makes executeSigned revert. The router itself never pays from the signer: the payer of every command is msgSender(), the lock holder, which is msg.sender of the outer call (Lock.sol, Dispatcher.sol 47-48). execute(commands, inputs) runs the same commands with no signature and no signer context.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector 0x1626ba7e and RouteSigner has no other check.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin's ecrecover call forwards all gas (ECDSA.sol line 142).
- Ruled out: a proxy or upgrade path: the scaffold reads the address as not upgradeable and the EIP-1967 slot is empty.
- Ruled out: funds of the signer moved on its signature by the router itself: commands pay from msgSender(), the outer caller.

### Questions

- Who signs executeSigned routes (end users, or an application's service key), and which hooks or contracts read signedRouteContext to decide something? The router never reads the signer itself, so what a signer with real code loses depends on those readers, and the action for its key holder cannot be stated until that is known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
