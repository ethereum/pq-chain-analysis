---
id: contract-bc6f7519-rotate-signer-before-migrating
format: 2
title: Vesting claims stop if the signing key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc6f75192f9d7e85421c28442f963b4e8af298dd#code
  proxy_of: '0x3d085515e54c8fdcdf9e2d3cc803fe0d4bf55653'
  copies: 38
  family: 9e7f43e4ff09ee0132159e220b91557e
  upgradeable: config-only
  admin: '0x1e4f84ca9e994382b664480846ef5d111bf5148c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAssignedSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: clone
  code: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  is: contract
  bytes: 45
  says: the address is a 45-byte clone
  for:
  - upgradeable
- id: cloneimpl
  bytecode: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  has: 3d085515e54c8fdcdf9e2d3cc803fe0d4bf55653
  says: the clone delegates to fixed code at 0x3d08…5653
  for:
  - notes
- id: claimtx
  tx: '0xf070bd5ba9cb8ed5ea6c91286a43dc1f201e105abb200aeac76099ac3b93fcf0'
  to: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  ok: true
  says: a signed claim to this address succeeded
  for:
  - evidence-1
  - what
  - whose
- id: released
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  fn: released(address)(uint256)
  args:
  - '0xc900e36e99f7fa3507a09e91babf4c62ce66e155'
  is: '1980005147741236111111111'
  says: the claiming account has been paid about 1.98 million BOOST
  for:
  - evidence-1
  - whose
- id: signer
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  fn: assignedSigner()(address)
  is: '0x5f9b8103e8ef8ff0159e4a17d707f8aaba44416e'
  says: the stored signer key
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x5f9b8103e8ef8ff0159e4a17d707f8aaba44416e'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: sigok
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  data: '0x24f8382700000000000000000000000000000000000000000003d9a32491b7d58cdc0000000000000000000000000000c900e36e99f7fa3507a09e91babf4c62ce66e155000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000416b45eb196ee872169ef174ca59e230b18b4b0d252017542b57cace89c3ad2201566d6d7b41c11002563a7f22660f4cfeccf6c629ad5a578b1e4958f4445185ae1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc900e36e99f7fa3507a09e91babf4c62ce66e155'
  reverts_with: '0xe450d38c'
  says: the claim's original signature passes the check at the block; the call fails only on the token transfer
  for:
  - what
- id: sigcheck
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  data: '0x24f8382700000000000000000000000000000000000000000003d9a32491b7d58cdc0000000000000000000000000000c900e36e99f7fa3507a09e91babf4c62ce66e155000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000416b45eb196ee872169ef174ca59e230b18b4b0d252017542b57cace89c3ad2201566d6d7b41c11002563a7f22660f4cfeccf6c629ad5a578b1e4958f4445185ae1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc900e36e99f7fa3507a09e91babf4c62ce66e155'
  override:
    '0xbc6f75192f9d7e85421c28442f963b4e8af298dd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Unauthorized request!
  says: 'with another address stored as signer (slot 6), the same signature is refused: the recovered address is
    compared with the stored key'
  for:
  - evidence-1
  - justification
  - what
- id: setter
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  data: '0x8dca68500000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1e4f84ca9e994382b664480846ef5d111bf5148c'
  is: 0x
  says: the owner can set a new signer
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: notowner
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  data: '0x8dca68500000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5f9b8103e8ef8ff0159e4a17d707f8aaba44416e'
  reverts_with: '0x118cdaa7'
  says: an account other than the owner cannot set the signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  fn: owner()(address)
  is: '0x1e4f84ca9e994382b664480846ef5d111bf5148c'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1e4f84ca9e994382b664480846ef5d111bf5148c'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x1e4f84ca9e994382b664480846ef5d111bf5148c'
  min: 49
  says: the owner account has sent transactions
  for:
  - notes
- id: noupgrade
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x3d085515e54c8fdcdf9e2d3cc803fe0d4bf55653'
  - 0x
  from: '0x1e4f84ca9e994382b664480846ef5d111bf5148c'
  reverts_with: '0xe07c8dba'
  says: even the owner cannot upgrade the code behind the clone
  for:
  - upgradeable
