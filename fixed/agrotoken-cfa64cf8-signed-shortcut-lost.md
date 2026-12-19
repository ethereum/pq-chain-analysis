---
id: agrotoken-cfa64cf8-signed-shortcut-lost
format: 2
title: AgroToken holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed delegation only by moving its account to real code, and the direct call
  still delegates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  name: AgroToken
  code: verified
  code_url: https://etherscan.io/address/0xcfa64cf86065a98078b42a2a6db46a355e23c750#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b40aa89923bf7bf66a5b62ec73463210fa11982'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell AGRO holders that the signed delegation stops once an account takes real code; a direct delegate call
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  file: AgroToken.sol
  line: 909
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory of the EIP-712 delegation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: zero-rejected
  source: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  file: AgroToken.sol
  line: 910
  has: require(signatory != address(0)
  says: the signed delegation reverts when the recovery returns no address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-delegates
  source: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  file: AgroToken.sol
  lines:
  - 911
  - 913
  has: return _delegate(signatory, delegatee);
  says: the recovered signatory becomes the delegator, after its nonce and expiry pass
  for:
  - evidence-1
  - what
- id: direct
  source: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  file: AgroToken.sol
  lines:
  - 860
  - 861
  has: return _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegate by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the token''s supply is zero at the block: nothing has been minted'
  for:
  - what
- id: no-1271
  selector: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: name-token
  call: '0xcfa64cf86065a98078b42a2a6db46a355e23c750'
  fn: name()(string)
  is: AgroToken
  says: the token's on-chain name is AgroToken, the name the study's tables give
  for:
  - notes
- id: owner-code
  code: '0x7b40aa89923bf7bf66a5b62ec73463210fa11982'
  is: empty
  says: the owner that may mint holds no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cfa64cf8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AgroToken (AGRO), a dormant Compound-style governance token: delegateBySig delegates whoever the
    ECDSA recovery returns and rejects zero recovery, beside a direct delegate; supply is 0 at the block and the
    only restart is owner mint (owner 0x7b401982 a live EOA). PQ-19 migration notice, INFORMATIONAL, confirmed,
    no open questions; project and label left unstated (nothing verified names a team). Refuter agreed (10 checks,
    full cold source read).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "931d3d3869d9f6e9637c9555fc0e086b228b4894465350acf0cb1a17ab5c22d5"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA and rejects zero recovery; the direct delegate call needs no signature; no AGRO has been minted so no holder relies on the signed path yet"
  claims: "931d3d3869d9f6e9637c9555fc0e086b228b4894465350acf0cb1a17ab5c22d5"
related: []
---

## What happens

A holder sets which address its votes follow by a direct call or by a signature anyone can relay. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. The direct call still works, and no AGRO has been minted, so no holder relies on the signed path yet.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xcfa64cf86065a98078b42a2a6db46a355e23c750#code) recovers the signatory with ECDSA and delegates the signatory's votes; it rejects a zero recovery and never asks the signatory's account.
- [delegate](https://etherscan.io/address/0xcfa64cf86065a98078b42a2a6db46a355e23c750#code) sets the caller's own delegate without a signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 873-914) hashes the EIP-712 domain (token name, chain id, this address) and a Delegation(delegatee, nonce, expiry) struct, recovers the signatory with ecrecover (line 909), rejects a zero result (line 910), requires the stated nonce to equal the signatory's counter and the expiry to have not passed (lines 911-912), then sets the signatory's delegate and moves its vote checkpoints (line 913, _delegate at lines 975-985). The direct delegate(address) (lines 860-861) does the same for msg.sender. It is the only signature path: one ecrecover in the file, no permit, no call to any signer's account. Under EIP-8151 a recovery of an account that holds real code returns nothing, so line 910 reverts and the signed path stops for that holder; an EIP-7702 delegation still recovers. The supply is zero at the block and mint is the owner's alone (lines 803-806); the owner is an account with no code, so the token starts only if that account mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path beside the recovery: the code holds no isValidSignature selector (no-1271) and the file's only signature check is the recovery in delegateBySig.
- Ruled out: The signed path is not closed: it has no pause, owner gate or cap; its guards are the zero-address, nonce and expiry checks (lines 910-912), and the caller picks the nonce and expiry in the call.
- Ruled out: The address is not implementation code: the tool's read at the block shows no delegation, no EIP-1967 slot and no upgrade selector, and the on-chain name is AgroToken (name-token), the token the study's tables describe.
- Ruled out: No real transaction is cited: the study's tables hold no call to this address in the 90 days before the block, and the dossier lists no replay for it.
- Ruled out: The token is dormant, not retired: the supply is zero (supply) and the owner can still mint, so the notice stands for the token's holders once it starts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
