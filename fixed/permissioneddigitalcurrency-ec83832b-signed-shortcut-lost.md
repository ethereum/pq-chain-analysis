---
id: permissioneddigitalcurrency-ec83832b-signed-shortcut-lost
format: 2
title: PDC holders whose accounts take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; a direct approve still sets the allowance, so
  no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  name: PermissionedDigitalCurrency
  project: hsbc
  code: verified
  code_url: https://etherscan.io/address/0xec83832bbcdc3dbfffbee47710a260fd9cdc9127#code
  copies: 1
  upgradeable: 'no'
  admin: '0x58529d8ff5d4bd51456f4abe5c5d9960e25b1b60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Notify holders that permit stops working for an account that takes real code and that a direct approve still
  works.
evidence_level: source
checks:
- id: permit-recover
  source: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit's whole effect is to set the spender's allowance for the holder's tokens
  for:
  - notes
- id: approve-direct
  source: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: precompile
  source: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile itself; Solidity forwards all gas to it
  for:
  - evidence-1
  - what
- id: no-erc1271-selector
  bytecode: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  has: 1626ba7e
  absent: true
  says: the deployed code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-erc1271-legacy
  bytecode: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  has: 20c13b0b
  absent: true
  says: the deployed code has no legacy isValidSignature selector either
  for:
  - notes
- id: permit-selector
  selector: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches the permit selector, so the verified permit is what runs
  for:
  - notes
- id: supply
  call: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000000'
  says: 2,000,000 PDC exist at the block
  for:
  - evidence-2
  - what
- id: holder1
  call: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9f014bc75b4d7d13406f50efe402f807e452e574'
  is: '1999894500000000000000000'
  says: one account holds 1,999,894.5 PDC at the block
  for:
  - evidence-2
  - what
- id: holder2
  call: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67ffb4ac1c8fd19bc2ed057b89c17be1c498686d'
  is: '105500000000000000000'
  says: another account holds 105.5 PDC at the block
  for:
  - evidence-2
  - what
- id: not-paused
  call: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: permit-used
  call: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: nonces(address)(uint256)
  args:
  - '0x9f014bc75b4d7d13406f50efe402f807e452e574'
  is: '8'
  says: the larger holder's permit nonce is 8 at the block
  for:
  - evidence-2
- id: owner-call
  call: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: owner()(address)
  is: '0x58529d8ff5d4bd51456f4abe5c5d9960e25b1b60'
  says: the token's owner at the block is this account
  for:
  - notes
- id: owner-eoa
  code: '0x58529d8ff5d4bd51456f4abe5c5d9960e25b1b60'
  is: empty
  says: the owner account holds no code at the block
  for:
  - notes
- id: adminaddr
  call: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  fn: adminAddr()(address)
  is: '0x70adef88bc7c5a04f5e90ef6b5461fa7f4445484'
  says: admin checks go through the Admin contract at this address
  for:
  - notes
- id: admins
  call: '0x70adef88bc7c5a04f5e90ef6b5461fa7f4445484'
  fn: getAllAdmins()(address[])
  is:
  - '0x58529d8ff5d4bd51456f4abe5c5d9960e25b1b60'
  says: the Admin contract lists the owner as its only admin
  for:
  - notes
- id: h1-eoa
  code: '0x9f014bc75b4d7d13406f50efe402f807e452e574'
  is: empty
  says: the larger holder's account holds no code at the block
  for:
  - notes
- id: h2-eoa
  code: '0x67ffb4ac1c8fd19bc2ed057b89c17be1c498686d'
  is: empty
  says: the smaller holder's account holds no code at the block
  for:
  - notes
