---
id: pendlewstethsy-cbc72d92-signed-shortcut-lost
format: 2
title: SY-stETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  name: PendleWstEthSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xcbc72d92b2dc8187414f6734718563898740c0bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 6062076
  whose: users
  basis: held
activity:
  txs_90d: 407
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 53
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 56
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error that reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 145
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 53
  - 58
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 204
  has: ) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: yield-token
  call: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  fn: yieldToken()(address)
  is: '0x7f39C581F595B53c5cb19bD0b3f8dA6c935E2Ca0'
  says: the token's yield token is wstETH
  for:
  - what
- id: name
  call: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  fn: name()(string)
  is: SY stETH
  says: the token's name at the block
  for:
  - notes
- id: supply
  call: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  fn: totalSupply()(uint256)
  is: '2701612094496206475495'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  is: '2701612095996206475495'
  says: 'the wstETH held covers the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xcbc72d92b2dc8187414f6734718563898740c0bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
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
- who: r-cbc72d92, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-stETH (PendleWstEthSY, verified, not upgradeable, not paused): permit requires the
    ECDSA-recovered signer to equal the owner, with neither ERC-1271 selector in the code; approve sets the caller''s
    allowance directly; the owner''s pause covers only token movements. Holds 2,701.61 wstETH against 2,701.61 shares:
    holders'' funds. Re-rated LOW -> INFORMATIONAL PQ-19 migration notice, as the Pendle precedents. Refuter agreed
    with no objection; reader read the sheet.'
related: []
---

## What happens

This Pendle token wraps wstETH and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xcbc72d92b2dc8187414f6734718563898740c0bc#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 36-57) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 157; a zero result is an error that reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 145-149) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY stETH: deposit (SYBase.sol lines 43-60) takes the depositor's tokens and mints shares to the receiver; its yield token is wstETH, and at the block it holds 2,701.61 wstETH against 2,701.61 shares outstanding, the holders' backing. The owner's pause sits in _beforeTokenTransfer (SYBase.sol line 204), which approve and permit do not reach, and the token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable; the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
