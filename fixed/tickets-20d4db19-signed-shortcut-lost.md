---
id: tickets-20d4db19-signed-shortcut-lost
format: 2
title: MOONEY holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  name: Tickets
  code: verified
  code_url: https://etherscan.io/address/0x20d4db1946859e2adb0e5acc2eac58047ad41395#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee2ebccb7cdb34a8a822b589f9e8427c24351bfc'
value:
  usd: 1665
  basis: held
activity: {}
impact: liveness
action: Tell MOONEY holders whose accounts will take real code to approve spenders by a direct call instead of a
  signed permit.
evidence_level: source
checks:
- id: name
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  fn: name()(string)
  is: MOONEY
  says: the token's name is MOONEY
  for:
  - what
- id: symbol
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  fn: symbol()(string)
  is: MOONEY
  says: the token's symbol is MOONEY
  for:
  - notes
- id: supply
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  fn: totalSupply()(uint256)
  is: '2618757244609533194382000000'
  says: the supply is 2,618,757,244.6 MOONEY
  for:
  - notes
- id: owner
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  fn: owner()(address)
  is: '0xee2ebccb7cdb34a8a822b589f9e8427c24351bfc'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0xee2ebccb7cdb34a8a822b589f9e8427c24351bfc'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: pool
  call: '0x1f98431c8ad98523631ae4a59f267346ea31f984'
  fn: getPool(address,address,uint24)(address)
  args:
  - '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 10000
  is: '0x6de28f1176311b7408329a4d21c2bd1441be157f'
  says: the Uniswap V3 factory lists 0x6de28f11 as the 1% MOONEY/WETH pool
  for:
  - evidence-2
  - what
- id: pool-moon
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6de28f1176311b7408329a4d21c2bd1441be157f'
  is: '446869473810965850955249494'
  says: the pool holds 446.87 million MOONEY
  for:
  - what
- id: pool-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6de28f1176311b7408329a4d21c2bd1441be157f'
  is: '135123790084728909695'
  says: the pool holds 135.12 WETH
  for:
  - what
- id: swap-log
  logs: '0x6de28f1176311b7408329a4d21c2bd1441be157f'
  topic: '0xc42079f94a6350d7e6235f29174924f928cc2ac818eb64fed8004e115fbcca67'
  from: 26436041
  to: 26436041
  count: 1
  says: the pool logged a Swap at block 26,436,041 (2026-11-17)
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0xbe88a36e915fe603050a42c6226ab6d8ed10892a9cba4b1f0644587ec056e0e5'
  to: '0x3e0954d9b32f823aff2f66173ffed5f453dedd93'
  ok: true
  says: the 2026-11-17 swap succeeded
  for:
  - evidence-2
- id: eoa-bal
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfb9bf2dde6dcdc44d3b89ddb477f8503a3b9d0bb'
  is: '112150089819310891544322'
  says: the account 0xfb9bf2dd holds 112,150 MOONEY
  for:
  - notes
- id: eoa-code
  code: '0xfb9bf2dde6dcdc44d3b89ddb477f8503a3b9d0bb'
  is: empty
  says: that holder has no code and signs with its ECDSA key
  for:
  - notes
- id: recover
  source: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 133
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - justification
  - what
- id: permit-ok
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6c910b7573c48066c59c1f89069f6a6a8587be7d3bed5634ce4dce4fe71b28850287627824b30caaf6ac604b957c362abb5ad88bd9a7fb6a916e515afea743ad'
  from: '0x0000000000000000000000000000000000005678'
  is: 0x
  says: a permit signed by the named owner's ECDSA key succeeds
  for:
  - what
