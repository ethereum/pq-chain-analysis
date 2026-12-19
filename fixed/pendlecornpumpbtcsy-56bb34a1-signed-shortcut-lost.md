---
id: pendlecornpumpbtcsy-56bb34a1-signed-shortcut-lost
format: 2
title: SY-corn-pumpBTC holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  name: PendleCornPumpBTCSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x56bb34a12b70046b0a03ee63392c09cdddaaa430#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell SY-corn-pumpBTC holders whose accounts will take real code to set allowances with approve; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: name
  source: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Corn/PendleCornPumpBTCSY.sol
  line: 11
  has: PendleCornBaseSY("SY Corn pumpBTC", "SY-corn-pumpBTC", PUMP_BTC, WBTC, address(0))
  says: the constructor names the token SY Corn pumpBTC, symbol SY-corn-pumpBTC
  for:
  - action
  - what
- id: permit
  source: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the ECDSA signer is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-open
  source: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 42
  has: ) public virtual override {
  says: permit is declared with no pause or access modifier
  for:
  - evidence-3
- id: pause-gate
  source: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: whenNotPaused
  says: the pause gate covers only token transfers, not approve or permit
  for:
  - evidence-3
- id: team
  source: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: the verified source names the team, Pendle's ERC20 implementation
  for:
  - project
- id: paused
  call: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: permit-live
  call: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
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
  says: permit is reachable at the block and runs the ECDSA recovery
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x56bb34a12b70046b0a03ee63392c09cdddaaa430'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56bb34a1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleCornPumpBTCSY: permit is ECDSA only, beside approve for the caller; not paused. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ECDSA recovers the holder (permit, ecdsa, permit-live), no ERC-1271 (no-1271); approve direct (approve); pause does not cover them and is off (pause-gate, paused)"
  claims: "833740c3cb13204e9a149ece74c38433eca4105d3bed4c979402689e34ff72dc"
related: []
---

## What happens

SY-corn-pumpBTC lets a holder set an allowance by calling approve or by signing a permit. A permit counts only when ECDSA recovers the holder named in the call, and there is no ERC-1271 path. A holder whose account takes real code loses permit, keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x56bb34a12b70046b0a03ee63392c09cdddaaa430#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x56bb34a12b70046b0a03ee63392c09cdddaaa430#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0x56bb34a12b70046b0a03ee63392c09cdddaaa430#readContract) is not paused at the block, and the pause does not cover permit or approve.

## Reviewer notes

### Mechanism

PendleCornPumpBTCSY runs at this address directly (no proxy) and inherits SYBase, which inherits PendleERC20Permit. permit (PendleERC20Permit.sol lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the holder's next nonce, recovers the signer with ECDSA.recover (plain ecrecover with all remaining gas, ECDSA.sol line 139) and reverts unless the recovered address equals the holder named in the call, then sets that holder's allowance. approve (PendleERC20.sol lines 129-133) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. permit has no pause or access modifier (line 42 ends `public virtual override`), and the owner-only pause gates only token transfers through _beforeTokenTransfer's whenNotPaused (SYBase.sol line 170); paused() is false at the block. The name and symbol SY Corn pumpBTC / SY-corn-pumpBTC are set in the constructor (PendleCornPumpBTCSY.sol line 11).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has no branch that asks the holder, and 0x1626ba7e is not in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, so no fixed gas amount fails for everyone.
- Ruled out: another signed function: permit is the only function in the contract's Pendle sources that recovers a signature; deposit, redeem, transfer and approve take none.
- Ruled out: a locked balance: a holder whose account takes real code keeps transfer, approve and redeem, which need no signature; only the gasless approval is lost.
- Ruled out: a paused token: paused() is false at the block, and the pause gate does not cover permit or approve.
- Ruled out: implementation code used alone: the address is not a proxy target; the constructor initializes this address itself (SYBase constructor, initializer).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
