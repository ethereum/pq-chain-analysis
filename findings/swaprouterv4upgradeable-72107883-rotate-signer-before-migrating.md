---
id: swaprouterv4upgradeable-72107883-rotate-signer-before-migrating
format: 2
title: Swap router's access signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72107883a6df4d59662329e14f2365ba853d82c8'
  name: SwapRouterV4Upgradeable
  code: verified
  code_url: https://etherscan.io/address/0xd13f60044c4406347e776724caa3d172f4aeb02e#code
  proxy_of: '0xd13f60044c4406347e776724caa3d172f4aeb02e'
  copies: 2
  family: c477c3877999c8f901ae0a667d5ebf0c
  upgradeable: 'yes'
  admin: '0x084e44eef19b40996a14f0e0055f156ca97daef5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: recover
  source: '0xd13f60044c4406347e776724caa3d172f4aeb02e'
  file: contracts/SwapRouterV4Upgradeable.sol
  lines:
  - 366
  - 376
  has: .recover(_accessSignature) == signer,
  says: swapGenericLight requires the ECDSA-recovered address of (caller, deadline) to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xd13f60044c4406347e776724caa3d172f4aeb02e'
  file: contracts/SwapRouterV4Upgradeable.sol
  lines:
  - 161
  - 163
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: generic
  source: '0xd13f60044c4406347e776724caa3d172f4aeb02e'
  file: contracts/SwapRouterV4Upgradeable.sol
  lines:
  - 165
  - 169
  has: function swapGeneric(
  says: swapGeneric runs a whitelisted swap with no signature check
  for:
  - what
- id: pull
  source: '0xd13f60044c4406347e776724caa3d172f4aeb02e'
  file: contracts/SwapRouterV4Upgradeable.sol
  lines:
  - 459
  - 464
  has: _transferFromOrApproveTarget(
  says: the tokens swapped come from the caller
  for:
  - whose
- id: signer
  storage: '0x72107883a6df4d59662329e14f2365ba853d82c8'
  slot: 205
  is: '0x000000000000000000000000a8ab47677fe62784e39797a8e42f31d817a08c70'
  says: the stored signer is 0xa8ab47677fe62784e39797a8e42f31d817a08c70
  for:
  - action
  - what
- id: signer-code
  code: '0xa8ab47677fe62784e39797a8e42f31d817a08c70'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x72107883a6df4d59662329e14f2365ba853d82c8'
  fn: owner()(address)
  is: '0x084e44eef19b40996a14f0e0055f156ca97daef5'
  says: the owner that can call setSigner and upgrade
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x084e44eef19b40996a14f0e0055f156ca97daef5'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x084e44eef19b40996a14f0e0055f156ca97daef5'
  min: 1
  says: the owner has sent transactions
  for:
  - evidence-3
- id: tx
  tx: '0x887411c0e5a1a1530a3ea5166d8991968f5262e29da91a7eb659b9f8e4b6989e'
  to: '0x72107883a6df4d59662329e14f2365ba853d82c8'
  ok: true
  says: a real swapGenericLight call to this router succeeded
  for:
  - evidence-2
- id: replay-code
  replay: '0x887411c0e5a1a1530a3ea5166d8991968f5262e29da91a7eb659b9f8e4b6989e'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer, the signed swap reverts
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x887411c0e5a1a1530a3ea5166d8991968f5262e29da91a7eb659b9f8e4b6989e'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, the signed swap succeeds
  for:
  - what
- id: replay-8151
  replay: '0x887411c0e5a1a1530a3ea5166d8991968f5262e29da91a7eb659b9f8e4b6989e'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the signed swap succeeds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72107883, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SwapRouterV4Upgradeable: swapGenericLight accepts a caller only with an access signature recovering
    to the signer in slot 205 (no code); the owner, a live account, replaces it with setSigner. The study''s replays
    of a real signed swap succeed under EIP-8151 alone and with a 7702 delegation, and fail only with code at the
    signer. swapGeneric needs no signature but charges the fee the light path skips, so it is not the same act.
    PQ-17 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; one stored signer a live owner replaces, a PQ-17 INFORMATIONAL notice"
  claims: "9d0dd97b3d84ea9a3c78e317c2112fcf5b1dbd1879d06b53652bba96cb7ff5a9"
related: []
---

## What happens

This swap router lets a caller use swapGenericLight only with an ECDSA signature from one stored signer key. If that key's account takes real code, signed swaps revert; an EIP-7702 delegation keeps working. swapGeneric still swaps without a signature, and the owner can set a new signer.

## Evidence

- [swapGenericLight](https://etherscan.io/address/0xd13f60044c4406347e776724caa3d172f4aeb02e#code) requires the recovered signer of (caller, deadline) to equal the stored signer.
- This [signed swap](https://etherscan.io/tx/0x887411c0e5a1a1530a3ea5166d8991968f5262e29da91a7eb659b9f8e4b6989e) reverts when replayed with real code at the signer.
- [setSigner](https://etherscan.io/address/0xd13f60044c4406347e776724caa3d172f4aeb02e#code) lets the owner, an account with no code that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

The proxy delegates to SwapRouterV4Upgradeable (UUPS, owner-only upgrade, lines 119-121). swapGenericLight (lines 358-376) checks the deadline, hashes abi.encode(msg.sender, deadline) as an eth-signed message, recovers _accessSignature with OpenZeppelin ECDSA and requires the result to equal the stored signer (storage slot 205, a8ab...8c70 at the block, an account with no code and nonce 0). It then runs the same whitelisted swap as swapGeneric, without the _takeFeeProtocol call that swapGeneric makes (line 237). setSigner (lines 161-163) is onlyOwner; the owner 0x084e...aef5 has no code and nonce 2, and is also the fee recipient. A replay of a real swapGenericLight call succeeds under EIP-8151 alone and with a delegation at the signer, and reverts with real code at the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: swapGenericLight compares the ECDSA result only (lines 366-376).
- Ruled out: a failure with nobody migrating: the replay under EIP-8151 alone succeeds, and the recovery goes through OpenZeppelin ECDSA with all gas forwarded.
- Ruled out: an unset or contract signer: slot 205 holds a8ab...8c70, which has no code at the block.
- Ruled out: a dead owner: the owner has no code and nonce 2, so it can call setSigner and upgrade.
- Ruled out: a user-signature notice: the recovered address is the operator's access signer, not the caller; callers keep swapGeneric, which needs no signature.
- Ruled out: one other address runs this code (the dossier lists no copy address); this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
