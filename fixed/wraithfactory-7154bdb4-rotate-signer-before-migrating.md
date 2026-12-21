---
id: wraithfactory-7154bdb4-rotate-signer-before-migrating
format: 2
title: Wraith token launches stop if the platform signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the platform signer's account takes real code, and the owner can set a fresh
  signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  name: WraithFactory
  code: verified
  code_url: https://etherscan.io/address/0x7154bdb4ec035e2df33dd1850c21cca3462cb973#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8a4b7bfb50bca4c1a1c43310ce7ac24b1f0034e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the quote signer key with setSigner before moving that signer account to real code.
evidence_level: source
checks:
- id: quote
  source: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  file: src/WraithFactory.sol
  line: 558
  has: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
  says: a launch verifies the platform signer's signature with plain ECDSA against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: creator
  source: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  file: src/WraithFactory.sol
  line: 557
  has: SignatureChecker.isValidSignatureNow(creator, creatorDigest(lh), creatorSig)
  says: the creator's signature is checked through the creator's account, asked by ERC-1271 when it holds code
  for:
  - notes
- id: launchfn
  source: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  file: src/WraithFactory.sol
  lines:
  - 496
  - 499
  has: onlyRelayer
  says: launch is the relayer's call and requires the platform signer's signature inside it
  for:
  - what
