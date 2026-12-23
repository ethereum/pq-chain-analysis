---
id: vortexbridge-a740fc61-rotate-signer-before-migrating
format: 2
title: Vortex bridge signers must rotate keys before accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the stored signer set is replaceable by its stored
  admin.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  name: VortexBridge
  code: bytecode
  code_url: https://etherscan.io/address/0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce93d4321b8badd61908f8b884f72d612608b662'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace a signer key through the bridge's admin functions before that signer's account takes real code.
evidence_level: executed
checks:
- id: deposit
  tx: '0x9fec281ab5109bdee9da683ed11e7f3d32cd90fea2fdea01bc96fa825e312c18'
  to: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  ok: true
  says: a user's deposit call to the bridge succeeded
  for:
  - what
- id: withdrawtx
  tx: '0xb71a29691e1ce31f4fd6cca6fdca579dd7e63f9c2a8840407746b049a56d3b3c'
  to: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  ok: true
  says: the signed release call succeeded and paid the depositor
  for:
  - evidence-1
- id: depositlog
  logs: '0xcdb232d7fc5d300dc7fad4eb6da77920c64de229'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26226945
  to: 26226945
  has: '0x000000000000000000000000a740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  says: the token's transfer event in the deposit's block names the bridge as recipient
  for:
  - whose
- id: withdrawlog
  logs: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  topic: '0x8b1927e0809f1e7682bb8c52fafe4c0445fea47afef60dd27e037e91fd104d2e'
  from: 26227475
  to: 26227475
  has: '0x000000000000000000000000dbfbe4c7a8425858d2642f98aa619ed4ce6faddd'
  says: the bridge's own release event for that depositor is in the release transaction's block
  for:
  - whose
- id: replay
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  data: '0x709e4de8000000000000000000000000000000000000000000000000000000000000000100f7a53e64752c2082eeb69487f902e2e34fdc615d5e8813b6000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cdb232d7fc5d300dc7fad4eb6da77920c64de229000000000000000000000000dbfbe4c7a8425858d2642f98aa619ed4ce6faddd0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000006ad640ba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000414c6e5de7cf85a6e05203218c12d9c7e058075f59c23e7ac8c5d19e4a04effda8117a4425c5f00b8c5997f042037e59b082f50fe07af27d8b4499bb7066df7d171c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041984dbf0c1545cf4ec6c7ffe101e4d821e474b68dc127512434cab7780c44fd2a774a3c287c0a406affe8847e186acdbac24cbfde52d5420b4024e88fae29e29c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ede623a5bdf14818b7c184254c97f0b7f72d38bf336a5ebd3b624da31831caa9173fd32ac63ef1b066b396a03c5e0c54d3ee8292e6d7e4eab36f08b5dc326ce81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26227474
  is: 0x
  says: the same signed release call succeeds as a read-only call one block before the real one
  for:
  - evidence-1
  - what
- id: badsig
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  data: '0x709e4de8000000000000000000000000000000000000000000000000000000000000000100f7a53e64752c2082eeb69487f902e2e34fdc615d5e8813b6000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cdb232d7fc5d300dc7fad4eb6da77920c64de229000000000000000000000000dbfbe4c7a8425858d2642f98aa619ed4ce6faddd0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000006ad640ba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000410c6e5de7cf85a6e05203218c12d9c7e058075f59c23e7ac8c5d19e4a04effda8117a4425c5f00b8c5997f042037e59b082f50fe07af27d8b4499bb7066df7d171c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041984dbf0c1545cf4ec6c7ffe101e4d821e474b68dc127512434cab7780c44fd2a774a3c287c0a406affe8847e186acdbac24cbfde52d5420b4024e88fae29e29c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ede623a5bdf14818b7c184254c97f0b7f72d38bf336a5ebd3b624da31831caa9173fd32ac63ef1b066b396a03c5e0c54d3ee8292e6d7e4eab36f08b5dc326ce81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26227474
  reverts_with: '0x61330e93'
  says: 'with one signature byte flipped the same call reverts: the recovered signer is not in the stored set'
  for:
  - evidence-1
  - what
- id: threshold3
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  fn: threshold()(uint8)
  is: 3
  says: the release's threshold query answers 3
  for:
  - evidence-3
  - what
- id: setsize
  storage: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  slot: '3'
  is: 3
  says: the storage slot that holds the stored signer set's length reads 3
  for:
  - evidence-3
  - what
- id: pausednow
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  fn: paused()(bool)
  is: true
  says: the bridge reports itself paused at the review block
  for:
  - evidence-3
  - what
