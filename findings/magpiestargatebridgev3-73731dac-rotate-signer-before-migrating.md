---
id: magpiestargatebridgev3-73731dac-rotate-signer-before-migrating
format: 2
title: Magpie's quote signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Swaps that rely on that key's signature stop if it takes real code; the owner can register another
  key first.
category: migration-notice
pattern: PQ-17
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
  whose: users
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Rotate the quote signer key with updateInternalCaller before moving that signer's account to real code.
evidence_level: source
checks:
- id: entry
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/MagpieStargateBridgeV3.sol
  line: 94
  has: function swapInWithMagpieSignature(bytes calldata) external payable whenNotPaused
  says: the entry that takes a quote is public and guarded only by the pause switch
  for:
  - what
- id: use-caller
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/MagpieStargateBridgeV3.sol
  lines:
  - 153
  - 164
  has: useCaller, 2
  says: the entry asks the library to check the quote signer against the caller list at slot 2
  for:
  - what
- id: quote-check
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 244
  - 255
  has: if iszero(eq(sload(keccak256(0, 0x40)), 1))
  says: the recovered address must be set in the stored caller list, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: from-caller
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 246
  - 248
  has: fromAddress := caller()
  says: the user is the caller, and only the quote's signer is checked against the caller list
  for:
  - what
- id: ecrecover
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 170
  - 173
  has: signer = ecrecover(hash, v, r, s); if (signer == address(0)) { revert InvalidSignature(); }
  says: the signer is recovered with ecrecover, and a recovery that returns nothing reverts
  for:
  - evidence-1
  - what
- id: registered
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: internalCaller(address)(bool)
  args:
  - '0x28de4113921bd79388b0ef80a259f871977442e9'
  is: true
  says: the quote signer is in the caller list at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x28de4113921bd79388b0ef80a259f871977442e9'
  is: empty
  bytes: 0
  says: the quote signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x28de4113921bd79388b0ef80a259f871977442e9'
  min: 1
  says: the quote signer's account has sent 1,612 transactions, so it is a live key
  for:
  - evidence-2
- id: rotate
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/MagpieStargateBridgeV3.sol
  lines:
  - 43
  - 47
  has: function updateInternalCaller(address caller, bool value) external onlyOwner
  says: the owner can register or remove a caller with updateInternalCaller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: owner()(address)
  is: '0xc8d7d0bd61c5ca5a493a229f6754da5560f486ae'
  says: the owner that can change the caller list
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0xc8d7d0bd61c5ca5a493a229f6754da5560f486ae'
  is: empty
  bytes: 0
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xc8d7d0bd61c5ca5a493a229f6754da5560f486ae'
  min: 1
  says: the owner has sent 57 transactions, so its key can still act
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: used
  tx: '0x889d10afa4989b2faed5d5b834df22ae81546876ec511d74cf80290c092596f1'
  to: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  ok: true
  says: a real call to this address succeeded in block 26,369,236
  for:
  - evidence-3
  - whose
- id: sig-refused
  call: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  data: '0xe516008000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000348022600a073731dacb1ee5906aa515512fcda2074d690487a0000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48e000d4e000d9f800dec800e0c8ed0369fccf8cc7c9fdc17a9aedbeab9dbf076097cb914e9ff8d0864524868c752001a7d387fb4fc1e6d6e04940806e2e989733e4f36f6246508014a92266891b0000e06af040e4e005d1442cf800c89c51c4521e0000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20200e70300df128acb08f80100000000000000000000000000000000000000000000000000000001000276a400000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000014c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000010101060301050300df0401070080c7bbec68d12a0d1830360f8ec58fa599ba1b0e9b00070a0000000000000000000000000000000000000000000000000000000000000301aa050020dac17f958d2ee523a2206206994597c13d831ec73c6c4fc94f1493b9d76c5e4c4cdedb444d3cc0a20201d10201e503008a0201d10201e5050040865f5093f820aef2ad7abb651945e6d24276715f25bded0ad41ee06af040e780fffffffffffffffffffffffffffffffff0014001020b03020f0202110201d102007003008a05004003008a0603022503022a03023b03008a02007002004805008004000000fb0101000000004001870196019607002001cb01d1000001000001f9020200000100000202020b0000000020023e026301e5060020024a024d00000300000263026c00000000000000000000000000006a45de91b516c17cacec184506d719947613465e00000000000000000000000029219dd400f2bf60e5a23d13be72b486d40388940000000000000000000000006c9b3a74ae4779da5ca999371ee8950e8db3407f0000000000000000000000000000000000000000000005382603d92bda6ddb36000000000000000000000000000000000000000000000000000000000007a4dc00110000000000000000000000008699de5f3102ad1c97b7efd9c541446a20c06ada0000767c00000000000000000000000000030d4002b4000000000000000000000000000000000000000000000000'
  from: '0x6a45de91b516c17cacec184506d719947613465e'
  at: 26369235
  reverts_with: '0x8baa579f'
  says: the same call with the signature's recovery byte flipped reverts with InvalidSignature
  for:
  - evidence-3
