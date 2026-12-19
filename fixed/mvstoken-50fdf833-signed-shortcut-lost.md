---
id: mvstoken-50fdf833-signed-shortcut-lost
format: 2
title: GENE holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops; delegate stays open by a direct call, and no tokens exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  name: MvsToken
  code: verified
  code_url: https://etherscan.io/address/0x50fdf833e3738a3776413e2294966e72ecdd165f#code
  copies: 5
  family: 8c52175b185ecc76d474920fb2e452d6
  upgradeable: 'no'
  admin: '0xea15bd096c5331c5a1392b69de3f1d8983d5db7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call delegate directly, not delegateBySig, once their account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  file: MvsToken.sol
  line: 909
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and has no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  file: MvsToken.sol
  line: 913
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
- id: direct
  source: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  file: MvsToken.sol
  lines:
  - 860
  - 861
  has: function delegate(address delegatee) external {
  says: a holder delegates their own votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - evidence-3
  - justification
  - what
- id: supply-old
  call: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  fn: totalSupply()(uint256)
  is: 0
  at: 12000000
  says: no token existed at block 12,000,000 either
  for:
  - evidence-3
- id: mint-owner-only
  source: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  file: MvsToken.sol
  line: 803
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: mint is owner-only, so the supply can start again
  for:
  - what
- id: owner-is
  call: '0x50fdf833e3738a3776413e2294966e72ecdd165f'
  fn: owner()(address)
  is: '0xea15bd096c5331c5a1392b69de3f1d8983d5db7b'
  says: the owner is this account
  for:
  - what
- id: owner-no-code
  code: '0xea15bd096c5331c5a1392b69de3f1d8983d5db7b'
  is: empty
  says: the owner has no code
  for:
  - what
- id: owner-nonce-old
  nonce: '0xea15bd096c5331c5a1392b69de3f1d8983d5db7b'
  is: 151
  at: 12000000
  says: the owner had sent 151 transactions at block 12,000,000
  for:
  - what
- id: owner-nonce-now
  nonce: '0xea15bd096c5331c5a1392b69de3f1d8983d5db7b'
  is: 151
  says: 'and still 151 at the block: it has been idle since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50fdf833, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''No token exists now'' reads as closed; the owner (0xea15bd09..., an account with no
    code, nonce 151 unchanged since before block 12,000,000) can still call mint, so say the supply is zero and
    idle but the owner can restart it (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GENE holders whose accounts take real code lose signed vote delegation. GENE holders can delegate
    their votes by an ECDSA signature or by calling delegate themselves. A holder whose account takes real code
    loses the signed path and keeps the direct one; a 7702 delegation works. The supply is zero; the idle owner
    (nonce 151 since block 12M) can still mint. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness,
    whose None. Refuter: disagree. Refuter''s objection applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers via ecrecover (MvsToken.sol:909) and delegates the signer; direct delegate(msg.sender) at 860-862 stays open."
  claims: "6f2a0c0346c81d5958470b4accda95f8510eaca364df9d0a7539ec8d12537706"
related: []
---

## What happens

GENE holders can delegate their votes by an ECDSA signature or by calling delegate themselves. A holder whose account takes real code loses the signed path and keeps the direct one; a 7702 delegation works. The supply is zero; the idle owner (nonce 151 since block 12M) can still mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x50fdf833e3738a3776413e2294966e72ecdd165f#code) recovers the signer with ecrecover and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x50fdf833e3738a3776413e2294966e72ecdd165f#code) lets a holder delegate their own votes by a direct call.
- [totalSupply](https://etherscan.io/address/0x50fdf833e3738a3776413e2294966e72ecdd165f#readContract) is zero at the block and was zero at block 12,000,000.

## Reviewer notes

### Mechanism

delegateBySig (MvsToken.sol, lines 873-914) builds the EIP-712 digest, recovers the signatory with ecrecover and calls _delegate(signatory, delegatee). delegate (lines 860-862) does the same for msg.sender, so a holder who cannot use the signed path still delegates by a direct call. Nothing is locked. The token's supply is zero at the block and at block 12,000,000. The owner, an account with no code that has sent transactions, can still call mint (line 803), so the contract is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271 path for signers with code: delegateBySig has none (lines 909-913).
- Ruled out: a way to lock funds: the contract holds no ETH and the direct delegate call stays open.
- Ruled out: a fixed-gas recovery: ecrecover is called with all gas by the compiler's default (line 909).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
