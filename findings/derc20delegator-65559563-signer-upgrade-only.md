---
id: derc20delegator-65559563-signer-upgrade-only
format: 2
title: Dice.finance bets stop if the dealer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the dealer key's account takes real code; the key is fixed in code and only an upgrade
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  name: DErc20Delegator
  code: verified
  code_url: https://etherscan.io/address/0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213#code
  proxy_of: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf5bc663bca33af81e2fb8f72d24cad0d14665871'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have the admin upgrade the implementation to a new dealer key before the dealer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  line: 1274
  has: address addr = ecrecover(prefixedHash, v, r, s);
  says: recoverSigner2 recovers the signature with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: dealer
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  line: 1164
  has: require(recoverSigner2(dealerhash, v, r, s) == 0x12e0DBDfC5dAD8519cD69Ec2C29C1a0f8593ba90);
  says: betdice requires the recovered address to equal the dealer key 0x12e0DBDfC5dAD8519cD69Ec2C29C1a0f8593ba90
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bet-entry
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  line: 1136
  has: function betdice(uint amount, uint choose, bytes32 dealerhash, bytes memory dealerSign) public nonReentrant
    returns (bool) {
  says: betdice is the public entry point that checks the dealer signature
  for:
  - evidence-1
  - what
- id: player
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  line: 1170
  has: betContent[uint(dealerhash)].playerAddress = msg.sender;
  says: betdice records its caller as the bet's player
  for:
  - what
- id: payer
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  line: 1174
  has: uint actualBetAmount = doTransferIn(msg.sender, amount);
  says: betdice pulls the bet's USDT stake from its caller
  for:
  - what
- id: maxbet
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  line: 1245
  has: require(maxbet1 >= amount, "MAX_AMOUNT_ERROR3");
  says: a bet must fit within the contract's USDT balance times choose / 990
  for:
  - evidence-3
  - what
- id: cashprior
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  lines:
  - 1743
  - 1746
  has: return token.balanceOf(address(this));
  says: the bet limit reads the contract's balance of its underlying token
  for:
  - evidence-3
  - what
- id: underlying
  call: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  fn: underlying()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the contract's underlying token is USDT
  for:
  - evidence-3
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  is: 0
  says: the contract held no USDT at the block
  for:
  - evidence-3
  - what
- id: bet-reverts
  call: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  fn: betdice(uint256,uint256,bytes32,bytes)(bool)
  args:
  - 1
  - 2
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: MAX_AMOUNT_ERROR3
  says: a player's bet call reverts at the bet-size check at the block
  for:
  - evidence-3
  - what
- id: impl
  call: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  fn: implementation()(address)
  is: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  says: the delegator runs the implementation at 0xf0C6B5Be1Da70e9142a3B1Ae3e53DdE6a41F9213
  for:
  - justification
  - proxy_of
  - upgradeable
  - what
- id: setimpl-gate
  source: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  file: DErc20Delegator.sol
  line: 302
  has: 'require(msg.sender == admin, "CErc20Delegator::_setImplementation: Caller must be admin");'
  says: only the admin can set the delegator's implementation
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: setimpl-write
  source: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  file: DErc20Delegator.sol
  line: 309
  has: implementation = implementation_;
  says: _setImplementation writes the implementation the delegator delegates to
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: admin
  call: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  fn: admin()(address)
  is: '0xf5bc663bca33af81e2fb8f72d24cad0d14665871'
  says: the admin is 0xF5bC663Bca33af81E2fb8f72D24Cad0D14665871 at the block
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: admin-code
  code: '0xf5bc663bca33af81e2fb8f72d24cad0d14665871'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - evidence-2
- id: admin-nonce
  nonce: '0xf5bc663bca33af81e2fb8f72d24cad0d14665871'
  is: 358
  says: the admin account has sent 358 transactions, so its key is live
  for:
  - action
  - evidence-2
- id: dealer-code
  code: '0x12e0dbdfc5dad8519cd69ec2c29c1a0f8593ba90'
  is: empty
  says: the dealer account has no code at the block
  for:
  - action
  - justification
  - what
- id: dealer-nonce
  nonce: '0x12e0dbdfc5dad8519cd69ec2c29c1a0f8593ba90'
  is: 4
  says: the dealer account has sent 4 transactions, so its key is live
  for:
  - notes
- id: const
  bytecode: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  has: 7312e0dbdfc5dad8519cd69ec2c29c1a0f8593ba90
  says: the dealer key is pushed as a constant in the implementation's runtime code
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  fn: name()(string)
  is: 'Dice.finance diceUSDT '
  says: the token name is Dice.finance diceUSDT
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing when the recovered account has real code
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no final ERC-1271 selector
  for:
  - notes
- id: no1271b
  bytecode: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
  for:
  - notes
- id: dice-bal
  call: '0xcf67ced76e8356366291246a9222169f4dbdbe64'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  is: 0
  says: the contract held no diceToken at the block
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  is: 0
  says: the contract held no ETH at the block
  for:
  - notes
- id: totalsupply
  call: '0x65559563a65e2c2039ba664a4b901ed76a8cfd53'
  fn: totalSupply()(uint256)
  is: 0
  says: the contract had no cToken supply at the block
  for:
  - notes
- id: divsupply
  source: '0xf0c6b5be1da70e9142a3b1ae3e53dde6a41f9213'
  file: DErc20Delegate.sol
  line: 1181
  has: (MathError err4, uint rational) = divUInt(scaledNumerator4, totalSupply);
  says: betdice divides by totalSupply before returning
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65559563, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: DErc20Delegator (diceUSDT, Dice.finance) delegatecalls its implementation; betdice (DErc20Delegate.sol
    1136-1192) requires recoverSigner2(dealerhash,v,r,s) == 0x12e0DBDfC5dAD8519cD69Ec2C29C1a0f8593ba90 (1164) after
    prefixing the hash (1271-1277, ecrecover at 1274). The dealer address is a literal in the implementation code,
    so the root issue is signer-upgrade-only (PQ-17), not fixed-signer: the delegator''s admin 0xF5bC...5871 (EOA,
    nonce 358) can replace the implementation via admin-only _setImplementation (301-314). betdice records msg.sender
    as the player (1170), pulls USDT from msg.sender (1174); the player sends the call and the dealer cannot vouch
    first: unfixed no-vouch under the lead''s interim on #209. At the block the contract holds 0 USDT and totalSupply
    is 0, so getMaxBet reverts MAX_AMOUNT_ERROR3 and betdice is dormant, reopenable by a USDT transfer or a mint;
    the dealer 0x12e0...ba90 has no code and nonce 4. Fix: have the admin upgrade the implementation to a new dealer
    key before the dealer''s account takes real code. Refuter r-65559563 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: betdice recovers the dealer fixed in the implementation and the player sends it (no-vouch); the delegator admin can replace the implementation; dormant at 0 USDT, reopenable; no other card covers it."
  claims: "703bdcc8501c4bdf0b09731333570099d488e31a8b32e3daf086bd95c2334a72"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Players submit the dealer's signature and lose the bet; the dealer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "2d5d03c4b8d79b20b63d3ecb0aabe95526efccdc18ba4e6c5a792ed93b497ee8"
related: []
---

## What happens

The diceUSDT delegator takes bets only when ECDSA recovers the dealer key fixed in code. If the dealer's account takes real code, players lose the bet; the dealer does not lose and cannot vouch. At the block it holds no USDT, so betdice reverts; only an admin upgrade replaces the key.

## Evidence

- [betdice](https://etherscan.io/address/0xf0C6B5Be1Da70e9142a3B1Ae3e53DdE6a41F9213#code) requires the recovered signer to equal the dealer key 0x12e0DBDfC5dAD8519cD69Ec2C29C1a0f8593ba90 fixed in its code.
- [The Dice.finance diceUSDT delegator](https://etherscan.io/address/0x65559563a65e2c2039ba664a4b901ed76a8cfd53#code) lets its admin 0xF5bC663Bca33af81E2fb8f72D24Cad0D14665871 replace the implementation; the admin has no code and nonce 358.
- [The contract](https://etherscan.io/address/0x65559563a65e2c2039ba664a4b901ed76a8cfd53) holds 0 USDT at the block, so betdice reverts at its bet-size check (MAX_AMOUNT_ERROR3).

## Reviewer notes

### Mechanism

betdice (DErc20Delegate.sol 1136-1192) takes amount, choose, dealerhash and a 65-byte dealerSign, splits v/r/s, normalizes v to 27 or 28, and requires recoverSigner2(dealerhash, v, r, s) == 0x12e0DBDfC5dAD8519cD69Ec2C29C1a0f8593ba90 (1164). recoverSigner2 (1271-1277) prefixes dealerhash with the Signed Message prefix and calls ecrecover (1274). On success betdice records the bet with playerAddress = msg.sender (1170), pulls amount of USDT from msg.sender (1174) and transfers diceToken when it holds enough (1188-1190); line 1181 divides by totalSupply. The dealer address is a literal in the implementation code and a constant in its runtime bytecode; no function writes it. The delegator 0x65559563a65e2c2039ba664a4b901ed76a8cfd53 delegatecalls its implementation (DErc20Delegator.sol 555-566, 572-577), and its admin-only _setImplementation (301-314) writes implementation: a code upgrade replaces the key; admin 0xF5bC663Bca33af81E2fb8f72D24Cad0D14665871 is an EOA with nonce 358. At the block it holds 0 USDT and totalSupply is 0, so getMaxBet (1238-1246, reading balanceOf(this), 1743-1746) reverts with MAX_AMOUNT_ERROR3: betdice is dormant; a USDT transfer or a mint reopens it. The player loses the bet and the dealer does not lose; the dealer 0x12e0DBDfC5dAD8519cD69Ec2C29C1a0f8593ba90 is an EOA with nonce 4.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a dealer with real code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation; recoverSigner2 calls ecrecover directly (1274).
- Ruled out: A function that replaces the dealer key: the address appears only at 1164; the only write to implementation is the admin-gated _setImplementation (301-314) and the constructor (288).
- Ruled out: A direct bet without the dealer signature: betdice checks recoverSigner2 == dealer before recording (1164-1170); revealdice (1194) only pays the recorded player.
- Ruled out: Fixed gas: recoverSigner2 uses Solidity's ecrecover builtin, which forwards all remaining gas.
- Ruled out: A signature relied on before its check: it is checked in the same call that records the bet.
- Ruled out: Path live: getCashPrior() is 0 (USDT balance 0) and totalSupply is 0, so getMaxBet reverts with MAX_AMOUNT_ERROR3 and line 1181 divides by 0; betdice is dormant, reopened by a USDT transfer or a mint; the admin key is live (nonce 358).
- Ruled out: the interim no-vouch reading: the player loses the bet and the dealer (signer) does not lose; third-party holds (PQ-17 rulings #3442, #3437; #4368).
- Ruled out: The dealer account 0x12e0DBDfC5dAD8519cD69Ec2C29C1a0f8593ba90 has no code and nonce 4; an EIP-7702 delegation keeps working.
- Ruled out: Other copies: the dossier lists none.
- Ruled out: Assets at the block: 0 USDT, 0 diceToken, 0 ETH, totalSupply 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
