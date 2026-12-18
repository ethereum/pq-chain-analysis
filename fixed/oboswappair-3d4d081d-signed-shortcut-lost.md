---
id: oboswappair-3d4d081d-signed-shortcut-lost
format: 2
title: The USDT/QTO Obo-LP holder loses permit if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve and burn stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  name: OboswapPair
  project: oboswap
  code: verified
  code_url: https://etherscan.io/address/0x3d4d081d44de67029aca2ed7656fad1ac68fbb26#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 12935
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell the pair's one LP holder to call approve directly if its account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: name
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: name()(string)
  is: Oboswap LPs
  says: the chain names the LP token Oboswap LPs
  for:
  - what
- id: token0
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: token0()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pair's token0 is 0xdac17f95...1ec7
  for:
  - what
- id: token1
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: token1()(address)
  is: '0xea01906843ea8d910658a2c485ffce7c104ab2b6'
  says: the pair's token1 is 0xea019068...b2b6
  for:
  - what
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token0 is USDT
  for:
  - what
- id: qto-sym
  call: '0xea01906843ea8d910658a2c485ffce7c104ab2b6'
  fn: symbol()(string)
  is: QTO
  says: token1 is QTO
  for:
  - what
- id: reserves
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '12948312350'
  - '154406767202342706630904'
  - '1794967367'
  says: reserves of 12,948.31 USDT and 154,406.77 QTO, updated 35 minutes before the block
  for:
  - what
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  is: '12948312350'
  says: the pair holds 12,948.31 USDT
  for:
  - what
- id: qto-held
  call: '0xea01906843ea8d910658a2c485ffce7c104ab2b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  is: '154406767202342706630904'
  says: the pair holds 154,406.77 QTO
  for:
  - what
- id: supply
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: totalSupply()(uint256)
  is: '43817804600413289'
  says: 'LP tokens are outstanding: providers hold shares of the reserves'
  for:
  - what
  - whose
- id: zero-lp
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only the 1,000 minimum LP units sit at the zero address
  for:
  - whose
- id: feeto
  call: '0xe71ec95e61f76e7dd86bba1c78a85f5e4b062e77'
  fn: feeTo()(address)
  is: '0x60afd01c8975b1fbc02afe38a9c9afbd3af648c9'
  says: the factory's fee recipient is 0x60afd01c...48c9
  for:
  - whose
- id: feeto-lp
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60afd01c8975b1fbc02afe38a9c9afbd3af648c9'
  is: '0'
  says: the factory's fee recipient holds none of the LP
  for:
  - whose
- id: permit-fn
  selector: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - notes
- id: approve-fn
  selector: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  file: OboswapPair.sol
  line: 183
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external {
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  file: OboswapPair.sol
  line: 192
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  file: OboswapPair.sol
  line: 193
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Oboswap: INVALID_SIGNATURE'');'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  file: OboswapPair.sol
  lines:
  - 165
  - 166
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn-body
  source: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  file: OboswapPair.sol
  lines:
  - 429
  - 435
  has: uint liquidity = balanceOf[address(this)];
  says: burn redeems the LP tokens sent to the pair for a share of the reserves, with no signature
  for:
  - evidence-2
  - justification
  - whose
- id: mint-to-holder
  logs: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 14158532
  to: 14158532
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000075346cb4b2a2ad5e43328268b190c47d2b2ba1bc'
  count: 1
  says: the pair's creation block mints LP tokens to 0x75346c…b1bc once
  for:
  - notes
- id: holder-lp
  call: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75346cb4b2a2ad5e43328268b190c47d2b2ba1bc'
  is: '43817804600412289'
  says: 0x75346c…b1bc holds every LP token but the 1,000 at the zero address
  for:
  - what
- id: holder-eoa
  code: '0x75346cb4b2a2ad5e43328268b190c47d2b2ba1bc'
  is: empty
  says: the one LP holder has no code at the block
  for:
  - what
- id: team
  source: '0x3d4d081d44de67029aca2ed7656fad1ac68fbb26'
  file: OboswapPair.sol
  line: 111
  has: string public constant name = 'Oboswap LPs';
  says: 'the verified source names the team: string public constant name = ''Oboswap LPs'';'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d4d081d, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: one liquidity provider exists, not several. Replace ''for its liquidity providers, who
    approve a spender of their LP tokens by an ECDSA-signed permit or a direct approve call'' with ''for its one
    liquidity provider, the account 0x75346cb4b2a2ad5e43328268b190c47d2b2ba1bc, which has held every LP token but
    the 1,000 locked minimum since the pair was created, and which can approve a spender of its LP tokens by an
    ECDSA-signed permit or a direct approve call''.; title: say ''The USDT/QTO Obo-LP h (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (richest OboswapPair in use, after the never-used 0xd422...8e7e was removed).
    permit requires ecrecover == owner (no ERC-1271) beside approve. USDT/QTO pair holding 12,948.31 USDT and 154,406.77
    QTO; one LP holder, 0x7534...b1bc (no code), holds all LP but the 1,000 minimum (users). INFORMATIONAL PQ-19,
    liveness. Refuter objected that the card spoke of many holders; the reader made it singular with the refuter''s
    checks and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team oboswap rests on `team`: OboswapPair.sol lines 111-111: string public constant name = 'Oboswap LPs';"
  claims: "625c62baa9f3c93b2f59871e9b551b759aa2ab496ac01314b6029eb09be8d118"
related: []
---

## What happens

This Oboswap LP pair holds 12,948.31 USDT and 154,406.77 QTO for its one liquidity provider, 0x75346cb4b2a2ad5e43328268b190c47d2b2ba1bc, which approves spenders by an ECDSA permit or a direct approve call. If that account takes real code it loses permit only; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0x3d4d081d44de67029aca2ed7656fad1ac68fbb26#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3d4d081d44de67029aca2ed7656fad1ac68fbb26#code) sets the caller's own allowance, and burn redeems LP tokens sent to the pair for their USDT and QTO, both without a signature.

## Reviewer notes

### Mechanism

permit (OboswapPair.sol lines 183-195) builds the EIP-712 digest with the holder's nonce, recovers the signer with plain ecrecover on line 192 (no fixed gas amount) and requires it to be non-zero and equal to the holder on line 193 before setting the allowance. approve (lines 165-168) sets the caller's own allowance with no signature. A holder can also exit without any allowance: it transfers its LP tokens to the pair and calls burn (line 429 on), which burns the pair's own LP balance and pays out both tokens pro rata. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegation still recovers. At the block the pair's reserves were last updated at time 1794967367, about 35 minutes before the block (time 1794969479), 43,817,804,600,413,289 LP units are outstanding, 1,000 of them at the zero address, and the factory's fee recipient 0x60afd01c...48c9 holds none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit (lines 183-195) has no such branch.
- Ruled out: a break with nobody migrating: permit calls ecrecover with no fixed gas amount (line 192); the dossier lists no replay of this pair.
- Ruled out: another signed function: permit's ecrecover on line 192 is the only recovery in the source.
- Ruled out: an unused or retired pair: the reserves changed about 35 minutes before the block and LP units beyond the zero address's 1,000 are outstanding. The family's never-used pair 0xd422498d65c8e0e321fdeb512ba52bbd8eb08e7e was removed, and this row carries the family's card (pairs get no per-copy rows).
- Ruled out: a conflict with filed pair cards (pancakepair-4ab6702b, xchangepair-094f645a, the UniswapV2Pair cards): they rate the same permit-beside-approve code an INFORMATIONAL notice; this card agrees.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