- id: caller-pays
  source: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  file: contracts/libraries/LibBridge.sol
  lines:
  - 146
  - 147
  has: swapData.fromAssetAddress.transferFrom(fromAddress, address(this), swapData.amountIn);
  says: the swap takes the tokens from the address the library set, the caller in this entry
  for:
  - what
  - whose
- id: no-1271
  selector: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check to ask a signer that has code
  for:
  - notes
- id: no-proxy
  storage: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the implementation slot is empty, so this address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x73731dacb1ee5906aa515512fcda2074d690487a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns a signature's address only for empty code or an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-73731dac-2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MagpieStargateBridgeV3: a PQ-17 migration notice, kept, for the quote signer only. swapInWithMagpieSignature
    recovers the signer with ecrecover and requires internalCaller[signer]; the registered caller 0x28de4113 is
    an EOA with no code and nonce 1,612, and the owner 0xc8d7d0bd (a live EOA, nonce 57) can rotate it with updateInternalCaller.
    A real swap through that entry succeeded and the same calldata with the recovery byte flipped reverts InvalidSignature
    (0x8baa579f), so the key is what the check compares. If its account takes real code every quote it signs stops
    until the owner registers another; an EIP-7702 delegation still recovers. INFORMATIONAL, PQ-17, liveness. The
    user''s relayed path is the separate PQ-19 card of this address. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: swapInWithMagpieSignature recovers the quote's signer with ecrecover and requires the stored caller list at slot 2 to hold that address (quote-check), the registered caller 0x28de4113 has no code and 1,612 transactions, the owner 0xc8d7d0bd can rotate it with updateInternalCaller, and a real swap used the entry while the same calldata with the recovery byte flipped reverts at the caller check. The loss is only for a key holder that moves its account to real code, and the owner can register another key first, which is the PQ-17 notice."
  claims: "9ee9b4d3680f1d8bcbe1b9e8227d51e9186bbb3ee9fdc2705aeb14e569a20d3f"
related: []
---

## What happens

Magpie's bridge swaps a user's tokens on a quote signed by a key the owner has registered as a caller. If that account takes real code its signature stops recovering and the swaps it authorises revert; an EIP-7702 delegation still recovers. The owner can register another key first.

## Evidence

- The [verified source](https://etherscan.io/address/0x73731dacb1ee5906aa515512fcda2074d690487a#code) recovers the quote's signer with ecrecover and accepts it only if the stored caller list holds that address.
- The registered caller [0x28de…42e9](https://etherscan.io/address/0x28de4113921bd79388b0ef80a259f871977442e9) has no code and 1,612 transactions; the owner can replace it with updateInternalCaller.
- A real swap in [this transaction](https://etherscan.io/tx/0x889d10afa4989b2faed5d5b834df22ae81546876ec511d74cf80290c092596f1) used this entry and succeeded; the same calldata with the signature's recovery byte flipped is refused at the caller check.

## Reviewer notes

### Mechanism

swapInWithMagpieSignature (MagpieStargateBridgeV3.sol 94-97) is open to any caller and calls swapIn(swapData, true), which passes useCaller and slot 2 to LibRouter.verifySignature (153-164). There (244-255) the quote's signer is recovered with recoverSigner and the call reverts unless sload(keccak256(signer, 2)) == 1, that is unless the owner set internalCaller[signer]; fromAddress is then caller(). recoverSigner (170-173) uses ecrecover and reverts InvalidSignature when it returns the zero address. LibBridge.swapIn pulls the caller's tokens with transferFrom(fromAddress, ...) (146-147). updateInternalCaller (43-47, onlyOwner) writes the caller list. At block 26,438,999 the bridge is not paused, internalCaller[0x28de...42e9] is true, that address has no code and nonce 1,612, and the owner 0xc8d7...86ae is an EOA with nonce 57. Storage at the block: slot 0 owner, slot 1 pending owner and the pause flag packed, slot 2 the caller mapping, slot 3 weth, slot 9 the fee address, which is the layout this source compiles to.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the quote signer: the code never asks the signer, it compares the recovered address with the stored caller entry (LibRouter 244-255), and the runtime code has no isValidSignature selector.
- Ruled out: a closed path: the bridge is not paused at the block and the owner can unpause.
- Ruled out: a dead owner: 0xc8d7...86ae is an EOA with nonce 57, so updateInternalCaller can still be called.
- Ruled out: a key already migrated: 0x28de...42e9 has no code at the block and has sent 1,612 transactions.
- Ruled out: another signature path: the same call with the signature's recovery byte flipped reverts InvalidSignature (0x8baa579f), so the caller list is enforced on this address's own storage.
- Ruled out: a replay: the dossier lists none for this address, so none is cited; the cited transaction is a real call that succeeded.
- Ruled out: a gas amount fixed around the recovery: ecrecover gets all gas, so nothing fails at activation with nobody migrating.
- Ruled out: the other copy: 2 addresses run this code; this card's reads are this address's own, and this address is in use (56 calls in the 90 days to the block).
- Ruled out: a second notice on this contract, not this card: users whose own accounts take real code lose the relayed entry, which is a separate card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
