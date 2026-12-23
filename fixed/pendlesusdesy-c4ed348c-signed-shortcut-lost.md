---
id: pendlesusdesy-c4ed348c-signed-shortcut-lost
format: 2
title: SY-sUSDE permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  name: PendleSUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xc4ed348c56223c5953939e932e315f9d72cd83ff#code
  copies: 3
  family: 1a385732d3eae640ebc1bdc52cdaa6b4
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 89857
  whose: users
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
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
  source: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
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
  source: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 38
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: yield-token
  call: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  fn: yieldToken()(address)
  is: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  says: the token's yield token is sUSDe
  for:
  - what
- id: name
  call: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  fn: name()(string)
  is: SY Ethena sUSDE
  says: the token's name at the block
  for:
  - notes
- id: symbol
  call: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  fn: symbol()(string)
  is: SY-sUSDE
  says: the token's symbol at the block
  for:
  - notes
- id: supply
  call: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  fn: totalSupply()(uint256)
  is: '71448310934704467066737'
  says: 71,448.31 shares are outstanding at the block
  for:
  - whose
- id: backing
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  is: '71448310934704467066737'
  says: 'the sUSDe held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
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
  bytecode: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
- id: approve-sel
  selector: '0xc4ed348c56223c5953939e932e315f9d72cd83ff'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - notes
- id: copy-name
  call: '0x4139cdc6345affbac0692b43bed4d059df3e6d65'
  fn: name()(string)
  is: SY Ethena sUSDE
  says: the richest copy is also SY Ethena sUSDE
  for:
  - notes
- id: copy-owner
  call: '0x4139cdc6345affbac0692b43bed4d059df3e6d65'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the richest copy has the same owner
  for:
  - notes
- id: copy-backing
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4139cdc6345affbac0692b43bed4d059df3e6d65'
  is: '141999287524598985966992'
  says: the richest copy holds 141,999.29 sUSDe
  for:
  - notes
- id: copy-supply
  call: '0x4139cdc6345affbac0692b43bed4d059df3e6d65'
  fn: totalSupply()(uint256)
  is: '141999287524598985966992'
  says: the richest copy has as many shares outstanding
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
- who: r-c4ed348c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-sUSDE (''SY Ethena sUSDE''; owner 0x2ad6...f31e; not paused). permit requires ECDSA.recover
    == owner, no ERC-1271; approve does the same act; the pause gates neither. Re-rated LOW -> INFORMATIONAL PQ-19
    notice, impact liveness. Holds 71,448.31 sUSDe = share supply: users'' funds. Consistent with the filed SY-sUSDE
    cards. The family''s richest address 0x4139...6d65 (different code hash) is added as its own row. Refuter agreed
    with no objection.'
related: []
---

## What happens

This Pendle token wraps sUSDe and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc4ed348c56223c5953939e932e315f9d72cd83ff#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Ethena sUSDE (symbol SY-sUSDE; PendleSUSDESY over PendleERC4626SY): deposit (SYBase.sol lines 38-54) takes the depositor's tokens and mints shares to the receiver, up to a supply cap the owner sets. At the block it has 71,448.31 shares outstanding, backed by as many sUSDe held: the holders' funds. Its owner is 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e, a contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: a conflict with the filed Pendle SY-sUSDE cards: none. The format-2 cards for 0xe877b2a8a53763c8b0534a15e87da28f3ac1257e and 0xd288755556c235afffb6316702719c32bd8706e8 file the same INFORMATIONAL notice with permit, approve and the pause at the same lines as here. The older format-1 card for this address rated it LOW; the rules make a notice whose holder must migrate INFORMATIONAL.
- Ruled out: the richest copy in the study's family of this code, 0x4139cdc6345affbac0692b43bed4d059df3e6d65 (also SY Ethena sUSDE, same owner, another code hash): it holds 141,999.29 sUSDe backing as many shares, has no row or card for this issue, and this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
