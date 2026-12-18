---
id: v3dutchorderreactor-b75bb4c7-rotate-signer-before-migrating
format: 2
title: V3 Dutch orders stop filling if their cosigner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a cosigner moves its account to real code; a new order can name a new cosigner before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  name: V3DutchOrderReactor
  code: verified
  code_url: https://etherscan.io/address/0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3#code
  copies: 3
  family: dda85e24e03cbfa80e6e5e4950693d47
  upgradeable: 'no'
  admin: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 308
impact: liveness
action: Tell cosigners to move to a new key before their account takes real code; orders naming the old key cannot
  fill after.
evidence_level: source
checks:
- id: verify
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: src/lib/CosignerLib.sol
  lines:
  - 18
  - 21
  has: address signer = ECDSA.recover(data, cosignature); if (cosigner != signer) revert InvalidCosignature();
  says: the cosignature is recovered with ECDSA and must equal the order's cosigner; no contract signer is asked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: src/reactors/V3DutchOrderReactor.sol
  line: 159
  has: CosignerLib.verify(order.cosigner, order.cosignerDigest(orderHash), order.cosignature);
  says: every V3 order is checked against the cosigner it names before it resolves
  for:
  - what
- id: ecdsa
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, given all the gas
  for:
  - what
- id: orderhash
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: src/lib/V3DutchOrderLib.sol
  lines:
  - 199
  - 209
  has: ORDER_TYPE_HASH, order.info.hash(), order.cosigner,
  says: the cosigner is part of the order hash the swapper signs, so each new order can name a new one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: witness
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: src/reactors/V3DutchOrderReactor.sol
  lines:
  - 84
  - 91
  has: order.info.swapper, order.hash, V3DutchOrderLib.PERMIT2_ORDER_TYPE, order.sig
  says: the swapper's Permit2 witness signature covers the order hash, which names the cosigner
  for:
  - evidence-2
  - what
- id: before-transfer
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: src/reactors/BaseReactor.sol
  lines:
  - 45
  - 50
  has: resolvedOrders[0] = resolve(order); _prepare(resolvedOrders); _fill(resolvedOrders);
  says: the order is resolved, and its cosignature checked, before any input token moves
  for:
  - what
- id: no-1271
  bytecode: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  has: 1626ba7e
  absent: true
  says: the reactor's runtime code carries no ERC-1271 selector
  for:
  - evidence-1
- id: cosigner-code
  code: '0x5669fc30bd5b86287c8c0da140fd401b34aa7f7c'
  is: empty
  bytes: 0
  says: the cosigner the fills name has no code at the block
  for:
  - action
- id: cosigner-nonce
  nonce: '0x5669fc30bd5b86287c8c0da140fd401b34aa7f7c'
  is: 0
  says: 'that cosigner has never sent a transaction: it only signs off chain'
  for:
  - notes
- id: fill-tx
  tx: '0x4cc19b1380220bc61a22c169f2c1d94056b52bcc22794fa301592c0bfe400aeb'
  to: '0x41dee1855293e4450cd67459047f372d4d818143'
  ok: true
  says: a transaction succeeded at block 26,436,635, where this reactor emitted Fill
  for:
  - evidence-3
- id: fill-log
  logs: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  topic: '0x78ad7ec0e9f89e74012afa58738b6b661c024cb0fd185ee2f616c0a28924bd66'
  from: 26434700
  to: 26436699
  min: 1
  says: this reactor emitted Fill in the two thousand blocks before the block
  for:
  - evidence-3
- id: owner
  call: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  fn: owner()(address)
  is: '0x21835332cbdf1b3530fae9f6cd66feb9477dfc02'
  says: the reactor's owner is the Safe 0x21835332
  for:
  - notes
- id: permit2
  call: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  fn: permit2()(address)
  is: '0x31c2f6fcff4f8759b3bd5bf0e1084a055615c768'
  says: the swapper's own signature is checked by Permit2
  for:
  - notes
- id: permit2-1271
  source: '0x31c2f6fcff4f8759b3bd5bf0e1084a055615c768'
  file: contracts/libraries/SignatureVerification.sol
  line: 43
  has: IERC1271(claimedSigner).isValidSignature(hash, signature)
  says: Permit2 asks a swapper whose account has code through ERC-1271
  for:
  - notes
- id: fee-zero
  call: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  fn: feeController()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no fee controller is set, so fee injection is skipped
  for:
  - notes
- id: own-code
  code: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  is: contract
  bytes: 18619
  says: the reactor runs its own code, not an EIP-7702 delegation
  for:
  - notes
- id: setfee
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: src/base/ProtocolFees.sol
  lines:
  - 106
  - 110
  has: function setProtocolFeeController(address _newFeeController) external onlyOwner
  says: the owner can replace the fee controller; it is unset at the block
  for:
  - notes
- id: transferown
  source: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  file: lib/solmate/src/auth/Owned.sol
  line: 39
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: ownership can only be transferred by the current owner
  for:
  - notes
