---
id: exchange-205b2af2-signed-shortcut-lost
format: 2
title: Exchange depositors with real code lose operator-relayed withdrawals and trades
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the operator's side earns the fee, so it calls the wallet first."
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
  copies: 4
  family: 4379653ad3f912cf53d8c0dfc9499bed
  upgradeable:
  admin:
value:
  usd: 164
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell depositors that after moving to real code they must leave with withdrawRequest and withdrawUser, sent from their own accounts.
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
  - justification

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
  - justification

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
- id: gate-transfer
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 606
  has: external onlyRole(ROLE_TRANSFER_TOKENS) {
  says: only a holder of the transfer role may send transferTokens
  for:
  - what
  - justification

- id: user-pays-self
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 592
  has: withdrawInternal(withdrawals[index].token, withdrawals[index].user, withdrawals[index].amount, 0);
  says: withdrawUser pays the requesting depositor, who must be the caller, so the depositor sends its own ETH push
  for:
  - action
  - notes
- id: forced
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 567
  has: function withdrawForced(ERC20 token, address user, uint256 amount) external onlyRole(ROLE_FORCED) {
  says: a holder of the forced role can also push a depositor's balance back to it without a signature
  for:
  - notes
- id: forced-role
  call: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  fn: hasRole(address,string)(bool)
  args:
  - '0x055b5d812daa02b54779f546298327c94fa79a4b'
  - forced
  is: true
  says: the deployer holds the forced role
  for:
  - notes
- id: fee-account
  call: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  fn: feeAccount()(address)
  is: '0x31883116ff6f1739d240e840721709db83b680df'
  says: feeAccount is 0x3188..., the account that receives fees
  for:
  - what
  - justification

- id: fee-credit
  source: '0x205b2af20a899ed61788300c5b268c512d6b1cce'
  file: Exchange.sol
  line: 813
  has: balanceOf[token][feeAccount] = balanceOf[token][feeAccount].add(fee);
  says: withdrawals and transfers credit the fee to feeAccount
  for:
  - what
  - justification
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawAdmin (554), transferTokens (606) and trade (644) are role-only and recover the user; withdrawUser pays its caller (586-592), so the depositor sends its own push: liveness, no-vouch"
  claims: "d84944a8bc8b87b84bdef390c191a6d093a72f30b47a7df2e5b9168133388ae4"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator role holder sends the call and its side earns the fee credited to feeAccount 0x3188, so it can call the signer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the operator's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "db11a588d5e0d6eb6f17ef5b5bc1dbd07d2908090c424372c98a4990364c9fd0"

related: []
---

## What happens

This exchange holds depositors' ETH and tokens. Operator accounts send withdrawals, transfers and trades, each needing the user's ECDSA signature; the operator's side earns the fee to feeAccount, so it can call the wallet first. A depositor's own request and withdrawal need no signature.

## Evidence

- [withdrawAdmin](https://etherscan.io/address/0x205b2af20a899ed61788300c5b268c512d6b1cce#code) is open only to the withdraw role and requires the recovered signer to be the user; two operator accounts hold the role.
- [withdrawRequest and withdrawUser](https://etherscan.io/address/0x205b2af20a899ed61788300c5b268c512d6b1cce#code) let a depositor leave after a one-day delay with no signature; ETH goes by a 2,300-gas transfer.
- [The contract](https://etherscan.io/address/0x205b2af20a899ed61788300c5b268c512d6b1cce) holds 0.0907 ETH, all credited to accounts; 0.0184 ETH of it is the fee account's.

## Reviewer notes

### Mechanism

withdrawAdmin (lines 554-561) is onlyRole(ROLE_WITHDRAW) and requires a personal-sign ECDSA signature that recovers to the user (line 557); transferTokens (line 606, ROLE_TRANSFER_TOKENS) and trade (lines 643-689, ROLE_TRADE) do the same for the sender and both makers. No ERC-1271 path exists. The user's own exit is withdrawRequest (line 578), then withdrawUser (lines 586-593) after `delay` (86,400 s at the block; a role holder may set it below two weeks, line 519). Every withdrawal pays ETH with transfer (line 817). An operator role holder sends the call and its side earns the fee credited to feeAccount (each transfer and withdrawal credits the fee to feeAccount 0x3188 (checks fee-account, fee-credit)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Nothing is locked: withdrawUser pays the depositor who calls it (line 592), so the depositor sends its own 2,300-gas push, and its code runs first or an access list warms it (AGENTS.md, Severity; #3455). A forced-role holder can also push balances back with withdrawForced (line 567). So impact is liveness: relayed withdrawals, internal transfers and trades stop for that depositor. It runs the same code as the exchange at 0x01330204, whose card is in `fixed/` under the earlier reading.

### Checks

- Header facts: this address alone, at block 26,438,999 (scaffolded by tools/new_finding.py).
- Role holders read with hasRole at the block: 0x055b5d81 (deployer; nonce 56) and 0xe06a8ef9 (nonce 97) hold withdraw; neither has code. The fee account 0x31883116 holds no role.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called directly with all gas.
- Ruled out: funds that only an operator can release: withdrawRequest and withdrawUser need no signature or role.
- Activity: not established; the contract's logs end at block 11,309,278 (a lead from XATU, not a card fact).


### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: found by #4279's scan (same code as a carded relayed-withdrawal exchange, no entry for this address).
- 2026-12-21: #4313 (second reader): confirmed; impact funds-locked -> liveness, since the depositor sends its own withdrawUser and its 2,300-gas push (#3455); `no-vouch` kept under the 15:00 interim.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