- id: pauserevert
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  data: '0x709e4de8000000000000000000000000000000000000000000000000000000000000000100f7a53e64752c2082eeb69487f902e2e34fdc615d5e8813b6000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cdb232d7fc5d300dc7fad4eb6da77920c64de229000000000000000000000000dbfbe4c7a8425858d2642f98aa619ed4ce6faddd0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000006ad640ba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000414c6e5de7cf85a6e05203218c12d9c7e058075f59c23e7ac8c5d19e4a04effda8117a4425c5f00b8c5997f042037e59b082f50fe07af27d8b4499bb7066df7d171c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041984dbf0c1545cf4ec6c7ffe101e4d821e474b68dc127512434cab7780c44fd2a774a3c287c0a406affe8847e186acdbac24cbfde52d5420b4024e88fae29e29c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ede623a5bdf14818b7c184254c97f0b7f72d38bf336a5ebd3b624da31831caa9173fd32ac63ef1b066b396a03c5e0c54d3ee8292e6d7e4eab36f08b5dc326ce81b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x1309a563'
  says: re-running the same signed release at the review block reverts with the contract's paused error
  for:
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  is: 0
  says: the bridge holds no ether at the review block
  for:
  - what
- id: tok0
  call: '0xcdb232d7fc5d300dc7fad4eb6da77920c64de229'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  is: 0
  says: the bridge holds none of the token its deposit and release flows used
  for:
  - what
- id: val1
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  fn: isValidator(address)(bool)
  args:
  - '0x293d37442a6cbf8e318ff1b5878bc1348ea36cc0'
  is: true
  says: the first address recovered in the real release is flagged in the stored signer set
  for:
  - evidence-1
- id: val2
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  fn: isValidator(address)(bool)
  args:
  - '0x5536192bb043867a0c1ab2f45a574e4547ecdb62'
  is: true
  says: the second address recovered in the real release is flagged in the stored signer set
  for:
  - evidence-1
- id: val3
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  fn: isValidator(address)(bool)
  args:
  - '0xbe96941c4ea14758e124473fed0fe1ace1c3d808'
  is: true
  says: the third address recovered in the real release is flagged in the stored signer set
  for:
  - evidence-1
- id: sgn1
  code: '0x293d37442a6cbf8e318ff1b5878bc1348ea36cc0'
  is: empty
  says: the first signer key is a plain address at the review block
  for:
  - notes
- id: sgn2
  code: '0x5536192bb043867a0c1ab2f45a574e4547ecdb62'
  is: empty
  says: the second signer key is a plain address at the review block
  for:
  - notes
- id: sgn3
  code: '0xbe96941c4ea14758e124473fed0fe1ace1c3d808'
  is: empty
  says: the third signer key is a plain address at the review block
  for:
  - notes
- id: adminaddr
  call: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  fn: admin()(address)
  is: '0xce93d4321b8badd61908f8b884f72d612608b662'
  says: the stored admin address that can change the signer set reads this contract
  for:
  - action
  - justification
- id: admincontract
  code: '0xce93d4321b8badd61908f8b884f72d612608b662'
  is: contract
  bytes: 7683
  says: the admin address is a live contract with role-granting functions, not a dead address
  for:
  - notes
- id: loopcheck
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x6001600160a01b03811660009081526004602052604090205460ff16155b15613bd0576040516361330e9360e01b81'
  says: the release loop reads the stored-set flag for each recovered address and reverts with 0x61330e93 when it
    is not set
  for:
  - evidence-2
  - what
- id: setadd
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x81166000818152600460209081526040808320805460ff19166001908117909155'
  says: one function marks an address in the stored signer set (and appends it to the array at slot 3)
  for:
  - action
  - evidence-2
  - justification
- id: setclear
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x6001600160a01b0381166000908152600460205260408120805460ff19169055'
  says: the other function clears an address from the stored signer set
  for:
  - action
  - evidence-2
  - justification
- id: admgate1
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x600d54600160501b90046001600160a01b0316331461204d'
  says: the add function requires the caller to equal the admin address packed at bits 80+ of slot 13
  for:
  - action
  - justification
- id: admgate2
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x600d54600160501b90046001600160a01b03163314611cfa'
  says: the remove function requires the caller to equal the admin address packed at bits 80+ of slot 13
  for:
  - action
  - justification
- id: fullgas
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x6080810185905260019060a0016020604051602081039080840390855afa'
  says: the signature recovery is a static call carrying all remaining gas, not a fixed 3,000
  for:
  - what
- id: sbound
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'
  says: the recovery enforces the standard ECDSA s-value bound
  for:
  - notes
- id: no1271
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - evidence-2
  - what
- id: eip712
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f'
  says: signatures are verified over a structured EIP-712 digest
  for:
  - notes
