---
id: tokenbank-a2979531-own-signature-only-exit
format: 2
title: TokenBank depositors whose accounts take real code cannot withdraw
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a depositor with real code; its bank is paid the signed fee, so the trader calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2979531480d746c1378355269130b4729de2d4d'
  name: TokenBank
  code: verified
  code_url: https://etherscan.io/address/0xa2979531480d746c1378355269130b4729de2d4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02c4e1c569acbb841d5a26fd2d423c41417ca072'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell depositors to withdraw or transfer their balance before moving their accounts to real code; the owner
  can move it with transfer.
evidence_level: source
checks:
- id: binded
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  fn: bindedToken()(address)
  is: '0x0b54C811Cd4FD4D27C2Ff0061C3831427D89B73c'
  says: the bank's bound token at the block is 0x0b54c811…b73c
  for:
  - evidence-3
- id: token-name
  call: '0x0b54c811cd4fd4d27c2ff0061c3831427d89b73c'
  fn: name()(string)
  is: Blueseeds Token
  says: the bound token's name is Blueseeds Token
  for:
  - evidence-3
- id: token-symbol
  call: '0x0b54c811cd4fd4d27c2ff0061c3831427d89b73c'
  fn: symbol()(string)
  is: BST
  says: the bound token's symbol is BST
  for:
  - evidence-3
- id: token-total
  call: '0x0b54c811cd4fd4d27c2ff0061c3831427d89b73c'
  fn: totalSupply()(uint256)
  is: '3410000000000000000000000'
  says: the bound token's total supply is 3,410,000 BST
  for:
  - evidence-3
- id: token-held
  call: '0x0b54c811cd4fd4d27c2ff0061c3831427d89b73c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2979531480d746c1378355269130b4729de2d4d'
  is: '3410000000000000000000000'
  says: the bank holds 3,410,000 BST, the token's whole supply
  for:
  - evidence-3
  - what
  - whose
- id: deposited
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  fn: deposited(address)(uint256)
  args:
  - '0xbb3e9c76b776699f7515276ffe8fdab6d7081e11'
  is: '2475490000000000000000000'
  says: the bank's record for 0xbb3e…1e11 is 2,475,490 BST
  for:
  - evidence-3
  - what
  - whose
- id: deposited-not-trader
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  fn: isTrader(address)(bool)
  args:
  - '0xbb3e9c76b776699f7515276ffe8fdab6d7081e11'
  is: false
  says: the account with that recorded balance is not a trader
  for:
  - justification
  - what
- id: owner
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  fn: owner()(address)
  is: '0x02C4E1C569ACBb841D5a26FD2D423c41417cA072'
  says: the owner at the block is 0x02c4e1c5…a072
  for:
  - action
  - what
- id: owner-code
  code: '0x02c4e1c569acbb841d5a26fd2d423c41417ca072'
  is: empty
  says: the owner account has no code, so it can send transactions
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x02c4e1c569acbb841d5a26fd2d423c41417ca072'
  is: 6
  says: the owner had sent 6 transactions at the block
  for:
  - action
  - what
- id: is-trader-owner
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  fn: isTrader(address)(bool)
  args:
  - '0x02c4e1c569acbb841d5a26fd2d423c41417ca072'
  is: true
  says: the owner is a trader at the block
  for:
  - action
- id: bank-deposits
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 487
  - 491
  has: deposited[receiver] = deposited[receiver].add(amount);
  says: depositTo credits the receiver's recorded balance and pulls the bound token in
  for:
  - what
  - whose
- id: withdraw-pays
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 536
  - 542
  has: bindedToken.safeTransfer(to, amount);
  says: a passing withdrawal reduces the depositor's recorded balance and pays the token out
  for:
  - what
  - whose
- id: transfer-moves
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 715
  - 730
  has: deposited[to] = deposited[to].add(amount);
  says: transfer moves a recorded balance from one account to another
  for:
  - action
  - what
- id: recover-withdraw
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 634
  - 637
  has: ecrecover(hashed, uint8(v), r, s) == from
  says: withdraw requests require the recovered signer to equal the depositor named as from
  for:
  - evidence-1
  - justification
  - what
- id: recover-transfer
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 773
  - 776
  has: ecrecover(hashed, uint8(v), r, s) == from
  says: transfer requests require the recovered signer to equal the depositor named as from
  for:
  - evidence-1
  - justification
  - what
- id: hash-withdraw
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 618
  - 632
  has: address(this), from, to, amount, fee, timestamp
  says: the signed message binds this bank, the depositor, the recipient, the amount, the fee and the timestamp
  for:
  - evidence-1
- id: only-trader-withdraw
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 552
  - 558
  has: bytes32[] calldata rsSigParams ) external onlyTrader
  says: bulkWithdraw can be called only by a trader
  for:
  - evidence-1
  - justification
  - what
