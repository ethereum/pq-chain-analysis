---
id: universalrouter-cb640a86-signed-shortcut-lost
format: 2
title: Route signers lose signed routes once their accounts take real code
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
  address: '0xcb640a86855f1a828c27241ba364348de28abe66'
  name: UniversalRouter
  code: verified
  code_url: https://etherscan.io/address/0xcb640a86855f1a828c27241ba364348de28abe66#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 233
impact: liveness
action: Warn route signers to submit pending signed routes before moving their accounts to real code; an EIP-7702
  delegation still signs.
evidence_level: source
checks:
- id: payer
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/base/Dispatcher.sol
  line: 82
  has: 'address payer = payerIsUser ? msgSender() : address(this);'
  says: swap commands pay from msgSender(), the account that called the router
  for:
  - what
  - whose
- id: locker
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/base/Lock.sol
  line: 18
  has: Locker.set(msg.sender);
  says: msgSender() is the locker, the account that called the router
  for:
  - what
  - whose
- id: recover
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/base/RouteSigner.sol
  line: 63
  has: signer = ECDSA.recover(digest, signature);
  says: the signed route's signer is recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tstore
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/base/RouteSigner.sol
  line: 73
  has: tstore(ROUTE_SIGNER_SLOT, signer)
  says: the recovered signer is kept in transient storage for the call
  for:
  - what
- id: getter
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/UniversalRouter.sol
  lines:
  - 91
  - 93
  has: function signedRouteContext() external view returns (address signer, bytes32 intent, bytes32 data)
  says: a public getter returns the signer of the signed route
  for:
  - evidence-2
  - what
- id: oz-zero
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: an empty ecrecover result is an invalid signature
  for:
  - action
  - justification
  - what
- id: oz-revert
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts, so the signed call reverts with it
  for:
  - justification
  - what
- id: bad-sig
  call: '0xcb640a86855f1a828c27241ba364348de28abe66'
  data: '0x44684dc30000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers no address reverts the signed entry with the ECDSA error
  for:
  - what
- id: direct
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/UniversalRouter.sol
  lines:
  - 40
  - 46
  has: execute(commands, inputs);
  says: the direct execute entry runs the same commands without a signature
  for:
  - evidence-1
  - justification
  - what
- id: no-context
  call: '0xcb640a86855f1a828c27241ba364348de28abe66'
  fn: signedRouteContext()(address,bytes32,bytes32)
  args: []
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: outside a signed call the router reports no signer
  for:
  - evidence-2
  - what
- id: sel-signed
  selector: '0xcb640a86855f1a828c27241ba364348de28abe66'
  fn: executeSigned(bytes,bytes[],bytes32,bytes32,bool,bytes32,bytes,uint256)
  says: the deployed runtime code has the signed entry
  for:
  - evidence-1
- id: signed-runs
  call: '0xcb640a86855f1a828c27241ba364348de28abe66'
  data: '0x44684dc30000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415d6eafe0123e22e163c569caa5b3a2190a525e695f761d358da56137cc2ee4a5462bcec1526fc3a8478688f0fc8c455b3575be67fb336fc49ee4d91a55d8db4c1c00000000000000000000000000000000000000000000000000000000000000'
  is: ''
  says: a well-formed ECDSA signature runs the signed entry at the block
  for:
  - what
- id: signer-empty
  code: '0xfd41f6b062a69aa533701f93f91a0f83eac26c95'
  is: empty
  says: the account that signed the test route holds no code at the block
  for:
  - notes
- id: code-entry
  code: '0xcb640a86855f1a828c27241ba364348de28abe66'
  is: contract
  bytes: 22177
  says: the address runs contract code of the size the tool read
  for:
  - notes
- id: no-proxy
  storage: '0xcb640a86855f1a828c27241ba364348de28abe66'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: permit2-call
  source: '0xcb640a86855f1a828c27241ba364348de28abe66'
  file: contracts/base/Dispatcher.sol
  lines:
  - 219
  - 227
  has: address(PERMIT2)
  says: the permit command hands the signature to Permit2, not to this contract
  for:
  - notes
- id: permit2-addr
  bytecode: '0xcb640a86855f1a828c27241ba364348de28abe66'
  has: 000000000022d473030f116ddee9f6b43ac78ba3
  says: the runtime code embeds Permit2's canonical address
  for:
  - notes
- id: no-pause
  selector: '0xcb640a86855f1a828c27241ba364348de28abe66'
  fn: pause()
  absent: true
  says: the runtime code has no pause function
  for:
  - notes
