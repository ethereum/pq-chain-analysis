---
id: offchainresolver-18f9f01e-rotate-signer-before-migrating
format: 2
title: ENS offchain resolver refuses answers once a signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a listed key's account takes real code, and the owner can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33fdf5369fb96bf4a5cb2778318a06ba768db5e7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add the gateway's new signing key with setSigners before a listed signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  file: SignatureVerifier.sol
  line: 52
  has: address signer = ECDSA.recover(
  says: the gateway's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  file: OffchainResolver.sol
  line: 109
  has: 'require(signers[signer], "SignatureVerifier: Invalid sigature");'
  says: resolveWithProof returns the answer only if the recovered key is a listed signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigners
  source: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  file: OffchainResolver.sol
  lines:
  - 131
  - 136
  has: function setSigners(address[] calldata _signers) external onlyOwner
  says: the owner adds signer keys with setSigners
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  fn: owner()(address)
  is: '0x33fdf5369fb96bf4a5cb2778318a06ba768db5e7'
  says: the owner that can add signer keys
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x33fdf5369fb96bf4a5cb2778318a06ba768db5e7'
  is: empty
  says: the owner is an account without code, a live key
  for:
  - evidence-2
  - justification
- id: signer-1
  call: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  fn: signers(address)(bool)
  args:
  - '0x33fdf5369fb96bf4a5cb2778318a06ba768db5e7'
  is: true
  says: the owner's own address is a listed signer
  for:
  - evidence-2
  - what
- id: signer-2
  call: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  fn: signers(address)(bool)
  args:
  - '0xa4a1f505a812228a56db5ba780c160af68456613'
  is: true
  says: a second key is a listed signer
  for:
  - evidence-2
  - what
- id: tx-signers-1
  tx: '0x6ffc5c75e9f18bb659e83748e6b79e1211595dd442fc5bf33f842e68c704f404'
  to: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  ok: true
  says: the owner's setSigners call that listed its own address
  for:
  - evidence-2
- id: tx-signers-2
  tx: '0x110c335f1bd5cafc01bc5ba16c0a9475203925ab0eb9e42d89c8b1946d1f7c8c'
  to: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  ok: true
  says: the owner's setSigners call that listed 0xa4a1f505a812228a56db5ba780c160af68456613
  for:
  - evidence-2
- id: tx-resolver-1
  tx: '0x5c3478f94e0293a21522b35b2ae91f92532d8887a81a2548e98da107f23640b6'
  to: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  ok: true
  says: the owner set this address as resolver of 3idone.eth through the NameWrapper
  for:
  - evidence-3
- id: res-1
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x107dd6e7e933cbe4e9717c88141e436d9e1b786f09e8af8fd8332b169b0e8232'
  is: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  says: the ENS registry names this address as resolver of 3idone.eth
  for:
  - evidence-3
  - what
- id: res-2
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x8b9461919d5b5c9448c4b6f8c6f77a41885031acaf5e8941c632d8d758052e3f'
  is: '0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99'
  says: the ENS registry names this address as resolver of one3id.eth
  for:
  - evidence-3
  - what
- id: free-1
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: available(uint256)(bool)
  args:
  - '0x88488782192fd7c1517c9a2f0e0f3976714c8b908b3de51bbad091188bba051e'
  is: true
  says: the .eth registrar reports 3idone (labelhash) expired past its grace period and free to register
  for:
  - evidence-3
  - what
- id: free-2
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: available(uint256)(bool)
  args:
  - '0xdb6a47fc827a2f93609cc3979dc812109d771009e4070f55231defd96437f0ca'
  is: true
  says: the .eth registrar reports one3id (labelhash) expired past its grace period and free to register
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-18f9f01e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OffchainResolver (ENS CCIP-read): an answer is accepted only when ECDSA recovers one of its two
    listed signer keys, with no ERC-1271 path; the owner (a live account without code) can add a key with setSigners
    (which only adds). PQ-17 migration notice, re-rated LOW to INFORMATIONAL. Dormant: both names the owner pointed
    here have expired. Kept a candidate with the author''s open question (whether any other name uses this resolver,
    which needs the registry''s NewResolver logs). The refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires signers[ECDSA.recover(...)] (OffchainResolver.sol:109, SignatureVerifier.sol:52); setSigners (lines 131-136) is the owner's add-only rotation path, and both listed keys are code-free."
  claims: "100b17143474d2fc8674cff3d7e980a7082553d42f632c108194fe922806ee91"
related: []
---

## What happens

This ENS resolver accepts an offchain answer only if ECDSA recovers a key its owner listed; two keys are listed. If a listed key's account takes real code, answers it signs are refused; an EIP-7702 delegation keeps working. Both names its owner pointed here have expired.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x18f9f01e31938dfe375c5e6032bb5b0ac4bbea99#code) recovers the gateway's signature with ECDSA and requires a listed signer.
- The [owner](https://etherscan.io/address/0x33fdf5369fb96bf4a5cb2778318a06ba768db5e7) adds keys with setSigners; it listed itself and [one more key](https://etherscan.io/tx/0x110c335f1bd5cafc01bc5ba16c0a9475203925ab0eb9e42d89c8b1946d1f7c8c).
- [3idone.eth](https://etherscan.io/tx/0x5c3478f94e0293a21522b35b2ae91f92532d8887a81a2548e98da107f23640b6) and one3id.eth still name this resolver but have expired and are free to register.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the stored gateway URL. resolveWithProof decodes (result, expires, sig), hashes the request and result with this address and expires, recovers the signer with OpenZeppelin ECDSA.recover (SignatureVerifier.sol line 52, which calls the ecrecover precompile with all gas) and requires signers[signer] (OffchainResolver.sol line 109). Under EIP-8151 a listed key whose account has real code recovers nothing, ECDSA.recover reverts, and answers signed by it fail. setSigners (lines 131-136, onlyOwner) only adds keys; nothing removes one. The constructor disables initialize, so the owner set the URL and the two signers directly (setSigners txs 0x6ffc5c75... and 0x110c335f...). The owner 0x33fd...db5e7 is an EOA with nonce 13 and is itself a listed signer; 0xa4a1...6613 is an EOA with nonce 0. The owner set this resolver for 3idone.eth and one3id.eth through the NameWrapper; both .eth registrations expired (2025-08-25 and 2026-01-05) and the registrar reports both available at the block, while the ENS registry still names this resolver for both.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for signers: resolveWithProof has none (OffchainResolver.sol lines 101-111).
- Ruled out: an unused implementation: initialize is disabled in the constructor, but the owner configured this address itself with setURL and setSigners, and ENS names were pointed at it.
- Ruled out: a path closed for good: the owner is a live EOA that can still add signers and change the URL, the registry still points two names here, and anyone can register those names again.
- Ruled out: a break under EIP-8151 with nobody migrating: the recovery is the Solidity ecrecover built-in with all remaining gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: a direct path without a signature: resolveWithProof returns a result only after the signer check; there is no other way to answer a lookup.
- Ruled out: the owner's 13 transactions were found by nonce bisection: no transferOwnership, two setSigners, one setURL, two setResolver calls on the NameWrapper.

### Questions

- Does any ENS name other than 3idone.eth and one3id.eth name this address as its resolver at block 26,438,999? Only the registry's NewResolver logs (resolver not indexed) show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
