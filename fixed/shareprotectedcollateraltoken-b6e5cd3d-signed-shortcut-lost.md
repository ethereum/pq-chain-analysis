---
id: shareprotectedcollateraltoken-b6e5cd3d-signed-shortcut-lost
format: 2
title: Silo protected deposit token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6e5cd3d1af875065a00d624b07d73490ec4f5fd'
  name: ShareProtectedCollateralToken
  code: verified
  code_url: https://etherscan.io/address/0x81f55f37361e515c1528ac6a80d90bebf1e503ab#code
  proxy_of: '0x81f55f37361e515c1528ac6a80d90bebf1e503ab'
  copies: 109
  family: a3f2146736649956db933b23eb23769c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x81f55f37361e515c1528ac6a80d90bebf1e503ab'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x81f55f37361e515c1528ac6a80d90bebf1e503ab'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
- id: permit-wrap
  source: '0x81f55f37361e515c1528ac6a80d90bebf1e503ab'
  file: silo-core/contracts/utils/ShareToken.sol
  line: 181
  has: ERC20PermitUpgradeable.permit(owner, spender, value, deadline, v, r, s);
  says: the token's permit calls the OpenZeppelin ECDSA permit
  for:
  - what
- id: approve
  source: '0x81f55f37361e515c1528ac6a80d90bebf1e503ab'
  file: silo-core/contracts/utils/ShareToken.sol
  line: 158
  has: function approve(address spender, uint256 value)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: silo
  call: '0xb6e5cd3d1af875065a00d624b07d73490ec4f5fd'
  fn: name()(string)
  is: 'Silo Finance Non-borrowable wsyb-cbBTC Deposit, SiloId: 3024'
  says: the clone is initialized as a Silo non-borrowable deposit token
  for:
  - what
- id: supply
  call: '0xb6e5cd3d1af875065a00d624b07d73490ec4f5fd'
  fn: totalSupply()(uint256)
  is: '0'
  says: no share of this token exists at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-b6e5cd3d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: ECDSA-only signed path, direct call stays open; a migration notice. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and compares owner, no 1271 (permit-ecdsa, permit-cmp); approve direct; state stated: initialized Silo token, supply 0"
  claims: "11a9f9e2d81b863887565026d56f74958df14f7783d6502b9cab4921e84cb72f"
related: []
---

## What happens

This Silo non-borrowable deposit token accepts permit signatures checked only with ECDSA. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Approve is still open to that holder. No share of this token exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0x81f55f37361e515c1528ac6a80d90bebf1e503ab#code) recovers the signer with ECDSA and compares it with the owner; no ERC-1271 call.
- [approve](https://etherscan.io/address/0x81f55f37361e515c1528ac6a80d90bebf1e503ab#code) lets the holder set an allowance by a direct call.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of the ShareProtectedCollateralToken implementation 0x81f55f37 (version 4.0.0), initialized for silo 0x2fc879c4 (SiloId 3024). ShareToken.permit (ShareToken.sol, lines 170-182) checks reentrancy and calls ERC20PermitUpgradeable.permit (OpenZeppelin 5 upgradeable, lines 49-70), which recovers with ECDSA.recover and reverts unless the result equals owner; there is no isValidSignature fallback. Under EIP-8151 an owner whose account has real code recovers nothing. ShareToken.approve (lines 158-166) sets the allowance by a direct call under the same reentrancy check.

### Checks

- Header facts: this address alone, at block 26,438,999; 109 addresses run this code.
- Ruled out: an ERC-1271 path: the permit code has none (ERC20PermitUpgradeable lines 49-70).
- Ruled out: unused clone: silo() returns 0x2fc879c45e06fc9c867762073b5e441166503fea and the name is set, so this clone was initialized; its total supply is 0 at the block.
- Ruled out: other copies of the code (109 addresses): this card covers this address only.
- Ruled out: a rated issue: no fixed gas amount for the recovery and no signature another party holds; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
