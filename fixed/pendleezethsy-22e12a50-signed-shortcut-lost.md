---
id: pendleezethsy-22e12a50-signed-shortcut-lost
format: 2
title: SY-ezETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  name: PendleEzETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x22e12a50e3ca49fb183074235cb1db84fe4c716d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 293706
  whose: users
  basis: held
activity:
  txs_90d: 623
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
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
  source: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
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
  source: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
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
  source: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: yield-token
  call: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  fn: yieldToken()(address)
  is: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  says: the token's yield token is ezETH
  for:
  - what
- id: name
  call: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  fn: name()(string)
  is: SY Renzo ezETH
  says: the token's name at the block
  for:
  - notes
- id: symbol
  call: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  fn: symbol()(string)
  is: SY-ezETH
  says: the token's symbol at the block
  for:
  - notes
- id: supply
  call: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  fn: totalSupply()(uint256)
  is: '149896773600316072423'
  says: 149.90 shares are outstanding at the block
  for:
  - whose
- id: backing
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  is: '149896773600316072423'
  says: 'the ezETH held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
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
  bytecode: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - evidence-2
- id: approve-sel
  selector: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - notes
- id: permit-tx
  tx: '0x8ca910c92567a1a0e14e186b317442775069ebbe59d326af9f2150603141deb9'
  to: '0x22e12a50e3ca49fb183074235cb1db84fe4c716d'
  ok: true
  says: a transaction calling permit (selector 0xd505accf) straight on this token succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-22e12a50, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-ezETH (''SY Renzo ezETH''; owner 0x2ad6...f31e; not paused; not upgradeable). permit
    requires ECDSA.recover == owner, no ERC-1271; approve does the same act; the pause gates neither. Re-rated LOW
    -> INFORMATIONAL PQ-19 notice, impact liveness. Holds 149.8968 ezETH = share supply: users'' funds. A permit
    sent straight to the token succeeded (0x8ca9..., a 0-amount test by its owner). Consistent with the filed format-2
    Pendle SY cards. Refuter agreed with no objection.'
related: []
---

## What happens

This Pendle token wraps ezETH and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x22e12a50e3ca49fb183074235cb1db84fe4c716d#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.
- [A permit call](https://etherscan.io/tx/0x8ca910c92567a1a0e14e186b317442775069ebbe59d326af9f2150603141deb9) sent straight to this token succeeded.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Renzo ezETH (symbol SY-ezETH; PendleEzETHSY over SYBase): deposit (SYBase.sol lines 38-54) takes the depositor's tokens and mints shares to the receiver. At the block it holds 149.90 ezETH, equal to its 149.90 shares outstanding, so the ezETH backs the holders' shares. The owner 0x2ad631f7 (a contract) can pause, which only gates token movements (_beforeTokenTransfer, SYBase.sol line 170), not approve or permit; paused() is false at the block. Permit is in use: transaction 0x8ca910c9 called permit on this token directly and succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: a conflict with the filed Pendle SY cards: none. The format-2 SY-sUSDE cards with the same owner (0xc4ed348c56223c5953939e932e315f9d72cd83ff, 0x4139cdc6345affbac0692b43bed4d059df3e6d65) file the same INFORMATIONAL notice with permit, approve and the pause at the same lines as here. The older format-1 card for this address rated it LOW with impact none; the rules make a notice whose holder must migrate INFORMATIONAL, and its impact is liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
