---
id: ultimatetokenownable-0c62a70d-signed-shortcut-lost
format: 2
title: Euroc token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0c62a70d7dcf28302e54493d40bb5aba9cd3ec71"
  name: UltimateTokenOwnable
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a505b75847a5728bd352c493587ab67f6dd8ec6#code
  proxy_of: "0x1a505b75847a5728bd352c493587ab67f6dd8ec6"
  copies: 23
  family: "0x47a6466dfdcd895ab88fb127936a320351dbc036792bbd9b80d2f71748ee2917"
  upgradeable: "no"
  admin: "0xc94388520cfc3a7ac7c4e48eff2a49ab42927d91"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: "0x1a505b75847a5728bd352c493587ab67f6dd8ec6"
  has: "1626ba7e"
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
  - evidence-1
  - what
- id: permit-src
  source: "0x1a505b75847a5728bd352c493587ab67f6dd8ec6"
  file: "node_modules/solady/src/tokens/ERC20.sol"
  lines:
  - 443
  - 456
  has: "let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)"
  says: permit recovers the signer with the ecrecover precompile alone and requires it to equal the named owner
  for:
  - notes
  - evidence-1
  - justification
  - what
- id: approve-src
  source: "0x1a505b75847a5728bd352c493587ab67f6dd8ec6"
  file: "node_modules/solady/src/tokens/ERC20.sol"
  lines:
  - 198
  - 203
  has: "mstore(0x00, caller())"
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - notes
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: "0x0c62a70d7dcf28302e54493d40bb5aba9cd3ec71"
  fn: symbol()(string)
  is: "€"
  says: the token's symbol
  for:
  - what
  - name
- id: supply
  call: "0x0c62a70d7dcf28302e54493d40bb5aba9cd3ec71"
  fn: totalSupply()(uint256)
  is: "10000000000000000000000"
  says: the token has a nonzero supply at this address, so it is in use
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit calls ecrecover and requires the named owner (443-456), no ERC-1271; approve (198-203) is not overridden. Team not established, project left empty (#209, 17:39)."
  claims: "b98a014ba11a94be3f60e1f904c8bedca788590d9ae453cf684e17771afb6821"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open to anyone.

## Evidence

- [permit](https://etherscan.io/address/0x1a505b75847a5728bd352c493587ab67f6dd8ec6#code) recovers the signer with the ecrecover precompile alone and requires it to equal the named owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x1a505b75847a5728bd352c493587ab67f6dd8ec6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The clone runs Solady's ERC20 (via UltimateTokenOwnable). permit builds an EIP-712 digest and calls the ecrecover precompile directly in assembly (lines 443-448), then reverts (InvalidPermit) unless the returned address equals the named owner (454-456); no ERC-1271 branch exists anywhere in this path. approve (198-203) stores the allowance keyed by caller(), the plain transaction sender, with no signature at all. No isValidSignature selector (0x1626ba7e) is present in the implementation. Under EIP-8151 the ecrecover precompile returns nothing for an account with real code, so permit stops for such a holder; a delegated account still recovers, and approve is unaffected either way.

### Checks

- Header facts: this address alone, at block 26,590,000; 23 addresses run this code.
- Ruled out: an ERC-1271 or code-first path for holders with code: no such selector or branch exists in the implementation; the ecrecover staticcall and its direct comparison with `owner` are the whole check.
- Ruled out: an unused copy: totalSupply() is 10,000 EUROC (base units 1e22 at 18 decimals), symbol €.
- Ruled out: a stored-key reading (PQ-17): permit recovers the message's own named owner argument, not a fixed operator key; any holder can use it for itself, and the direct call (approve) stays open, so this is a lost shortcut, not a notice about replacing a stored signer.

### History

- 2026-12-09: scaffolded and judged from the verified source and on-chain calls.
- 2026-12-09: checked by parithosh:01a257b2-46d3; the team that runs it is not established, so `project` stays empty and the team question is dropped (the lead on #209, 17:39).
