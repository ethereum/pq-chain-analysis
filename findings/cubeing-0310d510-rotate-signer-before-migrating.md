---
id: cubeing-0310d510-rotate-signer-before-migrating
format: 2
title: CUBEING's mint signer must be replaced before that account takes real code
status: candidate
severity: INFORMATIONAL
justification: The mint's signer is one stored key; if its account takes real code, signed mints fail until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  name: CUBEING
  code: bytecode
  code_url: https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#code
  proxy_of: '0x792e72c78c006f72be6551d72ef2bbb637042118'
  copies: 2
  family: d907dc70337acfd8a08704f8ee74b52b
  upgradeable: 'yes'
  admin: '0xac180623f28d672ab890fb8f2b4cd7c18a4a0e62'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the stored signer with setSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: name()(string)
  is: CUBEING
  says: the collection the proxy runs is named CUBEING
  for:
  - name
- id: phases
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: getPhaseInfo(uint256)((uint256,uint256,uint256,uint256,uint256,uint256,bool,bool))
  args:
  - 0
  is:
  - 1642777200
  - 1642928400
  - 0
  - 1
  - 100
  - 14
  - true
  - false
  says: phase 0 is a closed window that demanded a signature and minted 14
  for:
  - what
- id: phases-2
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: getPhaseInfo(uint256)((uint256,uint256,uint256,uint256,uint256,uint256,bool,bool))
  args:
  - 2
  is:
  - 1674489600
  - 1690128000
  - 150000000000000000
  - 0
  - 550
  - 0
  - false
  - false
  says: the last phase has closed and does not demand a signature now
  for:
  - evidence-3
- id: signer
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: signer()(address)
  is: '0x8860293eda844b03123e640e3f9711afccec6acf'
  says: the stored signer is one address, kept in storage
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x8860293eda844b03123e640e3f9711afccec6acf'
  is: empty
  says: the signer is an account with no code, so it could take code later
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: owner()(address)
  is: '0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f'
  says: the owner that can replace the signer is one address
  for:
  - notes
- id: owner-eoa
  code: '0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f'
  is: empty
  says: the owner is an account with no code, so a live key holds it
  for:
  - notes
- id: setsigner-other
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner refuses every caller except the owner
  for:
  - evidence-1
- id: setsigner-owner
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f'
  is: 0x
  says: the owner's setSigner call goes through, so it can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-closed
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: mint(bytes)
  args:
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  reverts_with: No valid phase
  says: no phase is open, so mint stops before any signature is read
  for:
  - evidence-3
  - what
- id: sig-required
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: mint(bytes)
  args:
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  reverts_with: INVALID SIGNER
  override:
    '0x0310d51099e767c737720b3a03cbfe2df590560d':
      stateDiff:
        '0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db3d': '0x0000000000000000000000000000000000000000000000000000000077359400'
        '0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db42': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the last phase open and its signature byte set, a valid signature by another key is refused
  for:
  - evidence-2
  - justification
  - what
- id: sig-skipped
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  fn: mint(bytes)
  args:
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  reverts_with: Mismatch msg.value and price
  override:
    '0x0310d51099e767c737720b3a03cbfe2df590560d':
      stateDiff:
        '0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db3d': '0x0000000000000000000000000000000000000000000000000000000077359400'
        '0x83978b4c69c48dd978ab43fe30f077615294f938fb7f936d9eb340e51ea7db42': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call with the signature byte clear reaches the price check, so no signature was read
  for:
  - evidence-2
- id: phase2-end
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  data: '0x5ef3b31f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000077359400'
  from: '0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f'
  is: 0x
  says: the owner can move the last phase's end into the future, reopening it
  for:
  - evidence-3
  - what
