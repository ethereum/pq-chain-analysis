---
id: yearnv3vault-047d2bff-signed-shortcut-lost
format: 2
title: USDC safetest vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x047d2bffbeb4acbe2c505456c93891de4d3c2b11'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xc1f484dee9a586c122d658b8afe3436c2f4290be#code
  proxy_of: '0xc1f484dee9a586c122d658b8afe3436c2f4290be'
  copies: 3
  family: b717d8182d46b0831c8af6a341306069
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc1f484dee9a586c122d658b8afe3436c2f4290be'
  file: YearnV3Vault.vy
  lines:
  - 406
  - 408
  has: ) == owner, "invalid signature"
  says: permit asserts that the ecrecover result equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xc1f484dee9a586c122d658b8afe3436c2f4290be'
  file: YearnV3Vault.vy
  line: 410
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - justification
  - what
- id: approve-direct
  source: '0xc1f484dee9a586c122d658b8afe3436c2f4290be'
  file: YearnV3Vault.vy
  line: 1949
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xc1f484dee9a586c122d658b8afe3436c2f4290be'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the vault code has no ERC-1271 entry
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc1f484dee9a586c122d658b8afe3436c2f4290be'
  has: 20c13b0b
  absent: true
  says: the vault code has no legacy ERC-1271 selector
  for:
  - notes
- id: clone
  code: '0x047d2bffbeb4acbe2c505456c93891de4d3c2b11'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0x047d2bffbeb4acbe2c505456c93891de4d3c2b11'
  has: c1f484dee9a586c122d658b8afe3436c2f4290be
  says: the clone delegates to the Yearn V3 vault code at 0xc1f4...90be
  for:
  - notes
- id: name
  call: '0x047d2bffbeb4acbe2c505456c93891de4d3c2b11'
  fn: name()(string)
  is: USDC safetest
  says: the vault's name at the block
  for:
  - what
- id: asset
  call: '0x047d2bffbeb4acbe2c505456c93891de4d3c2b11'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
  - whose
- id: shares
  call: '0x047d2bffbeb4acbe2c505456c93891de4d3c2b11'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at the block
  for:
  - what
- id: open-deposit
  call: '0x047d2bffbeb4acbe2c505456c93891de4d3c2b11'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: any address may deposit
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-047d2bff, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn V3 vault ''USDC safetest'' (3.1.1 clone): permit requires ecrecover to return the owner
    (lines 406-408), no ERC-1271; approve (1949) is direct. PQ-19 notice, INFORMATIONAL (was LOW). Deposits are
    open; nothing is held. Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover equals owner (YearnV3Vault.vy 406-408), approve needs no signature; checks pass, no other card for this address"
  claims: "0cb75f06bb4d7bff96cb5cdb54e82d545226ecfd46ec15709b2038a4613a2637"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _permit asserts ecrecover == owner (406-408), approve direct (1949); zero shares, zero assets, no USDC or ETH at the clone"
  claims: "0cb75f06bb4d7bff96cb5cdb54e82d545226ecfd46ec15709b2038a4613a2637"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _permit asserts ecrecover == owner (YearnV3Vault.vy 406-408) and approve sets msg.sender's allowance (1949); no ERC-1271 selector in any encoding in the 23,462-byte implementation; zero shares at the clone"
  claims: "0cb75f06bb4d7bff96cb5cdb54e82d545226ecfd46ec15709b2038a4613a2637"
related: []
---

## What happens

This Yearn V3 vault, USDC safetest, takes USDC deposits from anyone and has no shares outstanding. A holder approves a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xc1f484dee9a586c122d658b8afe3436c2f4290be#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code (API 3.1.1) at 0xc1f4...90be, named USDC safetest (USDCs), asset USDC, initialized with a role manager. _permit (YearnV3Vault.vy lines 378-413) asserts that ecrecover of the EIP-712 digest equals the owner named (lines 406-408), then sets the allowance (line 410). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (line 1949) sets msg.sender's allowance with no signature. Vyper's ecrecover forwards all gas, so no fixed gas amount breaks by itself. At the block the vault has zero shares and zero assets, is not shut down, and deposits are open to any address.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the vault code.
- Ruled out: an unused implementation: this address is an initialized clone with its own name, asset and role manager, not the implementation.
- Ruled out: an upgrade: the clone's code fixes the implementation it delegates to.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas and the dossier lists no replay that fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
