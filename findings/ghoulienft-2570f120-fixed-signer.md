---
id: ghoulienft-2570f120-fixed-signer
format: 2
title: GhoulieNFT vouchers stop redeeming if its fixed minter takes real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers stop redeeming if the minter moves its account to real code; no function can replace the
  minter.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  name: GhoulieNFT
  code: verified
  code_url: https://etherscan.io/address/0x2570f12074ac007aec09426c5d092dd2a1fa3e5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55463096d572d6d89554603b8366561ada382159'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the minter account without real code until minting ends, or deploy a new contract with a replaceable
  minter.
evidence_level: source
checks:
- id: redeem
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  lines:
  - 2209
  - 2213
  has: function redeem(
  says: redeem is a public payable function that takes vouchers
  for:
  - evidence-1
  - what
- id: verify
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  lines:
  - 2307
  - 2313
  has: hasRole(MINTER_ROLE, signer)
  says: _redeem recovers the voucher signer and requires it to hold MINTER_ROLE
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  line: 2383
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  lines:
  - 311
  - 314
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty ecrecover result is returned as InvalidSignature
  for:
  - justification
  - what
- id: throw
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  line: 151
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when the recovered address is empty
  for:
  - justification
  - what
- id: mint
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  lines:
  - 2334
  - 2338
  has: _transfer(signer, redeemer, tokenId);
  says: _redeem mints the token to the signer and transfers it to the redeemer
  for:
  - what
- id: constructor
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  line: 2026
  has: _setupRole(MINTER_ROLE, minter);
  says: the constructor grants MINTER_ROLE to the minter argument only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grantrole
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  lines:
  - 1787
  - 1794
  has: onlyRole(getRoleAdmin(role))
  says: grantRole requires the caller to hold the role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  source: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  file: GhoulieNFT.sol
  lines:
  - 1773
  - 1775
  has: return _roles[role].adminRole;
  says: a role's admin role is stored and defaults to zero unless set
  for:
  - what
- id: roleadmin0
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE, the zero role
  for:
  - evidence-2
  - justification
  - what
- id: minterrole
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3600ac1f03480774f25f937c1e3fb2f9e043d214'
  is: true
  says: the minter account holds MINTER_ROLE at the block
  for:
  - what
- id: noadmin-owner
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x55463096d572d6d89554603b8366561ada382159'
  is: false
  says: the owner does not hold DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: noadmin-minter
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3600ac1f03480774f25f937c1e3fb2f9e043d214'
  is: false
  says: the minter does not hold DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: grantrevert-owner
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: grantRole(bytes32,address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3600ac1f03480774f25f937c1e3fb2f9e043d214'
  from: '0x55463096d572d6d89554603b8366561ada382159'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: grantRole from the owner reverts for missing DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: grantrevert-minter
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: grantRole(bytes32,address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x0000000000000000000000000000000000000001'
  from: '0x3600ac1f03480774f25f937c1e3fb2f9e043d214'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: grantRole from the minter reverts for missing DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: grantlog
  logs: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 13344151
  to: 13344151
  count: 1
  has: 0000000000000000000000003600ac1f03480774f25f937c1e3fb2f9e043d214
  says: the deployment granted MINTER_ROLE once, to 0x3600ac1f03480774f25f937c1e3fb2f9e043d214
  for:
  - evidence-2
  - what
- id: mintercode
  code: '0x3600ac1f03480774f25f937c1e3fb2f9e043d214'
  is: delegation
  bytes: 23
  target: '0x072c2673ade3632594337a98a473d32a17505fdb'
  says: the minter account's code is a 23-byte EIP-7702 delegation, not real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no1271
  selector: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - what
- id: open-presale
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: presaleStatus()(bool)
  is: false
  says: the presale has ended
  for:
  - evidence-3
  - what
- id: open-next
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: getNextTokenID()(uint256)
  is: 1166
  says: the next token id is 1,166
  for:
  - action
  - evidence-3
  - what
- id: open-max
  call: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: MAX_PUBLIC_RANGE()(uint256)
  is: 9902
  says: public minting is allowed up to token 9,902
  for:
  - action
  - evidence-3
  - what
- id: no-upgrade
  selector: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: no-proxy
  storage: '0x2570f12074ac007aec09426c5d092dd2a1fa3e5f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2570f120, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GhoulieNFT 0x2570f120: redeem recovers the voucher signer with ECDSA and requires hasRole(MINTER_ROLE,
    signer) (GhoulieNFT.sol 2307-2313). The constructor granted MINTER_ROLE once to 0x3600ac1f...; getRoleAdmin(MINTER_ROLE)
    is the default admin role, which neither the owner nor the minter holds, and grantRole reverts for both; there
    is no proxy or upgrade. At the block the sale is open (next token 1,166 of 9,902) and the minter account holds
    a 23-byte EIP-7702 delegation, not real code. INFORMATIONAL PQ-17 migration notice, unfixed third-party: buyers
    submit the minter''s vouchers in the same call and cannot make it vouch if its account takes real code; an EIP-7702
    delegation keeps working. The team keeps the minter account free of real code until minting ends or deploys
    a new contract with a replaceable minter. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers a voucher with ECDSA and requires MINTER_ROLE, granted once in the constructor; no account holds its admin and no upgrade exists, so buyers submitting vouchers lose the mint if the minter takes real code (third-party)."
  claims: "8340edbfaa2398d360cc303dc81dddafc555e06e8262912f04cebb7ace526c35"
related: []
---

## What happens

Buyers redeem vouchers signed by GhoulieNFT's one minter account, recovered with ECDSA. No function can replace that minter. The sale is open. If the minter takes real code, redemptions revert; an EIP-7702 delegation still works, buyers cannot make it vouch, and warming does not help.

## Evidence

- [redeem](https://etherscan.io/address/0x2570f12074ac007aec09426c5d092dd2a1fa3e5f#code) recovers the voucher signer with ECDSA and requires hasRole(MINTER_ROLE, signer).
- The constructor grants MINTER_ROLE to one account; grantRole needs DEFAULT_ADMIN_ROLE, held by neither. [source](https://etherscan.io/address/0x2570f12074ac007aec09426c5d092dd2a1fa3e5f#code)
- At the block the minter account holds an EIP-7702 delegation, and the sale is open with 1,166 next of 9,902. [source](https://etherscan.io/address/0x2570f12074ac007aec09426c5d092dd2a1fa3e5f#code)

## Reviewer notes

### Mechanism

redeem (GhoulieNFT.sol:2209-2257) calls _redeem for each voucher; _redeem (2296-2339) calls _verify (2377-2384), which hashes the EIP-712 NFTVoucher and returns ECDSA.recover(digest, voucher.signature), then requires hasRole(MINTER_ROLE, signer) (2310-2313), mints the token to the signer and transfers it to the redeemer (2334-2338). The constructor calls _setupRole(MINTER_ROLE, minter) once (2026), and a deployment log grants MINTER_ROLE to 0x3600ac1f03480774f25f937c1e3fb2f9e043d214. This AccessControl has no constructor and _setRoleAdmin has no caller in the source, so MINTER_ROLE's admin stays DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero); grantRole requires that role (1787-1794), and neither the owner 0x55463096d572d6d89554603b8366561ada382159 nor the minter holds it: grantRole from either reverts with missing role 0x00. So no function can add or replace the minter, and the address is not a proxy. At the block the minter's code is a 23-byte EIP-7702 delegation (0xef0100...), which EIP-8151 still recovers; the sale is open past presale (next id 1,166, MAX_PUBLIC_RANGE 9,902). If the minter's account takes real code, ecrecover returns nothing, ECDSA.recover reverts InvalidSignature, and every redemption fails. Buyers send redeem with the voucher; they cannot make the minter's account vouch, and warming only changes gas. Not covered by the amended vouch, so unfixed third-party; no upgrade path, only a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: _verify calls only ECDSA.recover (2377-2384), and the isValidSignature selector is absent from the bytecode.
- Ruled out: setter: grantRole needs DEFAULT_ADMIN_ROLE; getRoleAdmin(MINTER_ROLE) is zero, neither owner nor minter holds it, grantRole from both reverts, and _setRoleAdmin has no caller in the source.
- Ruled out: key-state: the minter holds MINTER_ROLE at the block and its code is a 23-byte EIP-7702 delegation, not real code; it works today.
- Ruled out: path-closed: the sale is open at the block (presale ended, next token 1,166 of 9,902), and the live owner can change the limits, so it is not closed.
- Ruled out: direct-path: redeem requires a voucher signature; ownerMint is onlyOwner and mints to the withdrawal address, not to buyers.
- Ruled out: rechecked-later: the voucher signature is checked in the same redeem call that takes payment and mints the NFT, not after another party already acted on it.
- Ruled out: unused-implementation: the address is not a proxy and runs its own code; the dossier lists no copies.
- Ruled out: breaks-by-itself: no fixed gas amount and no replay in the dossier; nothing fails with nobody migrating.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