- id: no-owner
  selector: '0xcb640a86855f1a828c27241ba364348de28abe66'
  fn: owner()
  absent: true
  says: the runtime code has no owner getter
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb640a86, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: this Uniswap UniversalRouter build has its own executeSigned (UniversalRouter.sol
    49-67), which recovers a route signer with OpenZeppelin ECDSA.recover (RouteSigner.sol 63) and exposes it through
    signedRouteContext; the unsigned execute runs the same commands. The recovery is the router''s own, not Permit2''s:
    the permit command hands its signature to Permit2 (Dispatcher.sol 219-227), but that is a separate contract
    and executeSigned is the only recovery in the router''s source. The signed path is live at the block: no proxy
    (EIP-1967 slot zero), no pause or owner selector, no upgrade path, a valid signature from a code-free account
    runs executeSigned, and a signature that recovers nothing reverts ECDSAInvalidSignature. The signer is not the
    payer: msgSender() is the locker (the caller), so the card claims only that the signer is exposed through signedRouteContext,
    not that it moves funds. The old note''s claim that the signer becomes the context sender is wrong and is not
    repeated. The code is verified, so the card is confirmed on source evidence. The refuter agreed with no objection
    and re-ran the recovery, the unsigned twin and the live call itself.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: executeSigned calls _setSignatureContext, which recovers the route signer with OpenZeppelin ECDSA.recover (RouteSigner.sol 63) and exposes it through signedRouteContext; ECDSA.recover reverts ECDSAInvalidSignature when ecrecover returns zero, which EIP-8151 makes happen for a signer with real code; execute runs the same commands with no signature, and the signer is not the payer (msgSender() is the locker)."
  claims: "223e3ae551d2ef2e24dbd950246312fd282ca08896a30c91ed875c617b061fae"
related: []
---

## What happens

This router executes the commands its caller sends. Its signed entry recovers the route's signer with ECDSA and exposes it through a getter. A signer whose account takes real code no longer recovers, and the signed call reverts. A direct call runs the same commands with no signer.

## Evidence

- [executeSigned](https://etherscan.io/address/0xcb640a86855f1a828c27241ba364348de28abe66#code) recovers the route's signer with ECDSA only; execute runs the same commands with no signature.
- [signedRouteContext](https://etherscan.io/address/0xcb640a86855f1a828c27241ba364348de28abe66#code) returns no signer outside a signed call, so a direct call carries none.

## Reviewer notes

### Mechanism

executeSigned (UniversalRouter.sol, lines 49-67) calls _setSignatureContext (RouteSigner.sol, lines 35-77), which hashes commands, inputs, intent, data, the sender, nonce and deadline as EIP-712 (lines 56-60), recovers the signer with OpenZeppelin ECDSA.recover (line 63), marks the nonce used for that signer (lines 66-69) and writes the signer, intent and data to transient storage (lines 72-76); signedRouteContext() (UniversalRouter.sol, lines 91-93) returns them during the call. ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol, lines 142-144 and 167), which is what EIP-8151 makes ecrecover return for a signer whose account has real code, so the whole signed call reverts. The signer is not the payer: msgSender() is the locker, set to msg.sender (Dispatcher.sol, lines 46-48; Lock.sol, line 18), and swaps pay from it (Dispatcher.sol, line 82). execute (UniversalRouter.sol, lines 40-46 and 70-88) runs the same commands with no signature; outside a signed call signedRouteContext() returns zeros.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-aware path for a signer with real code: _setSignatureContext calls only ECDSA.recover (RouteSigner.sol line 63), and that is the only recovery in the router's own contracts.
- Ruled out: the permit command as this card's recovery: the PERMIT2_PERMIT command hands the signature to the PERMIT2 address (Dispatcher.sol lines 219-227), whose own code recovers it; the runtime code embeds Permit2 at 0x000000000022D473030F116dDEE9F6B43aC78BA3, and this card rests on executeSigned, not on that command.
- Ruled out: a proxy or an upgrade: the EIP-1967 implementation slot is zero at the block and the tool reads this address as not upgradeable.
- Ruled out: a gas amount fixed around the recovery: ECDSA.recover calls the precompile directly (ECDSA.sol line 142) with all gas forwarded, and the dossier lists no replay for this code.
- Ruled out: a stored or fixed trusted key: the recovered signer is compared with nothing stored in this contract; any account may sign a route, and the signer is not made the payer (Dispatcher.sol line 82, Lock.sol line 18).
- Ruled out: a closed path: the verified source has no pause, owner or upgrade function, the runtime code has no pause() or owner() selector, and the address had 233 calling transactions in the 90 days to the block (dossier lead).
- Ruled out: whether a live hook or adapter gates on the signer that signedRouteContext() returns: not claimed on this card; a direct call carries no signer at all.
- Ruled out: a second signed entry in this router: the V3 position manager permit and the Permit2 commands are executed by those contracts, which recover the signature in their own code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