- id: impl-slot
  storage: '0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is zero: the reactor is not a proxy'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b75bb4c7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: V3DutchOrderReactor, verified source: every V3 order the reactor fills carries a 65-byte ECDSA cosignature
    that CosignerLib.verify recovers to the cosigner the order names, checked in resolve before _prepare and _fill,
    with no ERC-1271 path. A cosigner whose account takes real code stops recovering and orders naming it cannot
    fill; the swapper signs a new order naming another cosigner, and a delegation still cosigns. The refuter agreed
    with three notes: the cosigner is a per-order field rather than a stored key, so PQ-17 is the closest fit and
    the same reading was accepted for the confirmed MultiReactorRouter card; the Fill log check spans two thousand
    blocks, and the refuter read the receipt to tie the cited transaction to the only Fill in its block; and the
    fork behaviour rests on the EIP-8151 rule rather than a replay, which the card''s notes say because the record
    holds no run of a fill here. Live use: last fill at block 26,436,635 through executor 0x41dee185 with cosigner
    0x5669fc30 (no code, nonce 0), 308 calls in 90 days. project and label left empty because no check names the
    team. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CosignerLib.verify recovers with ECDSA and reverts unless the signer equals the order's cosigner, the cosigner sits in the signed order hash, and no ERC-1271 selector exists in the code."
  claims: "c50ebc6459c1ae8dcb5200ca7f2287f3af68456a984762be56cd5cbcd1c57533"
related: []
---

## What happens

Each V3 order this reactor fills carries an ECDSA cosignature that must recover to the cosigner it names, checked before tokens move. A cosigner whose account takes real code stops recovering, so orders naming it cannot fill; the swapper signs a new one. An EIP-7702 delegation still cosigns.

## Evidence

- [CosignerLib.verify](https://etherscan.io/address/0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3#code) recovers with ECDSA and reverts unless the signer equals the order's cosigner; it asks no contract signer.
- The [order hash](https://etherscan.io/address/0xb75bb4c7aaacfa400758bf024c2ffefe17c9cbe3#code) the swapper signs includes the cosigner, so a new order can name a new one.
- A [fill](https://etherscan.io/tx/0x4cc19b1380220bc61a22c169f2c1d94056b52bcc22794fa301592c0bfe400aeb) through this reactor succeeded on 2026-11-17; the reactor emitted Fill in that block.

## Reviewer notes

### Mechanism

BaseReactor.execute (lines 45-51) calls resolve before _prepare and _fill. V3DutchOrderReactor.resolve (lines 56-80) calls _validateOrder (lines 154-160), which checks the deadline and then CosignerLib.verify(order.cosigner, order.cosignerDigest(orderHash), order.cosignature) (line 159). CosignerLib.verify (lines 18-21) recovers with OpenZeppelin ECDSA.recover, the ecrecover precompile given all the gas (ECDSA.sol line 142), and reverts InvalidCosignature unless the recovered address equals order.cosigner; the runtime code carries no ERC-1271 selector. order.cosigner is part of the order hash (V3DutchOrderLib lines 199-209) and the swapper's Permit2 witness signature covers that hash (V3DutchOrderReactor lines 84-91), so the swapper names the cosigner and a new order names a new one. Input tokens move only in _prepare (BaseReactor lines 148-160), after resolve, so a failed cosignature reverts the fill before any token moves. At block 26,438,999 the reactor is not a proxy (the EIP-1967 implementation slot is zero), owner is Safe 0x21835332, feeController is zero, and the owner's only settings on this path are setProtocolFeeController and transferOwnership; nothing pauses or windows the fill. The fills in the window come through executor 0x41Dee185 and name cosigner 0x5669fc30, an account with no code and nonce 0. 308 calls reached the reactor in the 90 days to the block, the last on 2026-11-17.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a cosigner with real code: CosignerLib.verify has none (lines 18-21), and the runtime code carries no ERC-1271 selector.
- Ruled out: the swapper's own signature: Permit2 (0x31c2f6fc) asks a swapper whose account has code through ERC-1271 (SignatureVerification.sol line 43), so this notice is not about swappers.
- Ruled out: a fixed gas amount on the recovery: ECDSA.tryRecover calls ecrecover with all gas (ECDSA.sol line 142).
- Ruled out: a wrong verdict read from a failed recovery: the code reverts, it does not treat a missing address as a fact.
- Ruled out: a cosigner that already has code: 0x5669fc30 has no code and nonce 0 at the block, so its cosignatures recover today.
- Ruled out: a closed path: no pause or window guards the fill, and the reactor emitted Fill at block 26,436,635, the last before the block.
- Ruled out: a replay with real code at the cosigner: the study's replay record holds no run of a fill here, so the card rests on source.
- Ruled out: the other two addresses that run this code: this address is in use itself (fills and 308 calls in 90 days), so the card is about it; each copy is its own row.
- Ruled out: the study's scan calling the code unverified: Blockscout verifies it (2026-08-04) and the source read at the block is that verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
