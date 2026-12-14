---
id: magpiestargatebridgev3-73731dac-signed-shortcut-lost
format: 2
title: A user whose account takes real code loses the relayed swap path
status: confirmed
severity: INFORMATIONAL
justification: The relayed swap stops for a user whose account has real code; the entry that takes Magpie's quote
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  name: MagpieStargateBridgeV3
  label: 'Fly: Magpie Stargate Bridge V3'
  code: verified
  code_url: https://etherscan.io/address/0x73731dacb1ee5906aa515512fcda2074d690487a#code
  copies: 2
  family: fa0e00bdfcf04a54a7e332c52f525054
  upgradeable: 'no'
  admin: '0xc8d7d0bd61c5ca5a493a229f6754da5560f486ae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Tell users whose accounts take real code to swap through the entry that takes Magpie's quote, and keep a
  quote signer registered.
evidence_level: source
checks:
- id: user-entry
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/MagpieStargateBridgeV3.sol
  lines:
  - 100
  - 105
  has: function swapInWithUserSignature(bytes calldata) external payable onlyInternalCaller
  says: the user-signed entry is open only to a registered caller
  for:
  - evidence-1
  - what
- id: user-recovered
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 256
  - 261
  has: fromAddress = recoverSigner(digest, r, s, v);
  says: the recovered address becomes the user whose asset moves
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 170
  - 173
  has: signer = ecrecover(hash, v, r, s); if (signer == address(0)) { revert InvalidSignature(); }
  says: the signature is checked with ecrecover, and an empty recovery reverts
  for:
  - evidence-1
  - justification
  - what
- id: passed
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/MagpieStargateBridgeV3.sol
  lines:
  - 183
  - 194
  has: amountOut = LibBridge.swapIn(swapData, encodedDepositData, fromAddress, routerAddress, weth);
  says: the recovered address is the one the swap takes the asset from
  for:
  - what
- id: pulled
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibBridge.sol
  lines:
  - 146
  - 148
  has: transferFrom(fromAddress, address(this), swapData.amountIn)
  says: the asset is taken from the recovered address
  for:
  - evidence-1
  - what
- id: direct-entry
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/MagpieStargateBridgeV3.sol
  lines:
  - 94
  - 96
  has: function swapInWithMagpieSignature(bytes calldata) external payable whenNotPaused
  says: the other entry has no caller gate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: quote-only
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 244
  - 250
  has: fromAddress := caller()
  says: there the caller is the user and only the signature's address is checked, against the caller list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: caller-live
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: internalCaller(address)(bool)
  args:
  - '0x28de4113921bd79388b0ef80a259f871977442e9'
  is: true
  says: the registered caller key is live at the block
  for:
  - action
  - what
- id: caller-refused
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  data: '0x2fdf172b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6a45de91b516c17cacec184506d719947613465e'
  reverts_with: '0x48f5c3ed'
  says: a user calling the user-signed entry itself is refused as an invalid caller
  for:
  - evidence-1
- id: register
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/MagpieStargateBridgeV3.sol
  lines:
  - 43
  - 47
  has: function updateInternalCaller(address caller, bool value) external onlyOwner
  says: the owner can register another caller
  for:
  - action
- id: owner
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: owner()(address)
  is: '0xc8d7d0bd61c5ca5a493a229f6754da5560f486ae'
  says: the owner is set at the block
  for:
  - action
- id: tx-direct
  tx: '0x889d10afa4989b2faed5d5b834df22ae81546876ec511d74cf80290c092596f1'
  to: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  ok: true
  says: a transaction to the direct entry succeeded in block 26,369,236
  for:
  - evidence-3
- id: tx-sender-delegated
  code: '0x6a45de91b516c17cacec184506d719947613465e'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the sender runs an EIP-7702 delegation, not real code
  for:
  - evidence-3
