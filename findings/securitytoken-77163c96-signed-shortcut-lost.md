---
id: securitytoken-77163c96-signed-shortcut-lost
format: 2
title: SOMA holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77163c968c2506077dbe74838dea72314a2d5760'
  name: SecurityToken
  code: verified
  code_url: https://etherscan.io/address/0x0a710946a79ab4c1db2f842dae832e9e62831290#code
  proxy_of: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaf35cbc0b586cfca233c9f7325f4d58b4cfc7092'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell SOMA holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has permit
  for:
  - what
- id: approve-fn
  selector: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  fn: approve(address,uint256)
  says: the code behind the proxy has a direct approve
  for:
  - what
- id: permit-body
  source: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  file: draft-ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: permit is defined in the code behind the proxy
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  file: draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  file: draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder's account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  file: draft-ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance
  for:
  - what
- id: approve-body
  source: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  file: ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - what
- id: approve-sets
  source: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  file: ERC20Upgradeable.sol
  line: 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-slot
  source: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  file: ERC20Upgradeable.sol
  line: 323
  has: _allowances[owner][spender] = amount;
  says: the allowance is stored in _allowances[owner][spender]
  for:
  - what
- id: no-1271
  bytecode: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0a710946a79ab4c1db2f842dae832e9e62831290'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 check
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - what
- id: supply
  call: '0x77163c968c2506077dbe74838dea72314a2d5760'
  fn: totalSupply()(uint256)
  is: 88888888000000000000000000
  says: the token at this address has a supply
  for:
  - evidence-3
- id: symbol
  call: '0x77163c968c2506077dbe74838dea72314a2d5760'
  fn: symbol()(string)
  is: SOMA
  says: the token's symbol at this address is SOMA
  for:
  - evidence-3
- id: name
  call: '0x77163c968c2506077dbe74838dea72314a2d5760'
  fn: name()(string)
  is: SOMA
  says: the token's name at this address is SOMA
  for:
  - what
- id: paused
  call: '0x77163c968c2506077dbe74838dea72314a2d5760'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: domain
  call: '0x77163c968c2506077dbe74838dea72314a2d5760'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x515729c968e1be4dc44aff731540dacf8dbbbce6c89f243241e2b1d3a1a092dd'
  says: the permit domain separator is set at this address
  for:
  - notes
- id: permit-call
  call: '0x77163c968c2506077dbe74838dea72314a2d5760'
  data: '0xd505accf000000000000000000000000fb1bb6ad8d7b43d5f1e2ec56161a9957f3c6ddef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bfb7ee0953e7da7b039573bfd3a94da1a660b2b0ee85a6143761343338a8889587df14a0d058c7876f8f7e7c78cad08a4f6fe91480fb9c8182d3e09b3fd5d3332'
  reverts: false
  says: a signed permit call succeeds at this address today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-77163c96, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The SOMA token (a TransparentUpgradeableProxy over the verified SecurityToken 0x0a710946) lets
    a holder approve a spender with an EIP-2612 permit or a direct approve: permit recovers with ECDSAUpgradeable
    and requires the recovered address to equal the holder, neither ERC-1271 selector is in the runtime code, and
    approve writes the same _allowances entry without a signature. Re-rated LOW to INFORMATIONAL (migration notice,
    PQ-19). Live: paused() is false, totalSupply is 88,888,888 SOMA, and a signed permit call returns at the block.
    An EIP-7702 delegation still recovers. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit behind the proxy recovers with ECDSA and must equal the holder, neither ERC-1271 selector is present, approve writes the same allowance directly, and the token is live with 88,888,888 supply."
  claims: "fe6de6f41db3d1dbefb639fdb146491fffcc98e6584a07554d94b631c7d01d2a"
related: []
---

## What happens

The SOMA token lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Calling approve sets the same allowance without a signature.

## Evidence

- [permit](https://etherscan.io/address/0x0a710946a79ab4c1db2f842dae832e9e62831290#code) recovers the signer with ECDSA and requires it to equal the holder; neither ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0x0a710946a79ab4c1db2f842dae832e9e62831290#code) sets the caller's own allowance and takes no signature.
- [the token at this address](https://etherscan.io/address/0x77163c968c2506077dbe74838dea72314a2d5760#code) is live: 88,888,888 SOMA in supply, not paused.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71) and requires the recovered address to equal the holder (line 72) before _approve writes the allowance (line 74). approve (ERC20Upgradeable.sol, line 141) sets the caller's own allowance through the same _approve, which stores it in _allowances[owner][spender] (line 323). Nothing asks the holder's account: neither ERC-1271 selector is in the runtime code, and the only ECDSAUpgradeable.recover in the verified source is permit's. The address is a TransparentUpgradeableProxy that delegates to 0x0a710946a79ab4c1db2f842dae832e9e62831290; the permit storage is initialized there (DOMAIN_SEPARATOR answers, a signed permit call succeeds). Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so ECDSAUpgradeable.recover reverts with "ECDSA: invalid signature" and permit never reaches its equality check; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither isValidSignature selector is in the runtime code, and permit's source has no such branch.
- Ruled out: another signed function on this contract: the only ECDSAUpgradeable.recover in the verified source is permit's; recoverTokens is role-gated and takes no signature.
- Ruled out: a guard that shuts the signed path: permit's only checks before the state change are the deadline (a caller's input), the owner's nonce (incremented, never compared) and the signature match itself, and _approve only rejects a zero owner or spender; a signed permit call returns at the block.
- Ruled out: a dormant path: paused() is false at the block; permit does not read the pause flag, since _approve passes no _beforeTokenTransfer.
- Ruled out: an address not in use: totalSupply() is 88,888,888,000,000,000,000,000,000 base units of SOMA at this address and symbol() answers SOMA.
- Ruled out: a guard on the direct path: approve calls _approve directly, which only rejects a zero owner or spender before writing the allowance.
- Ruled out: the implementation alone: the code at this address is a TransparentUpgradeableProxy whose EIP-1967 slot names 0x0a710946a79ab4c1db2f842dae832e9e62831290, and the permit reads above run through the proxy.
- Ruled out: a replay in the study's tables: the dossier holds no scan, use or replay for this address, so no sentence here rests on a replay and none claims permit is used in practice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
