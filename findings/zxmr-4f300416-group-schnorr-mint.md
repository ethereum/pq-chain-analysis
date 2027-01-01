---
id: zxmr-4f300416-group-schnorr-mint
format: 2
title: A quantum attacker can mint a bridged Monero token that is in use
status: confirmed
severity: HIGH
justification: "A forged key signature mints without limit and dilutes every holder, and neither token nor registry can change."
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  name: "ZXMR"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f3004160e6e21239f3e356e817eb215e3366795#code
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
impact: funds-loss
action: "Deploy a token whose mint checks a post-quantum signature, and move holders to it."
evidence_level: executed
checks:
- id: registry
  call: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  fn: registry()(address)
  is: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  says: "the token reads its keys from this registry"
  for: [what, evidence-2, notes]
- id: supply
  call: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  fn: totalSupply()(uint256)
  is: 440837825504701
  says: "440.8 tokens exist at the block (12 decimals)"
  for: [evidence-3, notes]
- id: signed
  source: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  file: src/ZXMR.sol
  line: 112
  has: "_requireSigned(key, authorizeDigest(AuthorizeRoot(slot, root, lowestSlot_)), r, s);"
  says: "authorize accepts a batch only with a Schnorr signature by the slot's key"
  for: [what, evidence-1, notes]
- id: schnorr
  source: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  file: src/SchnorrLib.sol
  line: 16
  has: "return ecrecover(bytes32(N - mulmod(uint256(s), x, N)), 27, px, bytes32(N - mulmod(e, x, N))) == r;"
  says: "the Schnorr check is secp256k1 arithmetic done through ecrecover"
  for: [what, evidence-1, notes]
- id: mint
  source: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  file: src/ZXMR.sol
  lines: [127, 135]
  has: "_mint(leaf.recipient, leaf.amount - leaf.fee);"
  says: "claim mints to the recipient a signed batch names"
  for: [what, evidence-1, notes]
- id: once
  source: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  file: src/CustodyRegistry.sol
  lines: [135, 143]
  has: "if (bound != bytes32(0)) revert SlotConflict();"
  says: "the registry binds a slot's key once; a bound key can't be replaced"
  for: [justification, evidence-2, action, notes]
- id: forged
  call: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  data: "0x240ebf7600000000000000000000000000000000000000000000000000000000000f42407c2aaa5345bd8b74b59620a6e5d9b54d5a937526590c96e6f9caec16bf44683b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000b17b1e4596168b743c7841d4ee89d1bcc46588a5bf80faecb97269b5bd1b7775dd21854f73cce991a5a4797d0a0de4894e4327f00000000000000000000000000000000000000000000000000000000000002204d4343c3f5c7380962e77868f1d580233ad4a199d1cec3f0822b02d16c735ff9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000014d4343c3f5c7380962e77868f1d580233ad4a199d1cec3f0822b02d16c735ff9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x655a6fe216a861ae4341b136346b540e6cd0152c":
      stateDiff:
        "0xdf4d6c35512571360fe3b0b3043d6c154b4147737094d44ac845c2faac0cc792": "0x1e9b30571de4adf525b9a74380e43e2d43b2138379d753742666fbfc240ba667"
  is: "0x"
  says: "with a test key bound to an unused slot, that key's signature alone mints 1,000 tokens to an address it names"
  for: [what, evidence-1, justification, notes]
- id: forged-refused
  call: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  data: "0x240ebf7600000000000000000000000000000000000000000000000000000000000f42407c2aaa5345bd8b74b59620a6e5d9b54d5a937526590c96e6f9caec16bf44683b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000b17b1e4596168b743c7841d4ee89d1bcc46588a5bf80faecb97269b5bd1b7775dd21854f73cce991a5a4797d0a0de4894e4327f00000000000000000000000000000000000000000000000000000000000002204d4343c3f5c7380962e77868f1d580233ad4a199d1cec3f0822b02d16c735ff9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000014d4343c3f5c7380962e77868f1d580233ad4a199d1cec3f0822b02d16c735ff9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call is refused while that slot has no key"
  for: [what, notes]
- id: no-owner
  selector: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  fn: "owner()"
  absent: true
  says: "the token has no owner"
  for: [justification, action, notes]
- id: no-upgrade
  selector: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "and no upgrade function"
  for: [justification, action, notes]