- id: only-trader-transfer
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 648
  - 654
  has: bytes32[] calldata rsSigParams ) external onlyTrader
  says: bulkTransfer can be called only by a trader
  for:
  - evidence-1
  - justification
  - what
- id: owner-transfer
  source: '0xa2979531480d746c1378355269130b4729de2d4d'
  file: TokenBank.sol
  lines:
  - 696
  - 706
  has: function transfer( address from, address to, uint256 amount, uint256 fee ) external onlyOwner
  says: the owner can move any recorded balance with transfer, without a signature
  for:
  - action
  - what
- id: tx
  tx: '0xee904fae26c35bcae7f4558b26102187479580e3bddb77d8e77588f7dcd4dafc'
  to: '0xa2979531480d746c1378355269130b4729de2d4d'
  ok: true
  says: the November 2021 transfer transaction succeeded
  for:
  - evidence-2
- id: sig-recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0xdffd4005a42027f367e2b877af46a4448d55edf3182c0b6971d200f47b84a762000000000000000000000000000000000000000000000000000000000000001b95cfd96db252e0ef81b1b8fd77a1bd81f3f4d64a4850d8bdc034b6f17661d428173143e5f73d61f012ac9d8ccbbd410100a9cb082ac8fd76656abcb4b7edf4e3'
  is: '0x0000000000000000000000005c51522c1471f0d4d389a8120ee256c6b5079ca7'
  says: the transaction's signature recovers to the depositor it names, 0x5c51…9ca7
  for:
  - evidence-2
- id: deposited-before
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  fn: deposited(address)(uint256)
  args:
  - '0x5c51522c1471f0d4d389a8120ee256c6b5079ca7'
  at: 13530286
  is: '19418000000000000000000'
  says: the named depositor's recorded balance before the transaction was 19,418 BST
  for:
  - evidence-2
- id: trader-call
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  data: '0x3a8260dc000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000041ca6e23706d7280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000617fa8bd000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000005c51522c1471f0d4d389a8120ee256c6b5079ca7000000000000000000000000bb3e9c76b776699f7515276ffe8fdab6d7081e11000000000000000000000000000000000000000000000000000000000000000295cfd96db252e0ef81b1b8fd77a1bd81f3f4d64a4850d8bdc034b6f17661d428173143e5f73d61f012ac9d8ccbbd410100a9cb082ac8fd76656abcb4b7edf4e3'
  from: '0x7e36f9d29004851c6338d5a173fe7563e4d109fd'
  at: 13530286
  is: 0x
  says: the same request succeeds from the trader one block before the transaction
  for:
  - evidence-2
- id: stranger-call
  call: '0xa2979531480d746c1378355269130b4729de2d4d'
  data: '0x3a8260dc000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000041ca6e23706d7280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000617fa8bd000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000005c51522c1471f0d4d389a8120ee256c6b5079ca7000000000000000000000000bb3e9c76b776699f7515276ffe8fdab6d7081e11000000000000000000000000000000000000000000000000000000000000000295cfd96db252e0ef81b1b8fd77a1bd81f3f4d64a4850d8bdc034b6f17661d428173143e5f73d61f012ac9d8ccbbd410100a9cb082ac8fd76656abcb4b7edf4e3'
  from: '0x000000000000000000000000000000000000beef'
  at: 13530286
  reverts: true
  says: the same request reverts from an account that is not a trader
  for:
  - evidence-2
  - justification
- id: transferred-log
  logs: '0xa2979531480d746c1378355269130b4729de2d4d'
  topic: '0x719f07acaada4d190eb2be1296b8da03dcd2ea312d0c8d1e16f58768a7a9aa12'
  from: 13530287
  to: 13530287
  topics:
  - '0x0000000000000000000000005c51522c1471f0d4d389a8120ee256c6b5079ca7'
  count: 1
  has: 41ca6e23706d7280000
  says: the transaction emitted Transferred for the depositor and 19,418 BST
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches; a 7702
    delegation recovers
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xa2979531480d746c1378355269130b4729de2d4d'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 signature-acceptance selector
  for:
  - notes
