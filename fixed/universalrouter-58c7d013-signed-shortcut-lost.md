---
id: universalrouter-58c7d013-signed-shortcut-lost
format: 2
title: Route signers lose signed swaps once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a route signer moves its account to real code; a direct execute call still runs the
  same commands.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  name: UniversalRouter
  code: verified
  code_url: https://etherscan.io/address/0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa#code
  copies: 2
  family: 0b0ce09562a57a2de7a7a857b52ee770
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 126
impact: liveness
action: Warn route signers that signed routes stop once their accounts take real code; an EIP-7702 delegation still
  signs.
evidence_level: source
checks:
- id: signed-entry
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: contracts/UniversalRouter.sol
  lines:
  - 58
  - 63
  has: _setSignatureContext(commands, inputs, intent, data, verifySender, nonce, signature, deadline);
  says: executeSigned sets the signature context, then executes the commands
  for:
  - evidence-1
  - what
- id: recover
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: contracts/base/RouteSigner.sol
  line: 63
  has: signer = ECDSA.recover(digest, signature);
  says: the route's signer is recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tstore
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: contracts/base/RouteSigner.sol
  line: 73
  has: tstore(ROUTE_SIGNER_SLOT, signer)
  says: the recovered signer is kept in transient storage for the call
  for:
  - what
- id: context-doc
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: contracts/interfaces/IUniversalRouter.sol
  line: 53
  has: The signer, intent, and data can be accessed by commands via signedRouteContext().
  says: the signer is exposed to commands and hooks through signedRouteContext
  for:
  - what
- id: oz-zero
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: lib/v4-periphery/lib/v4-core/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a zero result of ecrecover is an invalid signature
  for:
  - action
  - justification
  - what
- id: oz-revert
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: lib/v4-periphery/lib/v4-core/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature, so the signed call reverts
  for:
  - what
- id: execute-direct
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: contracts/UniversalRouter.sol
  lines:
  - 40
  - 45
  has: execute(commands, inputs);
  says: execute runs the same commands with no signature
  for:
  - evidence-1
  - justification
  - what
- id: no-context
  call: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  fn: signedRouteContext()(address,bytes32,bytes32)
  args: []
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: outside a signed call the router reports no signer
  for:
  - what
- id: sel-signed
  selector: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  fn: executeSigned(bytes,bytes[],bytes32,bytes32,bool,bytes32,bytes,uint256)
  says: the deployed code has executeSigned
  for:
  - evidence-1
- id: payer
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: contracts/base/Dispatcher.sol
  line: 86
  has: 'address payer = payerIsUser ? msgSender() : address(this);'
  says: swaps are paid by the caller, not by the route's signer
  for:
  - whose
- id: locker
  source: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  file: contracts/base/Lock.sol
  line: 18
  has: Locker.set(msg.sender);
  says: msgSender() is the account that called the router
  for:
  - whose
- id: no-proxy
  storage: '0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-58c7d013, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniversalRouter (verified): executeSigned recovers the route signer with OpenZeppelin ECDSA only
    (no ERC-1271; a signer with code makes recover revert), while execute(bytes,bytes[],uint256) runs the same commands
    without a signature. Re-rated LOW to INFORMATIONAL, PQ-19: a signer whose account takes real code loses only
    signed routes, which V4 hooks could read through signedRouteContext(); whether any live hook gates on it is
    open and not claimed. No proxy, no owner, 0 ETH, recovery with all gas. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "a88f4e4038a1835b88b276c0faf37bae5233ea4ecbe338edc49abceb28025b0a"
related: []
---

## What happens

This router runs swap commands for its caller. Its signed entry recovers the route's signer with ECDSA and shows it to hooks during the call. A signer whose account takes real code no longer recovers, and the signed call reverts. A direct call runs the same commands, without a signer for hooks.

## Evidence

- [executeSigned](https://etherscan.io/address/0x58c7d013ffa6e77b89282fd7a64e12a4583a16aa#code) recovers the route's signer with ECDSA only; execute runs the same commands with no signature.

## Reviewer notes

### Mechanism

executeSigned (UniversalRouter.sol, lines 49-67) calls _setSignatureContext (RouteSigner.sol, lines 35-77): it hashes the commands, inputs, intent, data, optional msg.sender, nonce and deadline as EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (line 63), marks the nonce used for that signer, and writes the signer, intent and data to transient storage, which signedRouteContext() returns to hooks during the call. ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol, lines 142-144 and 167), which is what EIP-8151 gives for a signer with real code, so the whole signed call reverts. The recovered address is compared with nothing stored in this contract; tokens are paid by msgSender(), the locker set to msg.sender (Dispatcher.sol line 50, Lock.sol line 18), not by the signer. execute (lines 40-46 and 70-88) runs the same commands with no signature; outside a signed call signedRouteContext returns zero (read at the block).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: _setSignatureContext calls only ECDSA.recover (RouteSigner.sol line 63).
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty at the block and the tool reads the address as not upgradeable.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, no gas constant is involved, and the dossier lists no replays for this code.
- Ruled out: a stored or fixed trusted key: the recovered signer is not compared with any stored value here; any user may sign a route.
- Ruled out: a closed path: execute and executeSigned have no pause or owner gate; the address had 126 calling transactions in the 90 days to the block (dossier lead).
- Ruled out: a locked asset: nothing is held for the signer; the contract held no ETH or priced tokens at the block, and payments come from the caller.
- Ruled out: open point for the reader, not claimed on the card: whether any live V4 hook gates pools on signedRouteContext's signer; a signer with real code would lose such a pool, since a direct call carries no signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
