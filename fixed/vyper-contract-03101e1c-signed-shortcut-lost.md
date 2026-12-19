---
id: vyper-contract-03101e1c-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03101e1c4e7457243162837f9842edbcc41abdaf'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x3f213a59469744f18b91370501049ed60cb56fb7#code
  proxy_of: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  copies: 6
  family: a08ed65707824e0899f1dad29bbcceb6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x03101e1c4e7457243162837f9842edbcc41abdaf'
  has: 363d3d373d3d3d363d733f213a59469744f18b91370501049ed60cb56fb75af4
  says: the address is a minimal proxy that delegates every call to the vault code at 0x3f213a59
  for:
  - what
- id: clone-size
  code: '0x03101e1c4e7457243162837f9842edbcc41abdaf'
  is: contract
  bytes: 45
  says: the address holds only the 45-byte minimal proxy
  for:
  - what
- id: permit-fn
  selector: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the vault code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  fn: approve(address,uint256)
  says: the vault code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  has: 1626ba7e
  absent: true
  says: the vault code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  has: 20c13b0b
  absent: true
  says: the vault code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  has: 0b135d3f
  absent: true
  says: the vault code holds no shifted ERC-1271 selector either
  for:
  - evidence-1
- id: permit-body
  source: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  file: Vyper_contract.vy
  line: 804
  has: 'def permit(owner: address, spender: address, amount: uint256, expiry: uint256, signature: Bytes[65]) ->
    bool:'
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: guard-owner
  source: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  file: Vyper_contract.vy
  line: 817
  has: 'assert owner != ZERO_ADDRESS  # dev: invalid owner'
  says: 'guard: permit refuses the zero owner'
  for:
  - what
- id: guard-expiry
  source: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  file: Vyper_contract.vy
  line: 818
  has: 'assert expiry == 0 or expiry >= block.timestamp  # dev: permit expired'
  says: 'guard: the signer''s own expiry; no pause or contract-wide switch is read'
  for:
  - what
- id: recover
  source: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  file: Vyper_contract.vy
  line: 840
  has: 'assert ecrecover(digest, v, r, s) == owner  # dev: invalid signature'
  says: permit recovers the signer with ECDSA and requires it to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  file: Vyper_contract.vy
  line: 841
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve-body
  source: '0x3f213a59469744f18b91370501049ed60cb56fb7'
  file: Vyper_contract.vy
  line: 768
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domain
  call: '0x03101e1c4e7457243162837f9842edbcc41abdaf'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x61cff113bd69d3781e3fafe21f3ce5691911cac6950e97421161912362d843c9'
  says: 'the permit domain is ''Yearn Vault'' 0.4.3 on chain 1 for this address: initialize ran here'
  for:
  - what
- id: supply
  call: '0x03101e1c4e7457243162837f9842edbcc41abdaf'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist at this address at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-03101e1c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1167 clone of the Yearn-style vault code at 0x3f213a59, set up for itself (domain separator
    matches), supply 0: permit requires ecrecover == owner, approve the twin, no pause. PQ-19 migration notice,
    INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (840), approve direct (768); clone of the vault code, domain set for this address, supply 0 stated"
  claims: "c747a14d4600f35a5d03098ff3942a02b402254860172a3e189d0052a54749e9"
related: []
---

## What happens

This vault lets a share holder approve a spender with an ECDSA-signed permit or with a direct approve call. No shares exist at the block. Nothing pauses permit. A holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://eth.blockscout.com/address/0x3f213a59469744f18b91370501049ed60cb56fb7?tab=contract) recovers the signer with ECDSA and requires the holder; it never asks the holder's account.
- [approve](https://eth.blockscout.com/address/0x3f213a59469744f18b91370501049ed60cb56fb7?tab=contract) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a minimal proxy whose code delegates every call to the vault code at 0x3f213a59. permit (Vyper_contract.vy, line 804) checks the owner is not zero (817) and the expiry (818), builds the EIP-712 digest with the holder's nonce, and requires ecrecover to return the holder (840) before it sets the allowance (841) and bumps the nonce (842). approve (759) sets the caller's own allowance (768). The domain separator, set once by initialize, names this address. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. At the block the clone's totalSupply is 0, so no holder has shares to approve yet; the path is live for any future holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (nor the shifted form) is in the vault code, and permit has no such branch.
- Ruled out: another signed function: line 840 is the only ecrecover in the source.
- Ruled out: a pause, shutdown or window on permit: its only checks are the owner, the expiry and the nonce (lines 817-819); emergencyShutdown and contractLockdown are not read on this path.
- Ruled out: this address being an unused implementation: it is an EIP-1167 clone of the vault code, and its permit domain separator names this address, so initialize ran here; it has no shares at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