- id: no-proxy
  storage: '0xa2979531480d746c1378355269130b4729de2d4d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xa2979531480d746c1378355269130b4729de2d4d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: "pays"
  source: "0xa2979531480d746c1378355269130b4729de2d4d"
  file: "TokenBank.sol"
  line: 537
  has: "deposited[feeCollector] = deposited[feeCollector].add(fee);"
  says: "the signed fee is credited to the fee collector"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0xa2979531480d746c1378355269130b4729de2d4d"
  fn: "feeCollector()(address)"
  is: "0x92e1bc8ff6cb4178b2aa4517c62f1a9efe4f5614"
  says: "the fee collector is set at the block"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2979531, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: TokenBank 0xa2979531 (verified, not a proxy): bulkWithdraw and bulkTransfer move a depositor''s
    balance only on that depositor''s own ECDSA signature, which only a trader can submit; no ERC-1271 path. PQ-16
    migration notice, INFORMATIONAL, impact liveness, unfixed: no-vouch: the depositor whose signature is required
    loses and a trader sends the checking call, so the depositor cannot send it or vouch. The live owner EOA (nonce
    6) can move any recorded balance to another account with transfer, without a signature. The bank holds the whole
    3,410,000 BST supply (unpriced, $0) and one recorded depositor balance is 2,475,490 BST. Refuter agreed with
    no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Trader-sent bulkWithdraw/bulkTransfer recover the depositor's ECDSA with no ERC-1271 path; owner can move balances; no other card."
  claims: "f43b04d8d279c472a9bded9696ea18ff7134f79e49bc854784833e49b8ff5ac6"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Trader-sent bulkWithdraw/bulkTransfer recover the depositor's ECDSA with no ERC-1271 path; owner can move balances; no other card."
  claims: "f43b04d8d279c472a9bded9696ea18ff7134f79e49bc854784833e49b8ff5ac6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends the call and its bank is paid the signed fee, so it calls the depositor's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The trader sends the call and its bank is paid the signed fee, so by the sender ruling it can call the depositor's wallet first: covered."
  claims: "a654ee1688ba637dcee294d2b4f013f101b1bb0f276e8ace92018cf585241f11"
related: []
---

## What happens

This bank pays out or transfers a balance on the depositor's ECDSA signature. The owner can also move a balance directly. The trader sends the call and its bank is paid the signed fee, so it loses if the signature fails and can call the depositor's wallet first, which vouches.

## Evidence

- [bulkWithdraw and bulkTransfer](https://etherscan.io/address/0xa2979531480d746c1378355269130b4729de2d4d#code) recover the depositor's signature with ecrecover, require it to equal the depositor named in the request, and are open only to a trader.
- [A 2021 transfer](https://etherscan.io/tx/0xee904fae26c35bcae7f4558b26102187479580e3bddb77d8e77588f7dcd4dafc) moved 19,418 BST on the depositor's signature; the trader sent it, and the same call reverts from another sender.
- [The bank](https://etherscan.io/address/0xa2979531480d746c1378355269130b4729de2d4d#code) holds the whole 3,410,000 BST supply of its bound token, and its record for one account, 0xbb3e…1e11, shows 2,475,490 BST.

## Reviewer notes

### Mechanism

TokenBank is a custodial bank for one ERC-20 token (bindedToken, 379); depositTo credits deposited[receiver] (487-491). A depositor's own ways to move a balance are bulkWithdraw (552-591) and bulkTransfer (648-687), both onlyTrader. _verifyWithdrawSigner (605-638) and _verifyTransferSigner (744-777) hash address(this), from, to, amount, fee, timestamp with the signed-message prefix and require ecrecover(hashed, uint8(v), r, s) == from (635, 774). A passing withdrawal subtracts amount+fee from deposited[from] and sends the token to to (536-542); a passing transfer moves the balance to deposited[to] (715-730). The recovered address is the depositor named in the call, not a key. The trader sends the call and its bank is paid the signed fee, so it loses by a failure and can call the depositor's wallet first, whose code vouches. The owner (onlyOwner) can move any deposited balance to another account with transfer (696-706, 715-730) without a signature; it is a live EOA (nonce 6) and a trader, so the funds are not locked for good. An EIP-7702 delegation still recovers. Use: a 2021 bulkTransfer (tx 0xee904fae…, block 13,530,287) moved 19,418 BST on the depositor's signature; the census puts the last recovery there (a lead), and nothing pauses the functions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call by the depositor: bulkWithdraw and bulkTransfer are onlyTrader (558, 654); the 2021 request succeeds from the trader and reverts from a non-trader (trader-call, stranger-call).
- Ruled out: an ERC-1271 path: the only check is ecrecover compared with from (634-637, 773-776); the runtime code holds no ERC-1271 selector (no-1271).
- Ruled out: a fixed gas amount: ecrecover is the plain Solidity precompile call, forwarding the gas left (635, 774).
- Ruled out: a stored signer key that could be rotated: the recovered address is compared with from, the depositor named in the request (635, 774).
- Ruled out: a path closed for good: the owner is a live EOA (nonce 6) and a trader, and nothing pauses the functions (owner, owner-code, owner-nonce).
- Ruled out: a second depositor exit: the owner's transfer only moves the balance to another recorded account (696-706, 715-730); it needs the owner (liveness).
- Ruled out: a signature re-checked later: the signature is checked and used in the same call; nothing stores it.
- Ruled out: a copy or implementation: not a proxy, the EIP-1967 slot is empty (no-proxy), and the code has no upgradeTo selector (no-upgrade).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