- id: codename
  bytecode: '0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17'
  has: '0x566f72746578427269646765'
  says: the deployed code contains the string VortexBridge
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a740fc61, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vortex test bridge (bytecode evidence, card stays a candidate): a depositor''s tokens release
    only when three stored signer addresses sign with ECDSA (threshold 3 over a set of 3, distinct-signature behavior
    proven by the refuter''s rebuilt calldata: two valid signatures revert, duplicate entries revert at the stored-set
    check), with no ERC-1271 fallback and full-gas recovery. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice
    — one un-rotated key stops every release until the admin replaces the set; the rotation is add-first-then-remove
    (removing one of three alone reverts BadConfig), and the refuter proved the admin path works (addValidator and
    unpause succeed impersonating the stored admin, others revert NotAdmin). Dormancy stated: the bridge is paused
    at the block, holds no ether and none of its TEST token, and whether an unpause alone restarts releases is open
    (a simulated unpause still reverts with an error found in none of the code involved). Open questions kept: who
    holds the roles in the admin contract, and which tokens the bridge ever received (logs). Author and refuter
    agree (30 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check in the brief returned ok: threshold 3 over a stored set of 3 signers, no ERC-1271 branch, admin-gated set add/remove, so a migrated key stops releases until replaced."
  claims: "402cc536ae271c51d99b96ff12407c3d940214ca608b825ced1602879c2d50b1"
related: []
---

## What happens

The bridge releases a depositor's tokens when three stored signer addresses sign the release with ECDSA. A signer whose account takes real code stops verifying, and one migrated key stops every release. At the review block the bridge is paused; it holds no ether and none of the deposited token.

## Evidence

- A [signed release](https://etherscan.io/tx/0xb71a29691e1ce31f4fd6cca6fdca579dd7e63f9c2a8840407746b049a56d3b3c) succeeded; with one signature byte flipped, the same call reverts at the set check.
- The [code](https://etherscan.io/address/0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17#code) requires every recovered signer to be in a stored set its admin replaces; there is no ERC-1271 fallback.
- The same [code](https://etherscan.io/address/0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17#code) needs a threshold of 3 signatures over a set of 3 addresses; the bridge is paused at the review block.

## Reviewer notes

### Mechanism

The release function (selector 0x709e4de8) requires the pause flag (a bit of slot 13) to be clear, then deadline, chain and token checks. It hashes the release fields over an EIP-712 domain fixing this contract's address and chain, marks the digest used, and loops over the 65-byte signatures: each is recovered with the ECDSA precompile passing all remaining gas (no fixed 3,000-gas call), and the recovered address must be flagged in the stored signer mapping (slot 4, read as keccak(address,4)); otherwise the call reverts with error 0x61330e93. The signature count must reach the threshold, which reads 3; the stored set (an address array with its length in slot 3, here 3) holds 3 addresses, so all three must sign. It then transfers the token. Deposits take no signature. Two functions (selectors 0x4d238c8e and 0x40a141ff) add and remove addresses in the stored set - the only writers of that mapping in the code - and both require the caller to equal the admin address at bits 80+ of slot 13, which reads 0xce93d4321b8badd61908f8b884f72d612608b662, a contract with role-granting functions. The recovery has no ERC-1271 branch (selector 0x1626ba7e is absent), so a signer whose account holds real code stops counting until the set is changed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed 3,000-gas recovery: the recovery call passes all remaining gas (fullgas), so the release does not fail from the new recovery price by itself.
- Ruled out: An ERC-1271 path for signers with code: selector 0x1626ba7e is absent (no1271), and a recovered address outside the stored set reverts (badsig).
- Ruled out: A rated signature finding rather than a notice: the release is checked once, when its holder submits it, and the set can change without the signer migrating.
- Ruled out: Unused address or a copy: a standalone bridge (not a proxy, one address in its family) with a real deposit and release.
- Ruled out: Another contract verifying on its behalf: the release loop recovers itself (loopcheck); the code's one verifier-like call goes to a stub answering false for every address.
- Ruled out: A second recovery path: the code has one recovery site, on the release path; deposits take no signature.
- Ruled out: Holds-value claims beyond what was read: no ether and none of the token its flows used (eth0, tok0); other tokens need its logs.

### Questions

- Who holds the roles of the admin contract 0xce93d4321b8badd61908f8b884f72d612608b662, which can replace the signer set: needs its role-grant logs.
- Whether an unpause alone restarts releases: a simulation with the pause flag cleared still reverts with error data 0x203d82d8, absent from all the code involved.
- Which tokens the bridge has ever received (its transfer logs); this card names only the token its own flows used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
