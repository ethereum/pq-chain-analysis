---
id: contract-cca29491-rotate-signer-before-migrating
format: 2
title: Prover set would refuse prover keys whose accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed prover moves its account to real code; the admin can enable a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  code: bytecode
  code_url: https://etherscan.io/address/0xcca294918af4849450a7a4f67c0b4c3e834bd457#code
  proxy_of: '0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2b8e0f0f525dbe75633bbeeb1f377a80495d9546'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a prover key with enableProver from the admin before that prover's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has an ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: recover-off
  call: '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0x00000000'
  says: a hash signed by key 1 (address 0x7e5f...5bdf), which is not on the prover list, is refused
  for:
  - evidence-1
  - justification
  - what
- id: recover-on
  call: '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  override:
    '0xcca294918af4849450a7a4f67c0b4c3e834bd457':
      stateDiff:
        '0xbb5d9e14ba567a82dd9e66ab4584e5281084219f29667eee81f5cb927214c5c2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x1626ba7e'
  says: with key 1's address set in the prover mapping (slot 251), the same ECDSA signature is accepted
  for:
  - evidence-1
  - justification
  - what
- id: enable-admin
  call: '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  data: '0xcb4cd0a40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2'
  is: 0x
  says: the admin can call enableProver to add a prover
  for:
  - action
  - evidence-2
  - justification
- id: enable-owner
  call: '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  data: '0xcb4cd0a40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2b8e0f0f525dbe75633bbeeb1f377a80495d9546'
  reverts: true
  says: the owner cannot call enableProver
  for:
  - action
  - evidence-2
- id: admin
  call: '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  fn: admin()(address)
  is: '0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2'
  says: the admin that manages the prover list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2'
  is: empty
  says: the admin is an account without code
  for:
  - what
- id: nonce-deploy
  nonce: '0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2'
  is: 19
  at: 21222725
  says: the admin had sent 19 transactions by the block that deployed this proxy
  for:
  - evidence-2
  - what
- id: nonce-now
  nonce: '0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2'
  is: 26
  says: the admin has sent 7 transactions since, nonces 19 to 25
  for:
  - evidence-2
  - what
- id: tx19
  tx: '0xc6090990ed192b9c85823eb75d4ac64beac3c0ad8f9bedaa17bbbb54898bec46'
  to: '0x2b8e0f0f525dbe75633bbeeb1f377a80495d9546'
  ok: true
  says: the admin's nonce-19 transaction went to the owner account
  for:
  - evidence-2
  - what
- id: tx20
  tx: '0x48c478434691599b5bb3d7ea4d2624bdbb436f547c5dca07d227e99fc4b5a4ab'
  to: '0x2b8e0f0f525dbe75633bbeeb1f377a80495d9546'
  ok: true
  says: the admin's nonce-20 transaction went to the owner account
  for:
  - evidence-2
  - what
- id: tx21
  tx: '0x148d42ffb88e20f47de9ba06a235c39f41f6af59c184afddaaf7aa05e91d6b3b'
  to: '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  ok: true
  says: the admin's nonce-21 transaction went to the TAIKO token
  for:
  - evidence-2
  - what
- id: tx22
  tx: '0x241ec05b71c39897ddd6b92afee1714d5be220c042002ed17776834a3bebdca3'
  to: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  ok: true
  says: the admin's nonce-22 transaction went to the Taiko inbox
  for:
  - evidence-2
  - what
- id: tx23
  tx: '0x09f41f5dbb84eb872d93a2961e04c3bcafed297873bd0b7bb61fddf80035cef0'
  to: '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  ok: true
  says: the admin's nonce-23 transaction went to the TAIKO token
  for:
  - evidence-2
  - what
- id: tx24
  tx: '0x0a0331e1218c528b962ee1a4e763de575a7cd0914d4a2bb707cebcb548c10f83'
  to: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  ok: true
  says: the admin's nonce-24 transaction went to the Taiko inbox
  for:
  - evidence-2
  - what
- id: tx25
  tx: '0x3aa190ba19fe6cde8e21b145d12be6f7eb8dc8b845215b84378a2d3a1e607e85'
  to: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  ok: true
  says: the admin's nonce-25 transaction went to the Taiko inbox
  for:
  - evidence-2
  - what