- id: no-1271
  selector: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: no-proxy
  storage: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-73731dac, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MagpieStargateBridgeV3: a PQ-19 migration notice, kept. swapInWithUserSignature is gated to a registered
    caller and takes the ecrecover''d signer as the address the funds are pulled from, so a user whose account takes
    real code loses that entry; swapInWithMagpieSignature has no caller gate, takes caller() as the user and checks
    only Magpie''s quote signer, so the same act stays open without a signature from the user''s account (a real
    swap from an EIP-7702-delegated account at block 26,369,236 shows it). The quote signer 0x28de4113 is a registered
    live EOA with no code and nonce 1612; the owner 0xc8d7d0bd is a live EOA that can register callers. INFORMATIONAL,
    PQ-19, liveness. The refuter agreed with no objection; the quote signer''s own migration notice is the separate
    rotate-signer row of this address.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: swapInWithUserSignature is onlyInternalCaller and takes the ecrecover'd signer as the address the asset is pulled from (LibRouter 256-261, LibBridge 146-148), so a user whose account takes real code loses that entry; swapInWithMagpieSignature has no caller gate and uses caller() as the user, checking only the quote signer against the caller list (LibRouter 244-250); a real transaction from an EIP-7702-delegated account used the direct entry; the bridge is not paused and the caller key is registered. The loss is only the relayed path and only by moving an account to code, which is the PQ-19 notice."
  claims: "29235335d7c8812e7037f01dcdb5128a0900d9e3eb1d4da1364d41b4efb92b32"
related: []
---

## What happens

Magpie's bridge takes a user's ECDSA-signed order from a registered caller. Once a user's account takes real code its signature stops counting: it recovers to nothing and the call reverts. The other entry needs no signature from that account: the caller is the user and Magpie's quote is checked.

## Evidence

- [swapInWithUserSignature](https://etherscan.io/address/0x73731dacb1ee5906aa515512fcda2074d690487a#code) takes an order signed by the user, and only a registered caller may submit it.
- [swapInWithMagpieSignature](https://etherscan.io/address/0x73731dacb1ee5906aa515512fcda2074d690487a#code) has no caller gate and checks only that the quote's signer is registered.
- An account with an EIP-7702 delegation swaps through the direct entry in [this transaction](https://etherscan.io/tx/0x889d10afa4989b2faed5d5b834df22ae81546876ec511d74cf80290c092596f1).

## Reviewer notes

### Mechanism

swapInWithUserSignature (MagpieStargateBridgeV3.sol 100-105) is gated by onlyInternalCaller, so a registered caller submits a user's order; it calls swapIn(swapData, false), and verifySignature sets fromAddress = recoverSigner(digest, r, s, v) (LibRouter 256-261). recoverSigner uses ecrecover and reverts when it returns the zero address (LibRouter 170-173). LibBridge.swapIn then takes the asset from fromAddress with transferFrom (LibBridge 146-148); an optional permit in the same call is signed by that address too (LibRouter 124-145). swapInWithMagpieSignature (94-96) has no caller gate: swapIn(swapData, true) sets fromAddress = caller() and only checks that the recovered address is a registered caller (LibRouter 244-255), so the caller's own signature is never checked. At block 26,438,999 the bridge is not paused, internalCaller[0x28de...42e9] is true, the owner is 0xc8d7...86ae, and the user-signed entry refuses a user who calls it directly (InvalidCaller).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector and the only recovery is ecrecover (LibRouter 170-173).
- Ruled out: an unused implementation: this address is not a proxy, has 11,394 bytes of its own, and 56 transactions called it in the 90 days to the block.
- Ruled out: the key state: the registered caller key 0x28de...42e9 is an EOA with nonce 1,612, and the owner 0xc8d7...86ae is an EOA with nonce 57, so the caller list can still change.
- Ruled out: a closed path: the bridge is not paused, the user-signed entry has no pause guard, and the owner can register another caller (updateInternalCaller, 43-47).
- Ruled out: a failure with nobody migrating: no gas amount is fixed around the recovery, and the dossier lists no replay of this address.
- Ruled out: a later re-check by another party: the user's signature is checked in the same call that uses it, so nothing is held across steps.
- Ruled out: code elsewhere: LibRouter and LibBridge are internal libraries compiled into this address's code.
- Ruled out: a second notice on this contract, not this card: the quote signer is an ECDSA key in the caller list; if it takes real code, the direct entry reverts for every caller until the owner registers a new key.
- Ruled out: the study's evidence: its window transaction calls the direct entry (selector 0xe5160080) and recovers the operator key; the dossier lists no replay, so none is cited; an EIP-7702 delegation still recovers under the change.
- Ruled out: the other copy: two addresses run this code; this card's state reads are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
