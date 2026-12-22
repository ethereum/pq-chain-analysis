---
id: pendlelbtcsy-c781c0cc-signed-shortcut-lost
format: 2
title: SY-LBTC permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  name: PendleLBTCSY
  code: verified
  code_url: https://etherscan.io/address/0xc781c0cc527cb8c351be3a64c690216c535c6f36#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 14049
  whose: users
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 38
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - whose
- id: pause-gate
  source: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: yield-token
  call: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: yieldToken()(address)
  is: '0x8236a87084f8b84306f72007f36f2618a5634494'
  says: the token's yield token is Lombard's LBTC
  for:
  - what
- id: name
  call: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: name()(string)
  is: SY Lombard LBTC
  says: the token's name at the block
  for:
  - notes
- id: symbol
  call: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: symbol()(string)
  is: SY-LBTC
  says: the token's symbol at the block
  for:
  - notes
- id: supply
  call: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: totalSupply()(uint256)
  is: '21832004'
  says: 21,832,004 base units (0.21832004 at 8 decimals) of shares are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  is: '21832004'
  says: 'the LBTC held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: no-1271
  bytecode: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
- id: approve-sel
  selector: '0xc781c0cc527cb8c351be3a64c690216c535c6f36'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c781c0cc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-LBTC (verified, standalone, in use: 37 calls in 90 days): permit requires the ECDSA-recovered
    signer to equal the owner, no ERC-1271, approve open; whose=users backed by the LBTC held equalling the shares
    outstanding; no project named. INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA signer == owner (PendleERC20Permit 49-50); approve (PendleERC20.sol 129-131) open; selectors and no 1271 ok"
  claims: "68531635c1babe475e1e0140eb4536191e6740e9f5e22f179732090695ee0498"
related: []
---

## What happens

This Pendle token wraps Lombard's LBTC and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc781c0cc527cb8c351be3a64c690216c535c6f36#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Lombard LBTC (SY-LBTC, PendleLBTCSY over SYBase): deposit mints shares for LBTC, and the LBTC held equals the shares outstanding. Owner is a contract; not paused; the pause gates token movements only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable; the EIP-1967 implementation and admin slots are zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
