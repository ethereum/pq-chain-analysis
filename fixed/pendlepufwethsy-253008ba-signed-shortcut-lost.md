---
id: pendlepufwethsy-253008ba-signed-shortcut-lost
format: 2
title: SY pufETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x253008ba4ae2f3e6488dc998a5321d4eb1a0c905'
  name: PendlePufWETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x464a5f182a8463b5ee94e3d12057b7ba98a84efd#code
  proxy_of: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  copies: 2
  family: b24fd399e3c9d1b58c3322e1de380bb6
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 1597
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x253008ba4ae2f3e6488dc998a5321d4eb1a0c905'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  says: the proxy runs the PendlePufWETHSY implementation 0x464a5f18
  for:
  - evidence-1
- id: permit-recover
  source: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error that reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 55
  - 61
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 179
  has: internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: name
  call: '0x253008ba4ae2f3e6488dc998a5321d4eb1a0c905'
  fn: name()(string)
  is: SY Puffer ETH
  says: the token's name at the block
  for:
  - what
- id: yield-token
  call: '0x253008ba4ae2f3e6488dc998a5321d4eb1a0c905'
  fn: yieldToken()(address)
  is: '0xD9A442856C234a39a81a089C06451EBAa4306a72'
  says: the token's yield token is Puffer pufETH
  for:
  - what
- id: supply
  call: '0x253008ba4ae2f3e6488dc998a5321d4eb1a0c905'
  fn: totalSupply()(uint256)
  is: '338340035920637018330'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0xd9a442856c234a39a81a089c06451ebaa4306a72'
  fn: balanceOf(address)(uint256)
  args:
  - '0x253008ba4ae2f3e6488dc998a5321d4eb1a0c905'
  is: '338340035920637018330'
  says: 'the pufETH held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0x253008ba4ae2f3e6488dc998a5321d4eb1a0c905'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  has: 20c13b0b
  absent: true
  says: the implementation's runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: permit-sel
  selector: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation code
  for:
  - notes
- id: team
  source: '0x464a5f182a8463b5ee94e3d12057b7ba98a84efd'
  file: PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-253008ba, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: this address needs its own sender-gas-limits (PQ-18, LOW) row beside this notice.
    Tx 0x55d91476ae37b1bb2a356d95d17cb390a11674c6276bb70dcc9ed80709e79aec (permit sent directly to the SY, block
    19,459,800) had gas limit 68,243; eth_call bisect at block 19,459,799 from 0x3e863b9ede98c4c1f256a9ec507a5fe4b7587817
    with the same calldata and value 0 needs 67,934, a margin of 309 gas, below the 3,100 a cold recovery adds.
    The notice itself holds as written (every part checked); the read'
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY pufETH proxy: permit ECDSA only beside approve; 338 shares backed by pufETH; card text
    held. LOW -> INFORMATIONAL PQ-19, liveness, whose users. Refuter agreed with the card and found a 2024 direct
    permit with 309 gas spare, added as a separate sender-gas-limits row.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team pendle rests on `team`: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol lines 12-12: * @dev Pendle's ERC20 implementation, modified from @openzeppe..."
  claims: "441214e897250075cd687f32ccba35e10841e022dc3cdb1333f10fed2887464f"
related: []
---

## What happens

This Pendle token wraps Puffer pufETH and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x464a5f182a8463b5ee94e3d12057b7ba98a84efd#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is PendlePufWETHSY (0x464a5f18). permit (PendleERC20PermitUpg.sol lines 36-55) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result is an error and recover reverts) and requires it to equal the owner named in the call (line 52), then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol lines 144-148) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Puffer ETH: deposit (SYBaseUpg.sol lines 47-63) takes pufETH 1:1, or WETH that it deposits into pufETH, and mints shares to the receiver; at the block 338.34 shares are outstanding and the proxy holds exactly as much pufETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer (SYBaseUpg.sol line 179), which approve and permit do not call, and paused() is false at the block.
- Ruled out: a signature another party relies on: a permit only sets an allowance, and the holder can void an outstanding one by approving again or moving its balance.
- Ruled out: the other address the study counts with this code: a plain copy, left to the copy rows; this card is this proxy's own.
- Ruled out: consistency with the filed SY cards (SY-weETH, SY-sUSDe, SY-stETH): same Pendle permit code and the same reading.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
