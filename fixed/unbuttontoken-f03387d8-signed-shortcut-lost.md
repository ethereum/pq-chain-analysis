---
id: unbuttontoken-f03387d8-signed-shortcut-lost
format: 2
title: Unbuttoned AAVE AMPL holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's own signed shortcut is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf03387d8d0ff326ab586a58e0ab4121d106147df'
  name: UnbuttonToken
  code: verified
  code_url: https://etherscan.io/address/0x37a528b28062096d994a0569db6be5a0550165de#code
  proxy_of: '0x37a528b28062096d994a0569db6be5a0550165de'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and to call approve directly.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x37a528b28062096d994a0569db6be5a0550165de'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the permit digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x37a528b28062096d994a0569db6be5a0550165de'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x37a528b28062096d994a0569db6be5a0550165de'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 137
  - 138
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x37a528b28062096d994a0569db6be5a0550165de'
  file: contracts/UnbuttonToken.sol
  lines:
  - 101
  - 103
  has: _withdraw(_msgSender(), _msgSender(), uAmount, amount);
  says: a holder burns its wrapper tokens and receives its share of the underlying
  for:
  - what
  - whose
- id: no-1271
  selector: '0x37a528b28062096d994a0569db6be5a0550165de'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x37a528b28062096d994a0569db6be5a0550165de'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: no-owner
  selector: '0x37a528b28062096d994a0569db6be5a0550165de'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - what
- id: no-pause
  selector: '0x37a528b28062096d994a0569db6be5a0550165de'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: no-upgrade
  selector: '0x37a528b28062096d994a0569db6be5a0550165de'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: clone
  bytecode: '0xf03387d8d0ff326ab586a58e0ab4121d106147df'
  has: 7337a528b28062096d994a0569db6be5a0550165de5af4
  says: this address delegates every call to the UnbuttonToken code at an address fixed in its own code
  for:
  - evidence-2
  - what
- id: underlying
  call: '0xf03387d8d0ff326ab586a58e0ab4121d106147df'
  fn: underlying()(address)
  is: '0x1E6bb68Acec8fefBD87D192bE09bb274170a0548'
  says: the wrapper's underlying token is 0x1e6bb68acec8fefbd87d192be09bb274170a0548
  for:
  - evidence-2
  - what
- id: under-name
  call: '0x1e6bb68acec8fefbd87d192be09bb274170a0548'
  fn: name()(string)
  is: Aave interest bearing AMPL
  says: the underlying token is Aave interest bearing AMPL
  for:
  - evidence-2
- id: under-bal
  call: '0x1e6bb68acec8fefbd87d192be09bb274170a0548'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf03387d8d0ff326ab586a58e0ab4121d106147df'
  is: '2888837714041'
  says: the wrapper holds 2,888.837714041 Aave AMPL
  for:
  - what
  - whose
- id: supply
  call: '0xf03387d8d0ff326ab586a58e0ab4121d106147df'
  fn: totalSupply()(uint256)
  is: '150023279212471720697'
  says: 150.023279212471720697 wrapper tokens are in circulation
  for:
  - what
  - whose
- id: self-bal
  call: '0xf03387d8d0ff326ab586a58e0ab4121d106147df'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf03387d8d0ff326ab586a58e0ab4121d106147df'
  is: '1000000000'
  says: the wrapper itself holds 0.000000001 of its own tokens
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f03387d8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (clone of UnbuttonToken template 0x37a528b2): Unbuttoned AAVE AMPL permit is ECDSA-only,
    direct approve open; INFORMATIONAL notice. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c53aff62a3b9a8b0dbe1735fd22b073ff7053f8b046b6d94787748b15916a95b"
related: []
---

## What happens

This wrapper holds 2,888.8 Aave AMPL for its holders. Its permit takes only an ECDSA signature recovering the holder; it never asks ERC-1271. With no pause, owner or upgrade, permit is live. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it; approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x37a528b28062096d994a0569db6be5a0550165de#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve sets the caller's allowance unsigned.
- [This address](https://etherscan.io/address/0xf03387d8d0ff326ab586a58e0ab4121d106147df#code) is a fixed clone of that code, with underlying Aave interest bearing AMPL.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone whose delegate target, UnbuttonToken 0x37a528b28062096d994a0569db6be5a0550165de, is fixed in its code (code hash matches the dossier; the target's hash 0xe0927389... too). It was initialized: name() is Unbuttoned AAVE AMPL and underlying() is 0x1e6bb68acec8fefbd87d192be09bb274170a0548 (Aave interest bearing AMPL). permit (draft-ERC20PermitUpgradeable.sol lines 47-66) checks the deadline, consumes the owner's nonce, builds the EIP-712 digest, recovers with ECDSAUpgradeable.recover (plain ecrecover, line 170 of ECDSAUpgradeable.sol) and requires the result to equal owner (line 63), then _approve. No ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert; approve (ERC20Upgradeable.sol lines 137-140) keys the allowance on msg.sender with no signature. burn/burnAll/withdraw send the holder's share of the underlying to the holder (UnbuttonToken.sol lines 101-104, 219-232); the contract itself holds 1e9 of 150.02 units of supply (the initial deposit), so the rest belongs to other holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the template's code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this clone is initialized and holds 2,888.8 aAMPL; the template 0x37a528b28062096d994a0569db6be5a0550165de is a separate row.
- Ruled out: a rechecked signature: permit consumes the signature at once and bumps the nonce.
- Ruled out: an owner, pause or upgrade path: the template has no owner() or paused() selector and no upgrade selector; the clone's target is fixed in its code.
- Ruled out: value: value.usd is 0 because aAMPL is not a priced token; the wrapper holds 2,888,837,714,041 aAMPL base units (9 decimals).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