- id: inbox
  call: '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  fn: resolve(bytes32,bool)(address)
  args:
  - '0x7461696b6f000000000000000000000000000000000000000000000000000000'
  - true
  is: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  says: the inbox this prover set relays to
  for:
  - what
- id: inbox-impl
  storage: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  says: the inbox runs implementation 0x38dd...8187
  for:
  - what
- id: inbox-no1271
  bytecode: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  has: 1626ba7e
  absent: true
  says: the inbox's code holds no ERC-1271 selector
  for:
  - what
- id: inbox-nopropose
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proposeBlockV2(bytes,bytes)
  absent: true
  says: the inbox no longer has the proposeBlockV2 this prover set relays to
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: taiko-bal
  call: '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcca294918af4849450a7a4f67c0b4c3e834bd457'
  is: 0
  says: the proxy holds no TAIKO
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cca29491, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Taiko-style prover set proxy (unverified implementation): its ERC-1271 answer accepts an ECDSA signature
    only from a listed prover, and only the admin, an account without code, can change the list; PQ-17 migration
    notice, INFORMATIONAL. It is dormant: no prover is listed and the admin has never called it, though the admin
    can enable one. Refuter agreed with no objections; whether another contract still calls its isValidSignature
    stays open, so the card remains a candidate.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Override calls show isValidSignature accepts only an ECDSA signer in the prover mapping; only the admin can enable one, and its nonces 19-25 since deployment went elsewhere."
  claims: "5bc770b1bb17a3031c8e9235c68faccf31340ae58f3be41d5313e05d0ecaa7ce"
related: []
---

## What happens

It answers ERC-1271 for a hash signed with ECDSA by a key on its prover list; a listed key whose account takes real code stops counting, while an EIP-7702 delegation keeps working. Dormant: no prover is listed, its admin has never called it, and its inbox asks no ERC-1271.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x2f4f85d1b2dd6fa7190bdf54b1f29bae48d40bd3#code) returns the ERC-1271 value only when the ECDSA signer is on its prover list.
- Only its [admin](https://etherscan.io/address/0x1045d1dd8d5ee1a905c2b0b611f3141df04059c2) can enable a prover, and none of its transactions since deployment called this contract.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x2f4f...0bd3, whose selectors match Taiko's Ontake-era ProverSet. isValidSignature(bytes32,bytes) recovers the signer of the hash with ECDSA and returns 0x1626ba7e only when the isProver mapping (storage slot 251) holds that address: a call with a key-1 signature returns 0, and the same call with that key's mapping entry set by a state override returns the magic value. enableProver writes the mapping; a simulated call succeeds from the admin 0x1045...59c2 (an account without code, stored in slot 252) and reverts from the owner. The relay functions (proposeBlockV2, proposeBlocksV2, proveBlock, proveBlocks) are gated on msg.sender, not a signature. The admin's nonce is 19 at the deployment block 21,222,725 and 26 at block 26,438,999; its seven transactions in between (nonces 19 to 25) went to the owner, the TAIKO token and the Taiko inbox, never to this proxy, so no prover was ever enabled. The inbox 0x06a9...b19a runs 0x38dd...8187, which has no ERC-1271 selector and no proposeBlockV2 or proveBlock, so the relay functions point at functions the inbox no longer has. At the block the proxy is not paused and holds no ETH, no TAIKO and no bond in the inbox. The UUPS upgrade is owner-only; owner 0x2b8e...9546 is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for provers with code: the override calls show isValidSignature accepts only an ECDSA signer found in the mapping.
- Ruled out: not-affected because no prover is listed: the admin, an account without code, can still enable one (simulated enableProver succeeds), which reopens the path.
- Ruled out: a rated issue: no replay or gas constant is known for this code; the dossier lists no recoveries and no replays.
- Ruled out: copies: the copies table lists only this proxy running implementation 0x2f4f...0bd3.

### Questions

- The implementation is unverified; its reading rests on bytecode, selectors and simulated calls. Does any contract still ask this address's isValidSignature? Only the inbox was checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
