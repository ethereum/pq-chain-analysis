---
id: exchange-205b2af2-signed-shortcut-lost
format: 2
title: Exchange depositors with real code lose operator-relayed withdrawals and trades
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a depositor who moves its account to real code; a delayed direct withdrawal stays open.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x205b2af20a899ed61788300c5b268c512d6b1cce"
  name: "Exchange"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x205b2af20a899ed61788300c5b268c512d6b1cce#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 164
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: no-vouch
action: Ask depositors to withdraw with withdrawRequest and withdrawUser before moving to real code that refuses a 2,300-gas transfer.
evidence_level: source
checks:
- id: sig-withdraw
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 557
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: withdrawAdmin requires the user's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: gate-withdraw
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 554
  has: external onlyRole(ROLE_WITHDRAW) {
  says: only a holder of the withdraw role may send withdrawAdmin
  for:
  - evidence-1
  - what
- id: sig-transfer
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 610
  has: v, r, s) == from);
  says: transferTokens requires the sender's ECDSA signature
  for:
  - what
- id: sig-trade
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  lines:
  - 688
  - 689
  has: require(rightSigner == right.maker);
  says: trade requires both makers' ECDSA signatures
  for:
  - what
- id: gate-trade
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 644
  has: checkRole(msg.sender, ROLE_TRADE);
  says: only a holder of the trade role may send trade
  for:
  - what
- id: role-1
  call: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  fn: hasRole(address,string)(bool)
  args:
  - '0x055b5d812daa02b54779f546298327c94fa79a4b'
  - withdraw
  is: true
  says: the deployer holds the withdraw role
  for:
  - evidence-1
  - what
- id: role-2
  call: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  fn: hasRole(address,string)(bool)
  args:
  - '0xe06a8ef92148392e9941f61c471b0926efe594a8'
  - withdraw
  is: true
  says: a second operator account holds the withdraw role
  for:
  - evidence-1
  - what
- id: role-1-eoa
  code: '0x055b5d812daa02b54779f546298327c94fa79a4b'
  is: empty
  says: the deployer is an account without code
  for:
  - what
- id: role-2-eoa
  code: '0xe06a8ef92148392e9941f61c471b0926efe594a8'
  is: empty
  says: the second operator is an account without code
  for:
  - what
- id: req
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 578
  has: withdrawals.push(Withdrawal(msg.sender, address(token), amount, now, false));
  says: withdrawRequest records a withdrawal for the caller with no signature
  for:
  - action
  - evidence-2
  - what
- id: user-wd
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  lines:
  - 586
  - 593
  has: require(withdrawals[index].user == msg.sender);
  says: withdrawUser pays the caller its requested amount after the delay, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  fn: delay()(uint256)
  is: '86400'
  says: the direct withdrawal delay is one day
  for:
  - evidence-2
  - what
- id: delay-cap
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 519
  has: require(_delay < 2 weeks);
  says: a role holder can raise the delay to just under two weeks, no more
  for:
  - what
- id: eth-transfer
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 817
  has: user.transfer(amount);
  says: every withdrawal pays ETH with a 2,300-gas transfer
  for:
  - action
  - evidence-2
  - what
- id: deposit
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  lines:
  - 832
  - 833
  has: balanceOf[token][msg.sender] = balanceOf[token][msg.sender].add(amount);
  says: deposits are credited to the depositor
  for:
  - whose
- id: total-eth
  call: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  fn: tokensTotal(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '90721670431034286'
  says: the ETH credited to accounts equals the contract's ETH balance
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  is: '90721670431034286'
  says: the contract holds 0.0907 ETH
  for:
  - evidence-3
  - whose
- id: fee-bal
  call: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x31883116ff6f1739d240e840721709db83b680df'
  is: '18405492230759286'
  says: the fee account's share is 0.0184 ETH; depositors hold the rest
  for:
  - evidence-3
  - whose
- id: no-1271
  bytecode: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This exchange holds depositors' ETH and tokens. Operator-role accounts send withdrawals, transfers and trades, each needing the user's ECDSA signature. A depositor with real code loses them and cannot vouch. Its own exit is a request, then a withdrawal a day later; ETH comes by 2,300-gas transfer.

## Evidence

- [withdrawAdmin](https://etherscan.io/address/0x205b2af20a899ed61788300c5b268c512d6b1cce#code) is open only to the withdraw role and requires the recovered signer to be the user; two operator accounts hold the role.
- [withdrawRequest and withdrawUser](https://etherscan.io/address/0x205b2af20a899ed61788300c5b268c512d6b1cce#code) let a depositor leave after a one-day delay with no signature; ETH goes by a 2,300-gas transfer.
- [The contract](https://etherscan.io/address/0x205b2af20a899ed61788300c5b268c512d6b1cce) holds 0.0907 ETH, all credited to accounts; 0.0184 ETH of it is the fee account's.

## Reviewer notes

### Mechanism

withdrawAdmin (lines 554-561) is onlyRole(ROLE_WITHDRAW) and requires a personal-sign ECDSA signature that recovers to the user (line 557); transferTokens (line 606, ROLE_TRANSFER_TOKENS) and trade (lines 643-689, ROLE_TRADE) do the same for the sender and both makers. No ERC-1271 path exists. The user's own exit is withdrawRequest (line 578), then withdrawUser (lines 586-593) after `delay` (86,400 s at the block; a role holder may set it below two weeks, line 519). Every withdrawal pays ETH with transfer (line 817). Under the lead's interim rule (15:00 UTC on #209) the signer loses and an operator role sends the checking call, so `unfixed: no-vouch`. It runs the same code as the exchange at 0x01330204, whose card is in `fixed/` under the earlier reading.

### Checks

- Header facts: this address alone, at block 26,438,999 (scaffolded by tools/new_finding.py).
- Role holders read with hasRole at the block: 0x055b5d81 (deployer; nonce 56) and 0xe06a8ef9 (nonce 97) hold withdraw; neither has code. The fee account 0x31883116 holds no role.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called directly with all gas.
- Ruled out: funds that only an operator can release: withdrawRequest and withdrawUser need no signature or role.
- Activity: not established; the contract's logs end at block 11,309,278 (a lead from XATU, not a card fact).

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: found by #4279's scan (same code as a carded relayed-withdrawal exchange, no entry for this address).
