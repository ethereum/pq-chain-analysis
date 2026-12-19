---
id: compensation-13a31462-rotate-signer-before-migrating
format: 2
title: Compensation claims stop if the verifier's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the verifier's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13a31462960387b1603fba2331d560ec48fa9390'
  name: Compensation
  code: verified
  code_url: https://etherscan.io/address/0x13a31462960387b1603fba2331d560ec48fa9390#code
  copies: 1
  upgradeable: 'no'
  admin: '0x615c12c42ca8d103f1296a1795bf1fb21cb455ac'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new verifier with setVerifier before moving the current verifier key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x13a31462960387b1603fba2331d560ec48fa9390'
  file: Compensation.sol
  lines:
  - 130
  - 132
  has: require(verifier == recoveredVerifier, "bad_signature");
  says: claim recovers the signer with ecrecover and requires the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: once
  source: '0x13a31462960387b1603fba2331d560ec48fa9390'
  file: Compensation.sol
  lines:
  - 126
  - 135
  has: require(!claimed[msg.sender], "already_claimed");
  says: each caller claims once and is paid the signed amount
  for:
  - what
- id: setv
  source: '0x13a31462960387b1603fba2331d560ec48fa9390'
  file: Compensation.sol
  lines:
  - 117
  - 120
  has: function setVerifier(address newVerifier) public onlyOwner {
  says: the owner replaces the verifier by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x13a31462960387b1603fba2331d560ec48fa9390'
  file: Compensation.sol
  lines:
  - 122
  - 124
  has: function withdraw(uint256 amount) public onlyOwner {
  says: the owner can take out any amount the contract holds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13a31462960387b1603fba2331d560ec48fa9390'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - whose
- id: verifier
  call: '0x13a31462960387b1603fba2331d560ec48fa9390'
  fn: verifier()(address)
  is: '0x084550c586c884d470e5a5a0ce11554a32816487'
  says: the stored verifier key
  for:
  - what
- id: vcode
  code: '0x084550c586c884d470e5a5a0ce11554a32816487'
  is: empty
  says: the verifier has no code
  for:
  - what
- id: owner
  call: '0x13a31462960387b1603fba2331d560ec48fa9390'
  fn: owner()(address)
  is: '0x615c12c42ca8d103f1296a1795bf1fb21cb455ac'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x615c12c42ca8d103f1296a1795bf1fb21cb455ac'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x615c12c42ca8d103f1296a1795bf1fb21cb455ac'
  is: 0
  says: the owner has never sent a transaction and is presumed live
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x185eff6d806a6db7f5119bdab81651d96afd40f95ed7c527003b3d33089fdaac'
  to: '0x13a31462960387b1603fba2331d560ec48fa9390'
  ok: true
  says: a claim with the verifier's signature succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-13a31462, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Compensation: claim pays only with an ECDSA signature from the stored verifier; the owner can
    replace it with setVerifier. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares ecrecover with the stored verifier; setVerifier owner-only; verifier and owner have no code"
  claims: "51d03f3625452bc16506cf803a9fbcbe4ebd2a7015ced22f48fb00ecb69aa259"
related: []
---

## What happens

The contract pays each caller one claim in ETH, only with an ECDSA signature of the amount by its stored verifier key. If the verifier's account takes real code, every claim fails; an EIP-7702 delegation still works. The owner can replace the verifier.

## Evidence

- [claim](https://etherscan.io/address/0x13a31462960387b1603fba2331d560ec48fa9390#code) requires the ECDSA signer to equal the stored verifier; the owner changes it with setVerifier.
- [A claim](https://etherscan.io/tx/0x185eff6d806a6db7f5119bdab81651d96afd40f95ed7c527003b3d33089fdaac) that passed the signature check.

## Reviewer notes

### Mechanism

claim (lines 126-136) requires the caller has not claimed, hashes the caller and amount under the Ethereum signed-message prefix, recovers the signer with ecrecover and requires it to equal the stored verifier (line 132), then marks the caller claimed and transfers the amount to the caller. Under EIP-8151 a verifier account with real code recovers nothing and every claim reverts with bad_signature. setVerifier (lines 117-120) is onlyOwner and replaces the verifier by a direct call. At the block the verifier 0x084550c586c884d470e5a5a0ce11554a32816487 has no code (nonce 33) and the owner 0x615c12c42ca8d103f1296a1795bf1fb21cb455ac has no code and nonce 0, presumed live. The owner withdraws any amount (lines 122-124); the contract holds 0.01 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: claim has none (lines 126-136).
- Ruled out: a direct claim without the verifier's signature: claim is the only payout to callers, and withdraw is owner-only, so this is not a signed shortcut.
- Ruled out: a dead owner: the owner has no code and nonce 0; a key that has never sent a transaction is presumed live, and ownership was transferred to it from the deployer.
- Ruled out: the claimant's side: the claimant acts by its own direct call and is not recovered; payment uses a 2,300-gas transfer to the caller, which is not an EIP-8151 effect.
- Ruled out: project: no source line or team page names the team, so no project is stated.
- Ruled out: use: leads show 78 recoveries, all of this verifier, in blocks 13,775,179 to 13,775,487 (December 2021) and no call in the 90 days to the block; the contract is dormant but not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
