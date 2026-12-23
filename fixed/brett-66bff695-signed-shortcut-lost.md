---
id: brett-66bff695-signed-shortcut-lost
format: 2
title: Brett holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  name: Brett
  code: verified
  code_url: https://etherscan.io/address/0x66bff695f3b16a824869a8018a3a6e3685241269#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4240
  basis: held
activity: {}
impact: liveness
action: Tell BRETT holders whose accounts will take real code to approve spenders by a direct call instead of a
  signed permit.
evidence_level: source
checks:
- id: name
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: name()(string)
  is: Brett
  says: the token's name is Brett
  for:
  - what
- id: symbol
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: symbol()(string)
  is: BRETT
  says: the token's symbol is BRETT
  for:
  - what
- id: supply
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000000'
  says: the supply is 1,000,000,000,000 BRETT
  for:
  - notes
- id: usdt-before
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66bff695f3b16a824869a8018a3a6e3685241269'
  at: 20558593
  is: '0'
  says: the token's address held no USDT at block 20,558,593
  for:
  - notes
- id: usdt-in
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000f89d7b9c864f589bbf53a82105107622b35eaa40'
  - '0x00000000000000000000000066bff695f3b16a824869a8018a3a6e3685241269'
  from: 20558593
  to: 20559569
  count: 1
  says: one USDT transfer from 0xf89d7b9c to the token's address, at block 20,559,426
  for:
  - notes
- id: usdt-sender-code
  code: '0xf89d7b9c864f589bbf53a82105107622b35eaa40'
  is: empty
  says: the USDT sender has no code
  for:
  - notes
- id: usdt-sender-nonce
  nonce: '0xf89d7b9c864f589bbf53a82105107622b35eaa40'
  is: 7382519
  says: the USDT sender has sent 7,382,519 transactions
  for:
  - notes
- id: owner
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced
  for:
  - notes
- id: pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x66bff695f3b16a824869a8018a3a6e3685241269'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x6df064f04ddfb2bb53da21af9d56701726700145'
  says: the Uniswap V2 factory lists 0x6df064f0 as the BRETT/WETH pair
  for:
  - evidence-2
  - what
- id: reserves
  call: '0x6df064f04ddfb2bb53da21af9d56701726700145'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '227766745217370632561615480241'
  - '15870686517462906919'
  - '1794887567'
  says: the pair holds 227.77 billion BRETT and 15.87 WETH; reserves last changed at 1794887567 (2026-11-17)
  for:
  - evidence-2
  - what
- id: pair-bal
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6df064f04ddfb2bb53da21af9d56701726700145'
  is: '227766745217370632561615480241'
  says: the pair holds 22.8% of the BRETT supply
  for:
  - notes
- id: swap-log
  logs: '0x6df064f04ddfb2bb53da21af9d56701726700145'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26432198
  to: 26432198
  count: 1
  says: the pair logged a Swap at block 26,432,198 (2026-11-17)
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0x7ba0d4395f5881c0f4972e0ccc39133916d2db74ecbe1a0c9c5620aaad84fc9b'
  to: '0x0000000055ec25287227aa8693471ee5f89221be'
  ok: true
  says: the 2026-11-17 swap succeeded
  for:
  - evidence-2
- id: eoa-bal
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9f8669c1149278e65a5a0969060e5d3650f433a7'
  is: '7888888000000006274653384'
  says: the account 0x9f8669c1 holds 7,888,888 BRETT
  for:
  - notes
- id: eoa-code
  code: '0x9f8669c1149278e65a5a0969060e5d3650f433a7'
  is: empty
  says: that holder has no code and signs with its ECDSA key
  for:
  - notes
- id: dlg-bal
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: balanceOf(address)(uint256)
  args:
  - '0xedd5c22bf56f0fa245d004cc83ce2a7081966664'
  is: '1000690733992987350329650555'
  says: the account 0xedd5c22b holds about 1.0007 billion BRETT
  for:
  - notes
- id: dlg-code
  code: '0xedd5c22bf56f0fa245d004cc83ce2a7081966664'
  is: delegation
  says: that holder has an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - notes
- id: recover
  source: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  file: Brett.sol
  line: 2218
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  file: Brett.sol
  lines:
  - 2219
  - 2221
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  file: Brett.sol
  lines:
  - 1971
  - 1975
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - justification
  - what
- id: permit-ok
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bcefcaa65df850b75ed8228b52fdb468046b7afa7b32e9b8eb67e7728104fee380cb8162c0ac2688c9485f69b387ac4ef6ab281a15f88341e1651485dee579331'
  from: '0x0000000000000000000000000000000000005678'
  is: 0x
  says: a permit signed by the named owner's ECDSA key succeeds
  for:
  - what
