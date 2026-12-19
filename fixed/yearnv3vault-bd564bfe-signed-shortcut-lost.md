---
id: yearnv3vault-bd564bfe-signed-shortcut-lost
format: 2
title: Swell aggregator vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xbd564bfe6f2366336ecd707862eda79b97bce383#code
  copies: 44
  family: 983a9067f6911cd5ab79712adbcb4f8e
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  file: YearnV3Vault.vy
  lines:
  - 389
  - 391
  has: ) == owner, "invalid signature"
  says: permit asserts that the ecrecover result equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  file: YearnV3Vault.vy
  line: 393
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  file: YearnV3Vault.vy
  line: 1828
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  has: 1626ba7e
  absent: true
  says: the vault code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  has: 20c13b0b
  absent: true
  says: the vault code has no legacy ERC-1271 selector
  for:
  - notes
- id: name
  call: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  fn: name()(string)
  is: Swell aggregator
  says: the vault's name at the block
  for:
  - what
- id: asset
  call: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  fn: asset()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the vault's asset is WETH
  for:
  - what
  - whose
- id: shares
  call: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  fn: totalSupply()(uint256)
  is: '1034141998932741728'
  says: 1.034 shares are outstanding
  for:
  - notes
- id: debt
  call: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  fn: totalDebt()(uint256)
  is: '1049298298467916299'
  says: 1.049 WETH are lent to the vault's strategies
  for:
  - what
  - whose
- id: idle
  call: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  fn: totalIdle()(uint256)
  is: '0'
  says: no WETH sits idle in the vault
  for:
  - what
- id: open-deposit
  call: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '115792089237316195423570985008687907853269984665640564039456534709614661723636'
  says: any address may deposit
  for:
  - whose
- id: not-shutdown
  call: '0xbd564bfe6f2366336ecd707862eda79b97bce383'
  fn: isShutdown()(bool)
  is: 'false'
  says: the vault is not shut down
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd564bfe, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Yearn V3 vault (verified, its own code, no proxy), named Swell aggregator on chain and holding
    WETH deposits lent to its strategies: _permit requires ecrecover to equal the owner with no ERC-1271 path (lines
    389-391), while approve and increaseAllowance stay open. A holder whose account takes real code loses only permit:
    a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The old title came from an explorer
    label; the author retitled it from the chain. 3 calls in 90 days; not shut down. The refuter agreed. Read by
    the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == owner then sets allowance (lines 389-393); approve sets msg.sender's allowance with no signature (line 1828); no ERC-1271 selector in code."
  claims: "77983f0c82e7e71e42e77fe77fd3282e1b706f5276f0205968738c855368c3d9"
related: []
---

## What happens

This Yearn V3 vault, Swell aggregator, has lent its 1.05 WETH of deposits to its strategies; a holder approves a spender of its shares by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xbd564bfe6f2366336ecd707862eda79b97bce383#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (YearnV3Vault.vy line 1876) calls _permit: it rejects a zero owner and an expired deadline, hashes the EIP-2612 Permit struct with the owner's nonce, asserts that ecrecover equals the owner (line 391), then sets the allowance (line 393) and bumps the nonce. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (line 1828) sets the caller's allowance with no signature. Vault 3.0.1, WETH asset, 1.034 shares outstanding, 1.049 WETH lent to strategies, none idle, not shut down, deposits open.

### Checks

- Header facts: this address alone, at block 26,438,999; 44 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _permit calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: an address not in use: 3 transactions called it in the 90 days to the block, and 1.034 shares are outstanding.
- Ruled out: an upgrade: the vault is not a proxy and has no upgrade path.
- Ruled out: a fixed gas amount on the recovery: Vyper's ecrecover forwards gas; the study's scan found no constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
