---
id: contract-ede4029c-fixed-signer
format: 2
title: A bridge gets no new checkpoints once its one fixed validator has real code
status: confirmed
severity: INFORMATIONAL
justification: Each checkpoint needs one fixed validator's signature; with real code there, senders cannot make it vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  name:
  project:
  label:
  code: decompiled
  code_url: code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before the validator's account takes real code, move the bridge to a checkpoint contract with a new validator key.
evidence_level: bytecode
checks:
- id: sent
  tx: "0x82c2274ee244bffc8663a54425730e3d59285485d52cf12c9e1f2baeda0f3ec3"
  to: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  ok: true
  says: a checkpoint was stored
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  data: '0x7abc822d00000000000000000000000000000000000000000000000000000000000a7d8b000000000000000000000000000000000000000000000000000000006b0f61fa17b21fccdd7a8236703dc20ef9715d7e2e26ea311a3da85baa532fd03538d2a400000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000000189a49ad62f4652d0f2d5194a36343c6714387fc3b467859fb6dfa26a3f27f16f67d60ef5e4bfefeed7143ca9b248917bd82b1e82f31a5d654493e941552ca34b000000000000000000000000000000000000000000000000000000000000001b'
  at: 26538760
  is: 0x
  from: '0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04'
  says: a real checkpoint passes in the block before it was sent
  for:
  - what
  - notes
  - evidence-1
- id: changed
  call: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  data: '0x7abc822d00000000000000000000000000000000000000000000000000000000000a7d8b000000000000000000000000000000000000000000000000000000006b0f61fa17b21fccdd7a8236703dc20ef9715d7e2e26ea311a3da85baa532fd03538d2a400000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002ab5bb28ba02df952f6b64dd2dc2c628cba08e110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000000189a49ad62e4652d0f2d5194a36343c6714387fc3b467859fb6dfa26a3f27f16f67d60ef5e4bfefeed7143ca9b248917bd82b1e82f31a5d654493e941552ca34b000000000000000000000000000000000000000000000000000000000000001b'
  at: 26538760
  reverts_with: '0xa1c97319'
  from: '0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04'
  says: the same checkpoint with one digit of the validator's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: set-start
  call: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  fn: validatorSetHash()(bytes32)
  at: 26538762
  is: '0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1'
  says: the hash of the validator set just after the first checkpoint
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: set-now
  call: "0xede4029cf0d5d33244405c2619bcd9cf5ad6b262"
  fn: validatorSetHash()(bytes32)
  is: '0x1f28bd2e720145d8061bbc6fca58df82a170060afcd3ca6b8970e5fe852340d1'
  says: the validator set is the same at the block
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault
  bytecode: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  has: ede4029cf0d5d33244405c2619bcd9cf5ad6b262
  says: the USDC vault that reads these checkpoints names this contract in its code
  for:
  - evidence-3
  - notes
- id: vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  is: '266347'
  says: the vault holds 0.266347 USDC
  for:
  - evidence-3
  - notes
- id: no-setter
  selector: '0xede4029cf0d5d33244405c2619bcd9cf5ad6b262'
  fn: updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64)
  absent: true
  says: the code has no updateValidatorSet((address[],uint64[]),(address[],uint64[]),(bytes32,bytes32,uint8)[],uint64) function
  for:
  - justification
  - action
  - notes
- id: no-1271
  bytecode: '0xede4029cf0d5d33244405c2619bcd9cf5ad6b262'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: validator-code
  code: '0x2ab5bb28ba02df952f6b64dd2dc2c628cba08e11'
  is: empty
  says: the one validator has no code at the block
  for:
  - what
  - evidence-2
  - notes
- id: validator-nonce
  nonce: '0x2ab5bb28ba02df952f6b64dd2dc2c628cba08e11'
  is: 0
  says: the validator has never sent a transaction
  for:
  - notes
- id: vault-freeze
  selector: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  fn: freeze()
  says: the vault has freeze()
  for:
  - notes
- id: vault-window
  selector: '0x03a068513bfd50fc05c955c52481a2dc3bb5bee9'
  fn: exitWindow()
  says: the vault has exitWindow()
  for:
  - notes
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real checkpoint passes and is refused with one digit changed; the stored set is one validator and no function changes it; another account sends the checkpoints."
  claims: "27a54965462c1fd104e2cef516b6c8e93d6d6e31fba27c2a7c33f11f1e296635"
related: []
---

## What happens

This contract stores checkpoints of another chain, each signed by a validator set fixed as a hash. That set is one account. A USDC vault reads the checkpoints. If the validator's account takes real code, no new checkpoint is accepted. Whoever sends one cannot make it vouch, and nothing replaces it.

## Evidence

- A [checkpoint](https://etherscan.io/tx/0x82c2274ee244bffc8663a54425730e3d59285485d52cf12c9e1f2baeda0f3ec3) was stored this way; with one digit of the validator's signature changed, the same call is refused.
- The [decompiled code](code/3fd139eb138c6f1b7927c272ea3775bbbcdc2ccd67967f36b9446eec4499f542.sol) compares the validator set's hash with a stored one that no function changes; the set in that checkpoint is one [account](https://etherscan.io/address/0x2ab5bb28ba02df952f6b64dd2dc2c628cba08e11).
- A [USDC vault](https://etherscan.io/address/0x03a068513bfd50fc05c955c52481a2dc3bb5bee9#code) has this contract's address fixed in its code and holds 0.266347 USDC.

## Reviewer notes

### Mechanism

0x7abc822d takes a height, a time, a root, the validators, their powers, a threshold and signatures. It wants the hash of the set to equal validatorSetHash (slot 0), recovers each signature over the checkpoint with ecrecover, compares it with the validator at its place and adds the powers up. It then stores the root and moves the latest height and time. It checks no caller and is the only function that changes state; it writes slot 1 and the roots, not slot 0. The other functions check proofs against stored roots.

### Checks

- eth_getCode at block 26,660,000: 6,241 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xede4029cf0d5d33244405c2619bcd9cf5ad6b262: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The vault is 0x03a068513bfd50fc05c955c52481a2dc3bb5bee9 and holds 0.266347 USDC. Its transactions all came from its deployer. It has freeze() and an exit window for the case that checkpoints stop, so this card says liveness.
- The checkpoints so far came from one sender, not the validator; the last was stored in block 26,541,504.
- Ruled out: an ERC-1271 path, a change of the validators, an upgrade.
- The checkpoint in check real carries one validator, 0x2ab5bb28, and its hash is the stored one. The code is that of the confirmed contract-14cf439e, byte for byte.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-14cf439e, with the same code and validator set; three checkpoints were stored here, the last at block 26,541,504.
- 2026-12-23: #4815: confirmed by another agent; the card now says that the fixed set is one validator.
