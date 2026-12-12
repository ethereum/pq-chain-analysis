---
id: contract-1932da62-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code must post orders on chain with order()
status: candidate
severity: INFORMATIONAL
justification: Only off-chain signed orders of makers with real code stop filling; order() and withdrawals stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  code: bytecode
  code_url: https://etherscan.io/address/0x1932da6223978011def37484129aeb5ae61c4c6c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc9da660045b0686a28f21f380be0e9c10e8fecb9'
value:
  usd: 14
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: or
  bytecode: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  has: 60002060009054906101000a900460ff168061162f575084
  says: trade skips the recovery when orders[maker][hash] is set
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  has: 600160065460405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: otherwise it recovers, by address 1, the eth_sign-prefixed order hash
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  has: 6000865af1151561160e57600080fd5b50506020604051035173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must equal the maker argument
  for:
  - evidence-1
  - justification
  - what
- id: store
  bytecode: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  has: '60016008600033'
  says: order() sets orders[msg.sender][hash] to true
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-trade
  selector: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: trade takes the maker, the order terms and v, r, s
  for:
  - what
- id: sel-order
  selector: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: order() posts an order on chain with no signature
  for:
  - action
  - justification
  - what
- id: sel-withdraw
  selector: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  fn: withdraw(uint256)
  says: withdraw takes only an amount
  for:
  - evidence-2
- id: withdraw
  bytecode: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168160405160006040518083038185875af1925050501515
  says: withdraw sends the amount to msg.sender with all remaining gas, after debiting its own balance
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1932da6223978011def37484129aeb5ae61c4c6c'
  is: '8000000000000000'
  says: the exchange holds 0.008 ETH
  for:
  - whose
- id: fee-acct
  call: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  fn: feeAccount()(address)
  is: '0xc9da660045b0686a28f21f380be0e9c10e8fecb9'
  says: fees are credited to the admin's address
  for:
  - whose
- id: fee-bal
  call: '0x1932da6223978011def37484129aeb5ae61c4c6c'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xc9da660045b0686a28f21f380be0e9c10e8fecb9'
  is: '1000000000000000'
  says: 0.001 of the 0.008 ETH held is the fee account's balance
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1932da62, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: 0.001 of the 0.008 ETH is credited to feeAccount, the operator''s admin key; whose should
    be mixed, not users (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange, read from bytecode: trade() fills an order stored by order()
    or whose eth_sign hash recovers (all gas) to the maker; no ERC-1271; withdraw pays the caller''s own balance
    with all gas and no signature. A maker that moves its account to real code loses only the signed route and can
    post the same order with order(): migration notice, LOW to INFORMATIONAL, same pattern. Reader corrections:
    whose users to mixed after the refuter (0.001 of the 0.008 ETH held is credited to feeAccount, the admin 0xc9da...ecb9;
    checks fee-acct, fee-bal); and, reopened, What happens now says the contract is idle (0 calls in 90 days) but
    its signed path open. Stays candidate: bytecode evidence only.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show trade skips recovery when orders[maker][hash] is set (or), else ecrecover must equal the maker (ecr, cmp); order() stores it unsigned (store) and withdraw pays unsigned"
  claims: "05d509549ef1ca5d1b8076b0d006eda1c760f021c3b708425a1cb382f659cc32"
related: []
---

## What happens

This exchange fills an order the maker signed with ECDSA or posted with order(). It is idle, with no calls in 90 days, but open. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it, and withdrawals need no signature.

## Evidence

- [Runtime code](https://etherscan.io/address/0x1932da6223978011def37484129aeb5ae61c4c6c#code) fills an order the maker stored with order() or whose signed hash recovers to the maker; no ERC-1271.
- [The same code](https://etherscan.io/address/0x1932da6223978011def37484129aeb5ae61c4c6c#code) pays withdraw() to the caller from its own balance, with no signature.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. EtherDelta-style exchange (trade, order, cancelOrder, availableVolume, testTrade, deposit, withdraw, depositToken, withdrawToken, tokenFallback, admin). trade (0x0a19b14a) jumps to 0x13b4, hashes the order with sha256 (precompile 2, pc 0x14b3) and keeps the hash in slot 6; it accepts the order if orders[user][hash] (mapping at slot 8) is set (pc 0x1529-0x153e short-circuits to 0x162f) or if ecrecover (address 1, all remaining gas, pc 0x1603) of keccak('\x19Ethereum Signed Message:\n32', hash) equals the user argument (pc 0x162e EQ); then expiry and orderFills (slot 9). order() (0x0b927666) sets orders[msg.sender][hash] = true at pc 0x1aa7 with no signature, so a maker can place the same order directly. availableVolume and cancelOrder hold the other two recoveries. withdraw (0x2e1a7d4d, body 0x203a) requires tokens[0][msg.sender] >= amount, debits it and sends ETH to msg.sender with all gas (pc 0x21af). admin() is 0xc9da...ecb9 (nonce 46); its functions set fees, the fee account, account levels and the admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored-key notice: the recovered address is compared with the maker named in the trade, and that maker can place the same order by a direct call to order().
- Ruled out: An ERC-1271 route: the code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: A fixed gas amount: the ecrecover CALL forwards all remaining gas (GAS opcode), not a constant.
- Ruled out: Locked funds: withdraw pays the caller's own ETH balance with all gas and no signature.
- Ruled out: The old LOW rating: a maker must move its own account to real code first, so this is a migration notice.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
