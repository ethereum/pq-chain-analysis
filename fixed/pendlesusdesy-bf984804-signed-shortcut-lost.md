---
id: pendlesusdesy-bf984804-signed-shortcut-lost
format: 2
title: SY-sUSDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  name: PendleSUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xbf98480425a29197e5d99d003017f63a1e595d02#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 24251425
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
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
  source: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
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
  source: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 53
  - 58
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  line: 176
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: yield-token
  call: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  fn: yieldToken()(address)
  is: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  says: the token's yield token is sUSDe
  for:
  - what
- id: name
  call: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  fn: name()(string)
  is: SY Ethena sUSDE
  says: the token's name at the block
  for:
  - notes
- id: supply
  call: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  fn: totalSupply()(uint256)
  is: '19283034089311895554586048'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf98480425a29197e5d99d003017f63a1e595d02'
  is: '19283034089311895554586048'
  says: 'the sUSDe held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xbf98480425a29197e5d99d003017f63a1e595d02'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf984804, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (copy in use of the Pendle SY code at 0xbee9e48f, removed). Pendle SY-sUSDE
    over sUSDe (verified, not upgradeable): permit (PendleERC20Permit 49-50) requires ECDSA.recover == owner with
    no ERC-1271 selector; approve sets the caller''s allowance directly and the pause does not block it. Holds 19,283,034
    sUSDe equal to its share supply (4.25M, holders'' funds). INFORMATIONAL PQ-19 notice, as the row was added.
    The row note''s ''last transfer at block 26,434,253'' was not cited on the card; the refuter confirms 8 transfers
    in that block. Refuter agreed with no objection; reader read the sheet.'
related: []
---

## What happens

This Pendle token wraps sUSDe and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xbf98480425a29197e5d99d003017f63a1e595d02#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Ethena sUSDE: deposit (SYBase.sol lines 44-60) takes the depositor's tokens and mints shares to the receiver; its yield token is sUSDe, and at the block the 19,283,034 shares outstanding equal the sUSDe it holds, so the money is the holders'. The token is not paused, and the pause gates only transfers, mints and burns, not approve or permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable; other addresses running this code (such as 0xbee9e48f23159984672be4972146a7071aafecca) are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