- id: permit-wrong
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  data: '0xd505accf0000000000000000000000009f8669c1149278e65a5a0969060e5d3650f433a70000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bcefcaa65df850b75ed8228b52fdb468046b7afa7b32e9b8eb67e7728104fee380cb8162c0ac2688c9485f69b387ac4ef6ab281a15f88341e1651485dee579331'
  from: '0x0000000000000000000000000000000000005678'
  reverts_with: '0x4b800e460000000000000000000000000769be6ac5503b990a82cab00b8e7ac2963a8c770000000000000000000000009f8669c1149278e65a5a0969060e5d3650f433a7'
  says: the same signature naming another owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - what
- id: approve
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9f8669c1149278e65a5a0969060e5d3650f433a7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x66bff695f3b16a824869a8018a3a6e3685241269'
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
  - '0x66bff695f3b16a824869a8018a3a6e3685241269'
  is: '4244000000'
  says: the token's own address holds 4,244 USDT
  for:
  - notes
- id: self-bal
  call: '0x66bff695f3b16a824869a8018a3a6e3685241269'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66bff695f3b16a824869a8018a3a6e3685241269'
  is: '1071904987720347627250863'
  says: the token's own address holds 1,071,904.99 BRETT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-66bff695, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Brett, the Spring family''s richest copy in use): OZ5 permit, ECDSA only,
    no ERC-1271, beside approve; ownership renounced; its V2 WETH pair holds 15.87 WETH and last swapped 2026-11-17
    (reserve timestamp); 4,244 USDT stuck at the token address (whose not established). INFORMATIONAL PQ-19, liveness.
    Refuter agreed with no objection.'
related: []
---

## What happens

Brett (BRETT), last swapped in its WETH pair on 2026-11-17, accepts a permit only when an ECDSA signature recovers to the owner named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x66bff695f3b16a824869a8018a3a6e3685241269#code) recovers the signer with OpenZeppelin ECDSA and reverts unless it equals the owner; nothing asks the owner's account.
- [Swap](https://etherscan.io/tx/0x7ba0d4395f5881c0f4972e0ccc39133916d2db74ecbe1a0c9c5620aaad84fc9b) of WETH for BRETT through its Uniswap V2 pair on 2026-11-17, the day before the block.

## Reviewer notes

### Mechanism

Brett is OpenZeppelin 5 ERC20 + ERC20Permit + Ownable with only a constructor of its own (Brett.sol, lines 2256-2263). ERC20Permit.permit (lines 2201-2224) checks the deadline, takes the owner's nonce, builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 2218; ecrecover through a plain call, no fixed gas amount) and reverts with ERC2612InvalidSigner unless the signer equals the owner named in the call (lines 2219-2221), then sets the allowance. ERC20.approve (lines 1971-1975) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the runtime code, so a holder's account is never asked. Under EIP-8151 an account with real code no longer recovers; an EIP-7702 delegation still does. State at the block: owner() is the zero address (ownership renounced), supply 1e12 BRETT; the Uniswap V2 WETH pair 0x6df064f0...0145 holds 227.77 billion BRETT and 15.87 WETH, last swap 2026-11-17 (block 26,432,198). Holders seen in Transfer logs of blocks 26,419,000-26,438,999 include the plain account 0x9f8669c1...33a7 (7,888,888 BRETT, no code) and 0xedd5c22b...6664 (about 1.0007 billion BRETT, an EIP-7702 delegation, which keeps permit). A permit signed with a test key over Brett's domain succeeds at the block; the same signature naming another owner reverts with ERC2612InvalidSigner. approve from a plain holder returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused or retired address: its WETH pair holds 15.87 WETH and was swapped on 2026-11-17; Transfer logs of blocks 26,419,000-26,438,999 show 12 transfers among several holders.
- Ruled out: an ERC-1271 or code-first route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit calls ECDSA.recover directly.
- Ruled out: a break with nobody migrating: OpenZeppelin's ECDSA calls ecrecover with no fixed gas amount (all but 1/64 is forwarded).
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice.
- Ruled out: the 4,244 USDT and 1,071,904.99 BRETT held at the token's own address: no function of this code moves tokens the contract holds, and owner() is zero; this lock exists today and EIP-8151 does not change it. The USDT arrived in one transfer at block 20,559,426 (2024-08-19) from 0xf89d7b9c...aa40, a plain account with 7,382,519 transactions; whose loss it was is not shown, so whose is left unset. BRETT holders (the WETH pair, the plain account 0x9f8669c1, the delegated 0xedd5c22b) hold their own tokens.
- Ruled out: the family: the same permit check bytes ran at the retired Spring (SPR) copy removed in this review; this address is its richest copy in use and carries the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