- id: phase0-end
  call: '0x0310d51099e767c737720b3a03cbfe2df590560d'
  data: '0x5ef3b31f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0x73c2e7d81b7cdcdbbcce08352bd5ee16c9b15f0f'
  reverts_with: Invalid timestamp between the phase
  says: phase 0's end cannot pass phase 1's start, so phase 0 can never reopen
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0310d510, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CUBEING is an NFT collection behind an EIP-1967 proxy (implementation 0x792e72c7..., admin 0xac180623...).
    Its mint(bytes) requires a signature that must recover the signer in slot 0xca (0x8860293e..., an account with
    no code); setSigner is owner-only (owner 0x73c2e7d8..., no code) and writes that slot. INFORMATIONAL, PQ-17:
    nothing fails unless that signer''s account takes real code, and the owner can replace it first. The code is
    unverified everywhere, so the card is a candidate from bytecode and calls. Reader correction after the refuter
    agreed: the refuter showed that 0x2e155561 writes a phase''s supply field, not its signature byte, so I dropped
    the two checks that claimed otherwise and the sentence that relied on setting it; the card now says only that
    the last phase''s window can reopen, and that a signed phase would have to be added. The refuter''s agreement
    on the rest stands.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the proxy's code recovers an ECDSA signer and requires it to equal the key in storage slot 0xca (0x8860293e..., an account with no code); setSigner is owner-only (owner 0x73c2e7d8..., no code) and writes that slot; no ERC-1271 selector is in the code; no phase is open and the owner can move the last phase's end into the future. PQ-17 fits a stored key a function can replace, and INFORMATIONAL fits a notice that breaks only if the signer moves its own account to real code. No other finding covers this contract."
  claims: "9efc36277fc71a22a427c06f12e00a541ddec22461758a7cbc6cba497151ab9d"
related: []
---

## What happens

CUBEING mints NFTs in timed phases; a phase can demand a signature. That signature must recover the stored signer, which the owner can replace. A signer that takes real code stops recovering, so signed mints fail until a new key is set. No phase is open now; the owner can reopen the last window.

## Evidence

- The stored signer is 0x8860293eda844b03123e640e3f9711afccec6acf, an account with no code; setSigner, owner-only, replaces it. [Code](https://etherscan.io/address/0x792e72c78c006f72be6551d72ef2bbb637042118#code)
- With a phase open and its signature flag set, a valid signature by another key reverts INVALID SIGNER; with the flag clear the same call skips the check. [Calls](https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#readContract)
- mint reverts with No valid phase now: every phase window has closed, and the owner can move the last one into the future. [Phases](https://etherscan.io/address/0x0310d51099e767c737720b3a03cbfe2df590560d#readContract)

## Reviewer notes

### Mechanism

mint(bytes) (0x7ba0e2e7) walks the phases (a dynamic array at slot 0xcd, seven words each) and takes the first whose start and end bracket block.timestamp; with none it reverts 'No valid phase'. For a phase whose low byte at struct offset 0xc0 is non-zero it puts msg.sender into a buffer, hashes it as an Ethereum Signed Message digest, calls ECDSA.tryRecover and requires the recovered address to equal the signer read from slot 0xca, else 'INVALID SIGNER'. setSigner(address) (0x6c19e783) requires msg.sender == owner (slot 0x97) and writes slot 0xca. getPhaseInfo shows phase 0 (1642777200-1642928400, 14 minted) and phase 1 (1674482400-1674489600) with the flag set, phase 2 (1674489600-1690128000) without it. setPhaseEnd (0x5ef3b31f) moves a phase's end only up to the next phase's start, so phases 0 and 1 cannot reopen; the owner can push phase 2's end into the future, which reopens that window; phase 2 itself does not demand a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the contract makes one call to the ecrecover precompile and compares the raw 20-byte answer; no isValidSignature call exists in the code.
- Ruled out: a second signature check elsewhere: the single precompile call is reachable only from mint(bytes); reserveMint and batchMint are owner mints without one.
- Ruled out: the signed path closed for good: the owner's call to 0x5ef3b31f(2, 2000000000) succeeds, so the last phase's window can reopen; the two phases that demand a signature can never reopen, since each end is capped by the next phase's start and those starts are past, so a signed mint needs a phase the owner adds.
- Ruled out: the study's 14 recoveries (blocks 14,053,942-14,060,856) as evidence: at block 14,053,942 the proxy's implementation slot held 0xd720a878457164745d366c4ed561c687346554f8, not the code that runs now, and no replay of this code exists.
- Ruled out: verified source: Sourcify, Blockscout and Routescan hold none for the implementation 0x792e72c78c006f72be6551d72ef2bbb637042118, so everything here was read from its runtime code and from calls at the block.
- Ruled out: a value at stake here: the proxy holds no ETH and no priced token, so the loss is the mint's liveness, not funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
