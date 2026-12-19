---
id: pendleerc20withadapterandsupplycapsy-29ac3402-signed-shortcut-lost
format: 2
title: SY-NUSD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  name: PendleERC20WithAdapterAndSupplyCapSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x25a6d3384b18c15fc61bc513a7612906d550489f#code
  proxy_of: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SY-NUSD holders whose accounts will take real code to call approve instead of signing permits.
evidence_level: source
checks:
- id: symbol
  call: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  fn: symbol()(string)
  is: SY-NUSD
  says: the token at this address is SY-NUSD and is initialized
  for:
  - what
- id: supply
  call: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  fn: totalSupply()(uint256)
  is: '924766342550778931931'
  says: 924.77 SY-NUSD are in supply at the block
  for:
  - what
  - whose
- id: nusd
  call: '0xe556aba6fe6036275ec1f87eda296be72c811bce'
  fn: symbol()(string)
  is: NUSD
  says: the yield token 0xe556aba6 is NUSD
  for:
  - what
- id: yield-token
  call: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  fn: yieldToken()(address)
  is: '0xE556ABa6fe6036275Ec1f87eda296BE72C811BCE'
  says: SY-NUSD wraps the token at 0xe556aba6
  for:
  - notes
- id: nusd-held
  call: '0xe556aba6fe6036275ec1f87eda296be72c811bce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  is: '924766342550778931931'
  says: the proxy holds 924.77 NUSD
  for:
  - what
  - whose
- id: not-paused
  call: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: cap
  call: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  fn: supplyCap()(uint256)
  is: '75000000000000000000000000'
  says: the supply cap is 75 million, far above the supply
  for:
  - notes
- id: deposit
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 55
  - 60
  has: _mint(receiver, amountSharesOut);
  says: deposit takes the caller's tokens and mints shares to the receiver, so balances are depositors' own
  for:
  - what
  - whose
- id: permit
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 45
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit checks the deadline, uses the holder's nonce, recovers the signer and reverts unless it equals the
    holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 272
  - 277
  has: _allowances[owner][spender] = amount;
  says: _approve only rejects zero addresses and checks no pause flag
  for:
  - notes
- id: pause-hook
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: whenNotPaused
  says: the pause flag guards the transfer hook, not permit
  for:
  - notes
- id: pause-setter
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 170
  - 176
  has: function unpause() external onlyOwner
  says: only the owner pauses and unpauses
  for:
  - notes
- id: owner
  call: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  fn: owner()(address)
  is: '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  says: the owner is 0x2ad631f7
  for:
  - notes
- id: owner-code
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: sel-permit
  selector: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  has: 0b135d3f
  absent: true
  says: the implementation holds no shifted form of the ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: impl
  storage: '0x29ac34026c369d21fe3b2c7735ec986e2880b347'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000025a6d3384b18c15fc61bc513a7612906d550489f'
  says: the proxy runs PendleERC20WithAdapterAndSupplyCapSY 0x25a6d338
  for:
  - notes
- id: proxyadmin-owner
  call: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  fn: owner()(address)
  is: '0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1'
  says: the proxy admin is owned by 0x8119ec16
  for:
  - notes
- id: safe-threshold
  call: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  fn: getThreshold()(uint256)
  is: '3'
  says: 0x8119ec16 is a Safe with threshold 3
  for:
  - notes
- id: team
  source: '0x25a6d3384b18c15fc61bc513a7612906d550489f'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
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
- who: r-29ac3402, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY Neutrl USD (SY-NUSD) proxy running 0x25a6d338: permit accepts only the holder''s ECDSA
    signature (no ERC-1271); a holder whose account takes real code loses permit but can still approve directly.
    Holds the holders'' NUSD (unpriced), equal to supply. PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover to equal owner (PendleERC20PermitUpg.sol:51-52), no ERC-1271 selector or call in code, approve stays a direct call (PendleERC20Upg.sol:144-148)"
  claims: "9d92559bda3c5cd8659be6be5697b3254501a4c45322ad446f9f9fc093da1d9d"
related: []
---

## What happens

SY-NUSD holds 924.77 NUSD of its holders, is not paused, and lets a holder approve by call or by signed permit. A permit counts only if the ECDSA signer is the holder; no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x25a6d3384b18c15fc61bc513a7612906d550489f#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x25a6d3384b18c15fc61bc513a7612906d550489f#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The transparent proxy delegates to PendleERC20WithAdapterAndSupplyCapSY 0x25a6d338 (SYBaseUpg, which inherits PendleERC20PermitUpg). permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the holder's consumed nonce, calls ECDSA.recover (plain ecrecover with no fixed gas, ECDSA.sol line 139), requires the recovered address to equal owner, then calls _approve, which only rejects zero addresses (PendleERC20Upg.sol lines 272-277). whenNotPaused sits only on the transfer hook (SYBaseUpg line 178), not on permit. approve (lines 144-148) sets the same allowance for msg.sender. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. State at block 26,438,999: symbol SY-NUSD, totalSupply 924.77e18, NUSD balance of the proxy 924.77e18, paused false, supplyCap 75,000,000e18, adapter 0x24b6adcf set. The owner 0x2ad631f7 is itself an ERC-1967 proxy contract; it can pause, unpause and set the cap. The proxy admin 0xa28c08f1 is owned by a Safe with threshold 3, which can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 1626ba7e, its shifted form 0b135d3f, nor the legacy 20c13b0b is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount.
- Ruled out: a guard that closes permit: permit checks only the deadline, the holder's nonce and the signer; pause guards only the transfer hook and paused() is false at the block.
- Ruled out: another signed function: permit is the only function in the verified sources that recovers a signature.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and redeem, which take no signature.
- Ruled out: the implementation 0x25a6d338 as a card of its own: its row was removed as never used alone; this card is the proxy users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
