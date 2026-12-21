---
id: yearnv3vault-3c427368-signed-shortcut-lost
format: 2
title: Koto USDC vault share permits stop working for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c4273685324b7cf2284aee72c23659b4fe3e53f'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0x3c4273685324b7cf2284aee72c23659b4fe3e53f#code
  copies: 1
value:
  usd: 500
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit once the holder's account takes real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x3c4273685324b7cf2284aee72c23659b4fe3e53f'
  file: YearnV3Vault.vy
  lines:
  - 1876
  - 1898
  has: return self._permit(owner, spender, amount, deadline, v, r, s)
  says: the external permit function hands the signature to _permit
  for:
  - what
- id: ecrecover
  source: '0x3c4273685324b7cf2284aee72c23659b4fe3e53f'
  file: YearnV3Vault.vy
  lines:
  - 389
  - 391
  has: ) == owner, "invalid signature"
  says: _permit requires the ECDSA-recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3c4273685324b7cf2284aee72c23659b4fe3e53f'
  file: YearnV3Vault.vy
  lines:
  - 1821
  - 1829
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x3c4273685324b7cf2284aee72c23659b4fe3e53f'
  fn: totalSupply()(uint256)
  is: '500000000'
  says: the vault has 500000000 shares outstanding
  for:
  - whose
- id: rm-shares
  call: '0x3c4273685324b7cf2284aee72c23659b4fe3e53f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x946eF43867225695E29241813A8F41519634B36b'
  is: '500000000'
  says: the vault's role manager holds every share
  for:
  - whose
- id: rm
  call: '0x3c4273685324b7cf2284aee72c23659b4fe3e53f'
  fn: role_manager()(address)
  is: '0x946eF43867225695E29241813A8F41519634B36b'
  says: this address is the vault's role manager
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c427368, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn V3 (3.0.1) vault ''Koto USDC Vault'': share permit accepts only an ECDSA signature recovering
    the owner, no ERC-1271; direct approve stays. PQ-19, INFORMATIONAL (re-rated from LOW). All shares held by the
    role manager (an account with no code), so the operator''s. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _permit asserts ecrecover == owner with no ERC-1271 branch (YearnV3Vault.vy:389-391); approve, increaseAllowance and decreaseAllowance set the caller's allowance directly"
  claims: "5cd57bc1811b75f22c07bbaeddc0ef5c599e75c0141780d7ef01eb7c3b5c078f"
related: []
---

## What happens

This Yearn V3 vault lets a share holder approve a spender with an ECDSA-signed permit, which must recover the holder's own address. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps working, and a direct approve call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x3c4273685324b7cf2284aee72c23659b4fe3e53f#code) requires the recovered address to equal the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (lines 1876-1898) calls _permit (lines 361-396), which builds the EIP-712 digest with the holder's nonce and asserts that ecrecover of the signature equals owner (lines 389-391), then sets the allowance. There is no ERC-1271 branch, so under EIP-8151 an owner whose account has real code cannot pass. approve (lines 1821-1829) sets allowance[msg.sender][spender] without a signature, and increaseAllowance and decreaseAllowance do the same, so the act stays open by a direct call. At the block the vault holds 500 USDC as idle assets (totalIdle 500000000, totalDebt 0), its share supply is 500000000, and all of it is held by its role manager, an address with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature call; _permit compares only the ecrecover result with owner (lines 389-391).
- Ruled out: unused code: the vault is deployed with a constructor, not behind a proxy, and holds 500 USDC against 500000000 shares at the block.
- Ruled out: a rated issue: nothing locks or pays on the signature, and the source has no fixed gas amount for the recovery (it uses Vyper's ecrecover builtin, which forwards the gas it needs); the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