- id: permit-wrong
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  data: '0xd505accf000000000000000000000000fb9bf2dde6dcdc44d3b89ddb477f8503a3b9d0bb0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6c910b7573c48066c59c1f89069f6a6a8587be7d3bed5634ce4dce4fe71b28850287627824b30caaf6ac604b957c362abb5ad88bd9a7fb6a916e515afea743ad'
  from: '0x0000000000000000000000000000000000005678'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature naming another owner reverts with ''ERC20Permit: invalid signature'''
  for:
  - evidence-1
  - what
- id: approve
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0xfb9bf2dde6dcdc44d3b89ddb477f8503a3b9d0bb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  is: '1666450000'
  says: the token's own address holds 1,666.45 USDT
  for:
  - notes
- id: usdt-16m
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  at: 16000000
  is: '170000000'
  says: the token's own address held 170 USDT at block 16,000,000
  for:
  - notes
- id: self-bal
  call: '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20d4db1946859e2adb0e5acc2eac58047ad41395'
  is: '351164945969651800247807'
  says: the token's own address holds 351,164.95 MOONEY
  for:
  - notes
- id: no-swap-after-a
  logs: '0x6de28f1176311b7408329a4d21c2bd1441be157f'
  topic: '0xc42079f94a6350d7e6235f29174924f928cc2ac818eb64fed8004e115fbcca67'
  from: 26436042
  to: 26438000
  count: 0
  says: no later Swap in the pool up to block 26,438,000
  for:
  - what
- id: no-swap-after-b
  logs: '0x6de28f1176311b7408329a4d21c2bd1441be157f'
  topic: '0xc42079f94a6350d7e6235f29174924f928cc2ac818eb64fed8004e115fbcca67'
  from: 26438001
  to: 26438999
  count: 0
  says: no later Swap in the pool up to the block, so the 2026-11-17 swap is the last
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20d4db19, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (MOONEY, the GOLD family''s richest copy in use): OZ4 permit requires the
    recovered signer to equal the owner, no ERC-1271, beside approve; its 1% WETH pool holds 135.12 WETH, last swap
    found 2026-11-17; 1,666.45 USDT stuck at the token address (whose not established). INFORMATIONAL PQ-19, liveness.
    Refuter agreed; the reader added its two log checks to back ''last'' and reworded to ''last swap found''.'
related: []
---

## What happens

MOONEY, whose last swap found in its 1% WETH pool was on 2026-11-17, accepts a permit only when an ECDSA signature recovers to the owner named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x20d4db1946859e2adb0e5acc2eac58047ad41395#code) recovers the signer with OpenZeppelin ECDSA and reverts unless it equals the owner; nothing asks the owner's account.
- [Swap](https://etherscan.io/tx/0xbe88a36e915fe603050a42c6226ab6d8ed10892a9cba4b1f0644587ec056e0e5) of MOONEY through its Uniswap V3 WETH pool on 2026-11-17, the day before the block.

## Reviewer notes

### Mechanism

Tickets (contracts/Tickets.sol) is OpenZeppelin 4 ERC20 + draft ERC20Permit + Ownable; its own functions are print and redeem, both onlyOwner (lines 18-32). ERC20Permit.permit (draft-ERC20Permit.sol, lines 40-59) checks the deadline, takes the owner's nonce, builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 55; ecrecover through a plain call, no fixed gas amount) and requires it to equal the owner named in the call (line 56, 'ERC20Permit: invalid signature'), then sets the allowance. ERC20.approve (lines 130-133) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the runtime code, so a holder's account is never asked. Under EIP-8151 an account with real code no longer recovers; an EIP-7702 delegation still does. State at the block: name and symbol MOONEY, supply 2,618,757,244.6 MOONEY, owner the contract 0xee2ebccb...1bfc. The Uniswap V3 1% MOONEY/WETH pool 0x6de28f11...157f holds 446.87 million MOONEY and 135.12 WETH; its last Swap found before the block is at block 26,436,041 (2026-11-17). Holders include the plain account 0xfb9bf2dd...d0bb (112,150 MOONEY), which received MOONEY at block 26,436,296. A permit signed with a test key over MOONEY's domain succeeds at the block; the same signature naming that holder reverts with 'ERC20Permit: invalid signature'. approve from that holder returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused or retired address: its Uniswap V3 1% WETH pool holds 135.12 WETH and was swapped on 2026-11-17; Transfer logs of blocks 26,431,000-26,438,999 show 7 transfers.
- Ruled out: an ERC-1271 or code-first route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit calls ECDSA.recover directly.
- Ruled out: a break with nobody migrating: OpenZeppelin's ECDSA calls ecrecover with no fixed gas amount (all but 1/64 is forwarded).
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice. The owner contract's print and redeem take no signature.
- Ruled out: the 1,666.45 USDT and 351,164.95 MOONEY held at the token's own address: no function of this code moves tokens the contract holds; EIP-8151 does not change that. The USDT arrived in more than one transfer (170 USDT at block 16,000,000, 1,666.45 by block 18,000,000); whose loss it was is not shown, so whose is left unset.
- Ruled out: the family: the same permit code ran at the retired GOLD copy removed in this review; this address is its richest copy in use and carries the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