- id: used
  tx: "0x5f4f9a35b7ed3f8da97cf5e590d2bc19fe351ef0e0712c5baf28fbe685f15377"
  to: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  ok: true
  says: "a batch was authorized and claimed here"
  for: [evidence-3, notes]
- id: batches
  logs: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  topic: "0x6c35ff376d044ecf2d585bce1920699b357342b0beccd379f8c91c98fb862956"
  from: 26710000
  to: 26720000
  count: 8
  says: "8 batches were authorized in the 10,000 blocks to the block"
  for: [what, notes]
- id: claims
  logs: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  topic: "0x2a2597539e57253dc14dea6e34b1ce2823972220f53e6ae164d44e73d8f59db4"
  from: 26710000
  to: 26720000
  count: 15
  says: "15 claims were paid in the 10,000 blocks to the block"
  for: [what, notes]
- id: burns
  logs: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  topic: "0x00b0d2ee4cf418e2a3491616d355d095ea2e2092a20189beabcc9baf13df5582"
  from: 26710000
  to: 26720000
  count: 6
  says: "6 burns were logged in the 10,000 blocks to the block"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SchnorrLib.verify is secp256k1 math via ecrecover against registry.slots, the forged run with a test key mints 1,000 zXMR, and supply reads 440.8 zXMR with 8 batches logged."
  claims: "b9a7862003dff6a680fe160539cfa7c1b449da1657ceb6e30c420e59ffe3e705"
- who: "skylenet:T-01a2d23f-2fac-728c-8fff-a25eff8e436d, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,720,000: a test key bound to an unused slot mints 1,000 zXMR through the ecrecover Schnorr check; supply is 440.8 and no owner, proxy or upgrade exists."
  claims: "2ea27725212e4763bb5f76bcd0b9849aad48e1d338d51d38623e488cb7e49d38"
related: []
---

## What happens

zXMR stands for Monero on Ethereum. It mints whatever a custody cluster's Schnorr key signs, checked with secp256k1 arithmetic through ecrecover against the key its registry holds. Someone with a quantum computer recovers that key from its public half, and mints without limit.

## Evidence

- [authorize and claim](https://etherscan.io/address/0x4f3004160e6e21239f3e356e817eb215e3366795#code) take a batch that the slot's key signed and mint what it lists; anyone may send them.
- The [registry](https://etherscan.io/address/0x655a6fe216a861ae4341b136346b540e6cd0152c#code) publishes each slot's public key and binds it once, so no key can be changed.
- The token is in use: 440.8 zXMR exist, minted in batches such as [this one](https://etherscan.io/tx/0x5f4f9a35b7ed3f8da97cf5e590d2bc19fe351ef0e0712c5baf28fbe685f15377).

## Reviewer notes

### Mechanism

claimWithAuthorization calls authorize, which reads the slot's key (the x coordinate of a secp256k1 point) from CustodyRegistry, hashes the slot, the root of the batch and a lower bound under EIP-712, and checks a Schnorr signature: one ecrecover with the key as r gives the address of sG - eP, which must equal the address of the nonce point. claim then mints a leaf of that root. The public key is in the registry's storage, so a quantum attacker needs no signature to start from. A forger can also reuse a real slot: authorize refuses only a slot below lowestSlot, which is 0 at the block. The committee's own ECDSA keys are a second way in: a forged quorum binds a new slot key. The token has no owner, proxy or upgrade. burn names a Monero address for the custody side to pay, so forged tokens compete with real holders for the same Monero.

### Checks

- eth_getCode at block 26,720,000: 9,764 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0x4f3004160e6e21239f3e356e817eb215e3366795: verified, name ZXMR
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Forgery run: a test key written into the registry for slot 1,000,000, one leaf for 1,000 zXMR; the call passes, and is refused with SlotUnbound on the real state.
- In blocks 26,710,000 to 26,720,000 it logged 8 authorized batches, 15 claims and 6 burns. Rated HIGH (step 3): a forged mint makes new tokens, and no check shows that the custodian pays Monero for a burned one. A custodian who pays by hand may refuse a forged mint. Shown payouts from a reserve would make it CRITICAL.
- The same bridge's earlier token has its own entry (contract-6a704e4c-group-schnorr-mint); this one is a new deployment with the same scheme.
- No price for Monero on chain, so the supply is stated in tokens only.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740 from skylenet's lead on that task.
- 2026-12-28: its use is now read from its logs over a range checks can re-run (#6034).
- 2027-01-01: CRITICAL to HIGH, step 3: a forged mint releases no pooled value that a check shows (#7302).
