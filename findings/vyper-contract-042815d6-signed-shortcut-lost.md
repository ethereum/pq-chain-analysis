---
id: vyper-contract-042815d6-signed-shortcut-lost
format: 2
title: Holders of this vault lose signature approvals when they take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; approve from the account still works, so only the
  signature is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x042815d6fe33152c123059c0e2be77404769b9c8#code
  copies: 5
  family: 91a7be4366ddbca76a25f6cc140f85ca
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors that permit stops working once their account takes real code, and that approve from the
  account itself still works.
evidence_level: source
checks:
- id: ecdsa
  source: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  file: Vyper_contract.vy
  line: 782
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only a signature that recovers to the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  file: Vyper_contract.vy
  line: 783
  has: self.allowance[owner][spender] = amount
  says: a valid permit writes the owner's allowance for the spender
  for:
  - notes
- id: approve-direct
  source: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  file: Vyper_contract.vy
  lines:
  - 701
  - 712
  has: self.allowance[msg.sender][spender] = amount
  says: approve writes the same allowance from the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-shares
  source: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  file: Vyper_contract.vy
  line: 911
  has: 'shares: uint256 = self._issueSharesForAmount(recipient, amount)'
  says: deposit issues vault shares to the depositor's recipient
  for:
  - what
- id: deposit-pulls
  source: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  file: Vyper_contract.vy
  line: 914
  has: self.erc20_safe_transferFrom(self.token.address, msg.sender, self, amount)
  says: deposit pulls the vault's token from the depositor into the vault
  for:
  - what
- id: permit-live
  call: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  data: '0x9fd5a6cf000000000000000000000000d9d494c0b5c1d59de169e980f6730b1f0fb4d78b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041305e321219e8bc2f6ac35fea16fbbf3f38b03f180447bd47ae0674e6f808665a5f895f51fefd155e973c61225cedb1335cdaa1226de2ec0ac030ece7740bb25c1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a valid ECDSA permit for an account without real code returns true at the block
  for:
  - evidence-1
  - what
- id: owner-check
  call: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  data: '0x9fd5a6cf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041305e321219e8bc2f6ac35fea16fbbf3f38b03f180447bd47ae0674e6f808665a5f895f51fefd155e973c61225cedb1335cdaa1226de2ec0ac030ece7740bb25c1b00000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the same signature is rejected when the owner named in the call is another address
  for:
  - evidence-1
  - what
- id: selector
  selector: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the deployed code carries the permit selector the source compiles to
  for:
  - what
- id: token
  call: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  fn: token()(address)
  is: '0x06325440d014e39736583c165c2963ba99faf14e'
  says: the vault's underlying token is the Curve stETH pool token
  for:
  - what
- id: stecrv
  call: '0x06325440d014e39736583c165c2963ba99faf14e'
  fn: symbol()(string)
  is: steCRV
  says: the underlying token calls itself steCRV
  for:
  - what
- id: supply
  call: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  fn: totalSupply()(uint256)
  is: 1120216715084576067
  says: the vault has shares outstanding at the block
  for:
  - notes
- id: open
  call: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  fn: emergencyShutdown()(bool)
  is: false
  says: the vault is not in emergency shutdown at the block
  for:
  - notes
- id: code
  code: '0x042815d6fe33152c123059c0e2be77404769b9c8'
  is: contract
  bytes: 21660
  says: the address runs its own contract code, not a delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-042815d6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Yearn-style vault whose permit asserts ecrecover(digest,v,r,s) == owner, next to approve writing
    allowance[msg.sender][spender] with no signature. PQ-19 migration notice: a holder whose account takes real
    code loses the permit and keeps approve; the severity moves from the study''s LOW to INFORMATIONAL. The permit
    is the packed-signature form (0x9fd5a6cf); the standard 0xd505accf ABI is absent, so a selector-only scan would
    misread it, and the refuter proved a permit works at the block and reverts for another owner. No corrections.
    whose stays empty at value 0, and the 1.128 steCRV held is unpriced.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,v,r,s) == owner and a valid permit returns true at the block while another owner reverts, and approve writes the same allowance from the caller"
  claims: "2aebfda5f7ca7bff245cfa411fc196c8e201a3f42029c3d9b8ef2480cca10078"
related: []
---

## What happens

This vault manages depositors' Curve steCRV and issues shares. A holder can approve a spender by permit, accepted only when the signature recovers to the owner named in the call. Under EIP-8151, an account with real code can no longer use permit, but approve from the account itself still works.

## Evidence

- [permit](https://etherscan.io/address/0x042815d6fe33152c123059c0e2be77404769b9c8#code) recovers the owner with ecrecover and rejects a signature under any other owner.
- [approve](https://etherscan.io/address/0x042815d6fe33152c123059c0e2be77404769b9c8#code) writes the same allowance from the caller, so a holder keeps the direct path.

## Reviewer notes

### Mechanism

permit (Vyper_contract.vy, lines 746-786) reads nonces[owner], builds the EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPE_HASH, slices the 65-byte signature into r, s and v, and asserts ecrecover(digest, v, r, s) == owner before writing allowance[owner][spender] and incrementing the nonce. There is no ERC-1271 branch and no code-size check. approve (lines 701-712) writes the same allowance from msg.sender, and increaseAllowance/decreaseAllowance (lines 715-742) change it incrementally. The compiled recovery forwards all gas (PUSH1 1 GAS STATICCALL in the runtime code), so no fixed gas amount. At the block the vault is open (emergencyShutdown false), has shares outstanding (totalSupply 1,120,216,715,084,576,067) and its token() is the Curve steCRV pool token.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271: permit compares ecrecover directly with the owner (line 782); no branch asks an owner with code for a signature.
- Ruled out: Fixed gas: the runtime code forwards all gas to the recovery (PUSH1 1 GAS STATICCALL) and the study's scan found no fixed amount, so this is not a gas finding.
- Ruled out: Path closed: permit is external with no pause or guard, and a signature built for this vault's own DOMAIN_SEPARATOR is accepted at the block.
- Ruled out: Unused implementation: the address is not a delegation and not a proxy target, and it carries its own state (its name() is Grizzly Convex steCRV Vault, governance is set, shares are outstanding).
- Ruled out: Rechecked later: the signature is checked in the same call that uses it, so no other party holds it (not a rated signature finding).
- Ruled out: Family: four other addresses run this code (dossier notes); every read here is this address's own.
- Ruled out: Holdings: totalAssets is 1.128 steCRV, most of it in a strategy, so the card does not say the vault holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