- id: bal
  call: '0xbe7e12b2e128bc955a0130ffb168f031d7dd8d58'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  is: '19994852258763888888889'
  says: the BOOST the contract holds
  for:
  - what
- id: symbol
  call: '0xbe7e12b2e128bc955a0130ffb168f031d7dd8d58'
  fn: symbol()(string)
  is: BOOST
  says: the token's symbol
  for:
  - evidence-1
  - what
- id: token
  call: '0xbc6f75192f9d7e85421c28442f963b4e8af298dd'
  fn: token()(address)
  is: '0xbe7e12b2e128bc955a0130ffb168f031d7dd8d58'
  says: the token this contract pays out
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc6f7519, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card presents claims as live, but the only signed request on record cannot pay (2,674,535
    BOOST owed, 19,995 held, reverts ERC20InsufficientBalance), vesting ended and nothing called in 90 days; the
    card should state the contract is dormant/underfunded and that the signer (or a top-up) could restart it (the
    card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified 45-byte clone of a BOOST vesting contract pays claims on requests signed by its
    stored signer (slot 6, shown by a state-override call that refuses the same signature with another signer);
    the owner, a live account, replaces it with setAssignedSigner. PQ-17 migration notice, INFORMATIONAL (was LOW),
    bytecode evidence. Correction after the refuter''s objection: What happens no longer presents claims as paying
    today; it says the contract holds about 19,995 BOOST, too little for the latest signed request, which fails
    on the transfer (check sigok), and the question on funding was dropped as answered. Open questions: who holds
    the signer key, and which other tokens it holds; the card stays a candidate.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; the state-override call shows the stored signer decides, the owner can replace it; bytecode evidence, open question kept, INFORMATIONAL notice"
  claims: "5bc7b14559c29f9dd557f8f7c868fe5d5438361a9a6faf52fded67e8e3296ce7"
related: []
---

## What happens

This vesting contract pays BOOST on requests signed by its stored signer key. If that signer's account takes real code, claims fail until the owner sets a new key. It holds about 19,995 BOOST, too little for the latest signed request, which fails on the transfer.

## Evidence

- [A claim](https://etherscan.io/tx/0xf070bd5ba9cb8ed5ea6c91286a43dc1f201e105abb200aeac76099ac3b93fcf0) paid about 1.98 million BOOST on a request signed by the stored signer key.
- The [owner](https://etherscan.io/address/0x1e4f84ca9e994382b664480846ef5d111bf5148c), an account without code, can replace the signer with setAssignedSigner; others cannot.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of fixed code at 0x3d08…5653 (unverified). claim((uint256 amount,address account),bytes sig) recovers the signer of the request and compares it with the address in storage slot 6 (assignedSigner(), 0x5f9b…416e, an account with no code). With the original signature at the block, the call gets past the signature and fails only on the token transfer (ERC20InsufficientBalance); with slot 6 replaced by another address it reverts 'Unauthorized request!'. A different caller gets 'Wrong account'. Under EIP-8151 a signer with real code recovers nothing, so every claim would revert 'Unauthorized request!'. setAssignedSigner is owner-only (OwnableUnauthorizedAccount for others) and succeeds from the owner 0x1e4f…148c, an account with no code and 49 transactions. upgradeToAndCall reverts UUPSUnauthorizedCallContext even from the owner, because the clone's EIP-1967 slot is empty, so the code cannot be upgraded; only the signer setting can change.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: none seen in the decompiled code, and the override call shows a plain comparison with the stored address.
- Ruled out: a direct path without signature: claim is the only payout function among the selectors; no owner sweep selector is present.
- Ruled out: the family's replay 0x77ffc885… goes to 0x892b73…fba0, other code; it is not this address's transaction and is not cited.
- Ruled out: nothing breaks under EIP-8151 alone: the signer has no code, and the recovery forwards all gas (no gas constant found by the scan).
- Ruled out: 37 other addresses run the same code; this card covers this address only.

### Questions

- Who holds the signer key 0x5f9b…416e (the team's backend or another party)?
- Which other tokens has this address received? Only the BOOST balance was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