- id: team
  source: '0xec83832bbcdc3dbfffbee47710a260fd9cdc9127'
  file: contracts/common/service/Admin.sol
  line: 11
  has: '@author Ryan Tan <renyuan.tan@hsbc.com.cn>'
  says: the verified source of this token names its author at an hsbc.com.cn address
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xec83832b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The PermissionedDigitalCurrency token (PDC, the hsbc project slug resting only on an @author
    hsbc.com.cn line in the verified source): its permit recovers with the precompile ecrecover and has no ERC-1271
    branch, so a holder whose account takes real code loses the signed permit path while direct approve keeps working;
    an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration
    notice. The token is live: 2,000,000 PDC across exactly two plain holder addresses, not paused, permit''s nonce
    at 8; whose stays null (who controls the two holders is not established), and the card makes no activity claim
    the checks cannot back - the earlier partial draft''s unverifiable transfer-history sentence was dropped. No
    fault usable today: the only admin is one EOA, and no transaction of this address exists to replay. Author and
    refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover path and lack of ERC-1271 are confirmed at the cited lines and bytecode; approve at lines 155-159 keeps the same act open, and no other finding covers it."
  claims: "d0c5e7bee04eb78f5ab0db3c7d029f14fa3cd43f7f75b5dc2f506eb855665a0d"
related: []
---

## What happens

The PDC token lets a holder set a spender's allowance by an ECDSA-signed permit or a direct approve call. Once a holder's account takes real code, permit stops; an EIP-7702 delegation keeps working. Its 2,000,000 PDC sit with two holders, who can still approve: a way to sign is lost, not a right.

## Evidence

- [permit](https://etherscan.io/address/0xec83832bbcdc3dbfffbee47710a260fd9cdc9127#code) recovers the signer with the ECDSA precompile and reverts unless it equals the holder named in the call; it has no ERC-1271 branch.
- [approve](https://etherscan.io/address/0xec83832bbcdc3dbfffbee47710a260fd9cdc9127#code) sets the caller's allowance with no signature; two accounts hold all 2,000,000 PDC and the larger holder's permit nonce is 8.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the permit struct with the holder's nonce (line 62) and recovers the signer with ECDSA.recover (line 66), which is the ecrecover precompile (ECDSA.sol, line 142). It reverts unless the recovered address equals the holder named in the call (lines 67-69), then sets the allowance (_approve, line 71) and nothing else. No file of this token's verified source calls isValidSignature, and the deployed code has neither the final nor the legacy isValidSignature selector. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance with no signature; adminTransferFrom (the token's lines 80-93) lets an admin set an allowance from any holder's address and move the tokens, so the same act also stays open to the admin. Under the change the precompile returns nothing for a holder whose account takes real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. At the block the token is not paused; its 2,000,000 PDC sit in two accounts that hold no code (1,999,894.5 PDC and 105.5 PDC), the larger holder's permit nonce is 8, a nonce only permit moves, and the study's table records no transaction calling the token in the 90 days to the block. The owner is an externally owned account and the Admin contract the token points at lists exactly that account as its only admin; the token is not a proxy and has no upgrade function, so permit cannot be changed in place.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders whose accounts have code: permit has none (lines 66-69), no source file of this token calls isValidSignature, and the deployed code has neither the final nor the legacy isValidSignature selector.
- Ruled out: A fixed gas amount to the precompile: the recovery is the Solidity ecrecover builtin (line 142), which forwards all the caller's gas, so no call fails for lack of gas by itself.
- Ruled out: A signature another party holds and re-checks later: a permit is consumed in the call that carries it (the nonce burns at line 62), so this is a migration notice, not a rated finding.
- Ruled out: A sender-gas-limits row: the dossier's scan and use sections are empty and the study's table records no transaction of this address, so no real failing transaction is cited.
- Ruled out: An unused or dead address: the token is not paused, both holder accounts hold no code, the larger holder has consumed 8 permit nonces, and the owner is an externally owned account that is also the only admin.
- Ruled out: A wrong root issue: the holder can still make the same act by a direct call (approve, and the admin's adminTransferFrom beside it), so this is a signed-shortcut notice, not a lost right.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