- id: setsigner
  source: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  file: src/WraithFactory.sol
  lines:
  - 303
  - 305
  has: function setSigner(address s) external onlyOwner {
  says: the owner can replace the stored signer with a new address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-key
  call: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  fn: signer()(address)
  is: '0xa8a4b7bfb50bca4c1a1c43310ce7ac24b1f0034e'
  says: the stored platform signer at the block
  for:
  - what
- id: owner-key
  call: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  fn: owner()(address)
  is: '0xa8a4b7bfb50bca4c1a1c43310ce7ac24b1f0034e'
  says: the owner that may set a new signer, the same address as the stored signer
  for:
  - action
  - justification
  - what
- id: key-plain
  code: '0xa8a4b7bfb50bca4c1a1c43310ce7ac24b1f0034e'
  is: empty
  says: the signer's account holds no code at the block, so launches still pass
  for:
  - action
  - what
- id: open
  call: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  fn: paused()(bool)
  is: false
  says: launches are not paused at the block
  for:
  - notes
- id: cancel-src
  source: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  file: src/WraithFactory.sol
  lines:
  - 461
  - 466
  has: if (msg.sender != e.creator) revert NotCreator();
  says: a pending deposit is cancelled by its creator directly, with no signature
  for:
  - what
- id: reclaim-src
  source: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  file: src/WraithFactory.sol
  lines:
  - 482
  - 488
  has: if (block.timestamp <= e.deadline) revert TooEarly();
  says: a stalled deposit is reclaimed by its creator after the deadline, with no signature
  for:
  - what
- id: launch-ran
  tx: '0xd37714d1c4e7a38c97944994b2db33c18aef3081882579d291a0b74e4b8f4106'
  to: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  ok: true
  says: a launch call to this factory succeeded
  for:
  - evidence-2
- id: launch-event
  logs: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  topic: '0xb5f0783796bd9eba057faa903f5b593290f121581ec0e6edd9df121fa1e71c9b'
  from: 26293373
  to: 26293373
  has: '0x000000000000000000000000a8a4b7bfb50bca4c1a1c43310ce7ac24b1f0034e'
  says: the factory emitted its launch event for a launch by that key in the same block
  for:
  - evidence-2
- id: signer-then
  call: '0x7154bdb4ec035e2df33dd1850c21cca3462cb973'
  fn: signer()(address)
  is: '0xa8a4b7bfb50bca4c1a1c43310ce7ac24b1f0034e'
  at: 26293373
  says: the stored signer was already this key when that launch succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7154bdb4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WraithFactory (verified source, 807 lines): the only signature checks are the creator''s, through
    the ERC-1271-aware SignatureChecker, and the platform quote''s, through bare ECDSA.recover against the stored
    signer (lines 557-558); _deploy is reachable only from launch, so every token launch needs that quote signature.
    Correcting the old row''s note: only setSigner (owner-only) replaces the key — setRelayer and setRelayerFeeBps
    do not touch it. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — launches revert once the signer''s
    account takes real code, until the owner stores a fresh key; an EIP-7702 delegation keeps working, and creator
    signatures keep working through ERC-1271. State at the block: not paused, /bin/bash held, escrowed deposits
    stay refundable by their creators without signatures; signer, owner and relayer are one live codeless EOA (nonce
    26) that signed both roles of the two traced successful launches. No project claimed (only a wraith.live URI
    inside launch calldata). Author and refuter agree (16 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran clean: line 558 is a bare ECDSA.recover against the stored signer; setSigner (owner-only) is its only writer; path live (paused false, key has no code); no duplicate."
  claims: "22c0c68a713f4c09bb2590c5891a7d8877de96389a8e404f53925eea49971691"
related: []
---

## What happens

Each token launch needs a signature from one stored platform signer, checked with plain ECDSA. That signer's account holds no code today; when it takes real code, launches stop until the owner sets a fresh signer. Escrowed deposits stay refundable by their creators without any signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x7154bdb4ec035e2df33dd1850c21cca3462cb973#code) recovers the platform signer's signature with plain ECDSA and compares it with the stored signer.
- A [launch](https://etherscan.io/tx/0xd37714d1c4e7a38c97944994b2db33c18aef3081882579d291a0b74e4b8f4106) succeeded with a quote signature from the key that is the stored signer today.

## Reviewer notes

### Mechanism

launch (lines 496-534) is the relayer's entry (onlyRelayer, line 266) and calls _verify (lines 553-559). The creator's signature is checked with SignatureChecker.isValidSignatureNow (line 557): an account with code is asked through ERC-1271 (SignatureChecker.sol, lines 22-30), so a creator who migrates keeps a path. The platform signer's signature is checked with a bare ECDSA.recover compared with the stored signer (line 558); the library's recover reverts when the precompile returns nothing, which under EIP-8151 happens for every account with real code, so every launch reverts with BadSignature. The only writer of signer after the constructor is setSigner (lines 303-306), owner-only. At the pinned block owner, signer, relayer and treasury are the same address 0xa8a4b7bfb50bca4c1a1c43310ce7ac24b1f0034e, an EOA with no code and 26 transactions; paused is false, the remotes are locked, and two tokens have been launched. The key signed both roles of the traced launches: creator and quote signer of its own launches. Under EIP-8151, that account taking real code stops every launch until the owner sets a fresh key; the escrow paths (deposit, cancel, begin, reclaim) compare msg.sender and hold no signature check. The study's scan of this code records one precompile call with no fixed gas, so no activation-day gas row applies here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The creator's signature has an ERC-1271 path for accounts with code (SignatureChecker.isValidSignatureNow, line 557); only the platform signer's quote check is bare ECDSA.
- Ruled out: The quote check has no ERC-1271 fallback and no code-size branch: a bare recovery compared with the stored signer (line 558).
- Ruled out: The key is set and plain: signer() is 0xa8a4…034e, whose code is empty at the block, so the fault is reachable and not already broken.
- Ruled out: The path is open: paused is false, and a launch succeeded at block 26,293,373 with signer() already this key (read at that block).
- Ruled out: The relayer is the same EOA as the signer, but launch checks the quote by recovery, not by caller, so a direct call does not bypass it.
- Ruled out: Not a rechecked signature: the quote is verified inside the same launch call that uses it, so no signature another party already holds is voided later.
- Ruled out: No activation-day failure of its own: the scan records no fixed gas amount for the precompile call, and the dossier lists no replay for this family.
- Ruled out: The hook, token, key and deployer code behind its launches holds no signature recovery; the only ECDSA check in this system is the factory's quote check.
- Ruled out: One address runs this code (no copies); the hook holds the factory address in storage and checks its calls by sender, not by signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
