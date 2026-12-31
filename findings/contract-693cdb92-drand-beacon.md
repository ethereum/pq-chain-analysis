---
id: contract-693cdb92-drand-beacon
format: 2
title: Drand round checker uses a BLS key a quantum computer can recover
status: confirmed
severity: LOW
justification: A recovered drand key foresees rounds, but nothing found relies on this checker; its one user has finished.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  name: SieveDrand
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd#code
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
  txs_90d: 1
  last: 2026-11-01
impact: liveness
action: Build no new contract on this checker; use a post-quantum randomness source, since its key cannot change.
evidence_level: source
checks:
- id: name
  source: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  file: SieveDrand.sol
  line: 50
  has: "contract SieveDrand {"
  says: the verified source declares SieveDrand
  for: [name]
- id: verify-fn
  source: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  file: SieveDrand.sol
  line: 167
  has: "function verify(uint256 round, bytes calldata sig) external view returns (bool valid) {"
  says: verify checks a round's signature and returns true or false
  for: [what, evidence-1]
- id: pairing
  source: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  file: SieveDrand.sol
  line: 202
  has: "let s := staticcall(gas(), 0x0f, b, 0x300, 0x00, 0x20)"
  says: verify makes one call to the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: map-to-g1
  source: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  file: SieveDrand.sol
  line: 240
  has: "if iszero(staticcall(gas(), 0x10, u, 0x40, q, 0x80)) { ok := 0 }"
  says: and hashes the round to G1 with the map-to-G1 precompile 0x10
  for: [what, evidence-1]
- id: dst
  source: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  file: SieveDrand.sol
  line: 76
  has: 'bytes private constant DST_PRIME = "BLS_SIG_BLS12381G1_XMD:SHA-256_SSWU_RO_NUL_+";'
  says: the domain tag is drand's BLS signature suite
  for: [what, evidence-1]
- id: key-immutable
  source: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  file: SieveDrand.sol
  line: 79
  has: "bytes32 private immutable KEYW0;"
  says: the group key is held in immutables, set once at construction
  for: [justification, action, notes]
- id: key-set-once
  source: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  file: SieveDrand.sol
  line: 120
  has: "KEYW0 = key[0]; KEYW1 = key[1]; KEYW2 = key[2]; KEYW3 = key[3];"
  says: only the constructor writes the key
  for: [justification, notes]
- id: no-proxy
  storage: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
- id: user
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 693cdb922c25202a6e0c5e80c98ce7b0f40671bd
  says: a pot game holds this checker's address in its code
  for: [evidence-2, what]
- id: user-asks-once
  source: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  file: SieveBook.sol
  lines: [276, 284]
  has: "if (armBlock != 0) revert AlreadyArmed();"
  says: the game checks a round only in arm, which refuses to run once it has run
  for: [evidence-2, what, justification, notes]
- id: user-done
  call: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: "armBlock()(uint64)"
  is: 26322845
  says: arm ran at block 26,322,845, so the game never asks this checker again
  for: [evidence-2, what, justification, notes]
- id: key-x1
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 03cf0f2896adee7eb8b5f01fcad39122
  says: the first word of the pinned G2 key is quicknet's x coordinate
  for: [notes]
- id: key-x2
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 12c437e0073e911fb90022d3e760183c
  says: and its second x word
  for: [notes]
- id: key-y1
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 0d1fec758c921cc22b0e17e63aaf4bcb
  says: the first y word of the same key
  for: [notes]
- id: key-y2
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a
  says: and its second y word
  for: [notes]
- id: quicknet-key
  source: "0x9ab9cbee8c5824882ea207ae7f2bb578d27c95a3"
  file: DrandQuicknet.sol
  lines: [48, 54]
  has: "quicknet group public key (G2)"
  says: the verified DrandQuicknet pins the same four words as drand quicknet's G2 key
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Its four G2 words are the quicknet key the verified DrandQuicknet pins (DrandQuicknet.sol 48-54), the pairing and map-to-G1 calls are in the code, and there is no proxy or owner: MEDIUM as an immutable public verifier."
  claims: "4de08b1b85fde7d6c064226a35ef1be9537853db8f49ee0c20480f08131a0a06"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SieveDrand.verify (167) pairs with 0x0f (202) after map-to-G1 0x10 (240); the quicknet key is in immutables set only by the constructor, and no function writes state."
  claims: "182b0a7f68a80406a7484b1e726643575efe409c9cc38c9726b49362ca40e61f"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW fits 'nothing can be taken through the check': the game's arm() (its only DRAND.verify call, lines 276-284) ran at 26,322,845 and now reverts AlreadyArmed; no other reader is shown."
  claims: "4dafe4ee624b81bb2bae2fb0c395ecc7e553cee835de0c00c4d1f19361113f50"
related: []
---

## What happens

This contract checks drand rounds with a BLS12-381 pairing against drand's public key. A quantum computer recovers drand's secret key and knows every round in advance. Today nobody is known to depend on it: the one contract that used it, a pot game, took its only round in November 2026.

## Evidence

- Its [verified source](https://etherscan.io/address/0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd#code) checks a round with the BLS12-381 pairing and map-to-G1 precompiles under the BLS signature domain tag.
- The one contract that used it, a [pot game](https://etherscan.io/address/0xac10e7132e2fb3e72751873d760f3bed4ddc56b3#code), checks a single round, did so at block 26,322,845, and refuses to do it again.

## Reviewer notes

### Mechanism

From the verified source (SieveDrand): verify(round, sig) decompresses the 48-byte G1 signature, hashes sha256(round) to G1 under RFC 9380 (map-to-G1 0x10, line 240) and accepts iff e(-sig, G2) * e(H(round), key) == 1 in one pairing call (0x0f, line 202). The G2 key is eight immutables written only by the constructor (lines 79-86, 120-121); there is no owner, no setter and no proxy slot, so the key cannot change. Its one caller was 0xac10...56b3, once, at block 26,322,845; that game's card was removed (#6670), since its draw is over. Rated LOW: nothing can be taken through the check. A new contract that adopts it would be a finding of its own.

### Checks

- Block 26,588,000: the source lines above, the key words in the runtime code (immutables) and the empty implementation slot.
- Activity from XATU traces of the 90 days to the block.
- Who relies on it: Xatu, from its creation (26,322,789) to block 26,740,000. The game is the only contract created with its address in the code, and the only caller. A contract that keeps the address in storage and never called it would not show.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-09: question settled at block 26,588,000: the four G2 words in its code are exactly the quicknet key the verified DrandQuicknet (0x9ab9cbee) pins from drand's own chain info, so the rounds it checks are quicknet's.
- 2026-12-09: confirmed MEDIUM: a public, immutable round checker whose key cannot change.
- 2026-12-13: re-read against its verified source (#2313): code verified, name SieveDrand, precompile and tag bytecode checks replaced with source checks; the key-word checks stay, since immutables appear only in the runtime code. MEDIUM stands; whose emptied (holds $0).
- 2026-12-30: MEDIUM to LOW and impact to liveness (step 1): its one user, the pot game, took its only round before this block (#6670).
