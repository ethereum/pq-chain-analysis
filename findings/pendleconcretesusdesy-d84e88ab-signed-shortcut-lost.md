---
id: pendleconcretesusdesy-d84e88ab-signed-shortcut-lost
format: 2
title: SY-ctsUSDe holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  name: PendleConcreteSUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xf5a281b5b892eb26845958756ba29a258fae73bd#code
  proxy_of: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  copies: 2
  family: 40d41acb28381cb2963fb5a3f493b50e
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 61
impact: liveness
action: Tell SY-ctsUSDe holders whose accounts will take real code to set allowances with approve; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  fn: symbol()(string)
  is: SY-ctsUSDe
  says: the token at this address is initialized as SY-ctsUSDe
  for:
  - what
- id: supply
  call: '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  fn: totalSupply()(uint256)
  is: '33101239454543782233343308597598'
  says: 33,101.24 SY-ctsUSDe are in supply at the block
  for:
  - evidence-3
  - whose
- id: decimals
  call: '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  fn: decimals()(uint8)
  is: 27
  says: the token has 27 decimals, so the supply reads 33,101.24
  for:
  - evidence-3
  - whose
- id: backing
  call: '0xf80c6636f9597d6a7fc1e5182b168b71e98fd1cb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  is: '33101239454543782233343308597598'
  says: the proxy holds the same 33,101.24 ctsUSDe vault shares for its holders
  for:
  - evidence-3
  - whose
- id: yield-token
  call: '0xf80c6636f9597d6a7fc1e5182b168b71e98fd1cb'
  fn: symbol()(string)
  is: ctsUSDe
  says: the backing token is the Concrete sUSDe vault share ctsUSDe
  for:
  - evidence-3
  - whose
- id: permit
  source: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the ECDSA signer is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-open
  source: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 36
  - 45
  has: ) public virtual override {
  says: permit is declared with no pause or access modifier
  for:
  - what
- id: pause-gate
  source: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: whenNotPaused
  says: the pause gate covers only token transfers, not approve or permit
  for:
  - what
- id: paused
  call: '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: sel-permit
  selector: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: permit-live
  call: '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: the proxy reaches permit at the block, and it runs the ECDSA recovery
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: impl
  storage: '0xd84e88abbe6a44a2ef9b72de9def68317d6df336'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f5a281b5b892eb26845958756ba29a258fae73bd'
  says: the proxy runs PendleConcreteSUSDESY at 0xf5a281b5
  for:
  - notes
- id: impl-locked
  source: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 28
  has: _disableInitializers();
  says: the implementation cannot be initialized on its own, so this proxy is the address in use
  for:
  - notes
- id: team
  source: '0xf5a281b5b892eb26845958756ba29a258fae73bd'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d84e88ab, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified source behind the proxy: permit takes only an ECDSA signature, with neither ERC-1271 selector
    in the implementation or the proxy, while approve on msg.sender is the direct alternative, so a holder whose
    account takes real code loses only the signed approval. The signed path is live at the block: permit has no
    pause or access modifier, paused() is false and the supply reads 33,101.24 SY, backed 1:1 by the 27-decimal
    ctsUSDe shares the proxy holds. whose is users for that reason, and project rests on the verified source line.
    The refuter re-read the permit body, the approve call, the pause state, the decimals and the balance and agreed
    with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit is ECDSA only while approve is direct, the path is live and the card states the supply and its 1:1 backing."
  claims: "86f6ee422badf93feb96408a2127f70f8c38b27fa0efaf1b42874ad627b13e82"
related: []
---

## What happens

SY-ctsUSDe lets a holder set an allowance by calling approve or by signing a permit. A permit counts only when ECDSA recovers the holder named in the call, and there is no ERC-1271 path. A holder whose account takes real code loses permit, keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf5a281b5b892eb26845958756ba29a258fae73bd#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0xf5a281b5b892eb26845958756ba29a258fae73bd#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0xd84e88abbe6a44a2ef9b72de9def68317d6df336#readContract) is not paused, and its 33,101.24 SY-ctsUSDe in supply are backed by the same amount of vault shares.

## Reviewer notes

### Mechanism

The proxy at 0xd84e88ab holds 0xf5a281b5 in its EIP-1967 implementation slot and delegates to PendleConcreteSUSDESY, whose SYBaseUpg inherits PendleERC20PermitUpg. permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the holder's next nonce, recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 139) and reverts unless the recovered address equals the holder named in the call, then sets that holder's allowance. approve (PendleERC20Upg.sol lines 144-148) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the implementation's runtime code. permit has no pause or access modifier (its signature ends `public virtual override`), and pause, which is owner-only, gates only token transfers through _beforeTokenTransfer's whenNotPaused (SYBaseUpg.sol line 178), so the signed path is live at the block; paused() is false. At the block: symbol SY-ctsUSDe, totalSupply 33,101.24 at 27 decimals, and the proxy holds the same 33,101.24 ctsUSDe vault shares for its holders. The implementation's constructor calls _disableInitializers (SYBaseUpg.sol line 28), so the code is used through this proxy, not on its own.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code, and permit has no branch that asks the holder.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, so no fixed gas amount fails for everyone.
- Ruled out: another signed function: permit is the only function in the implementation's sources that recovers a signature; deposit, redeem, transfer and approve take none.
- Ruled out: a locked balance: a holder whose account takes real code keeps transfer, approve and redeem, which need no signature; only the gasless approval is lost.
- Ruled out: a dormant or paused token: paused() is false at the block, and the pause gate does not cover permit or approve.
- Ruled out: an unused address: the proxy is initialized (symbol SY-ctsUSDe) and 33,101.24 SY are in supply.
- Ruled out: the held value as $0: the proxy holds ctsUSDe, which is not a priced token; the money at stake is the holders' SY supply.
- Ruled out: implementation code used alone: the constructor calls _disableInitializers, so 0xf5a281b5 cannot be initialized by itself.
- Ruled out: a filed duplicate: the registry holds no finding on this address, only this review row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
