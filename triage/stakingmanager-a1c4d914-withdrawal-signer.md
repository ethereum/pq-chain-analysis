---
id: stakingmanager-a1c4d914-withdrawal-signer
format: 2
title: "One forged key takes the USDT this staking contract holds"
status: candidate
severity: CRITICAL
justification: "One forged key takes everything; the signer is set for good and nothing else pays the money out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b"
  name: "StakingManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 20078
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pay the USDT out to its owners while the key still holds; the contract itself can't be changed."
evidence_level: executed
checks:
- id: ctor
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  lines:
  - 102
  - 105
  has: signOwner_ = _signOwner;
  says: the signer is set in the constructor
  for:
  - evidence-3
  - justification
  - what
- id: wd
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 129
  has: _verify(message, _signature);
  says: withdraw checks the signature before paying
  for:
  - evidence-1
- id: pay
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 133
  has: _asset.safeTransfer(msg.sender, _amount);
  says: withdraw pays the caller from this contract's tokens
  for:
  - evidence-1
  - what
- id: rec
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 178
  has: return ecrecover(_hash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
- id: match
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 156
  has: require(messageSigner == signOwner_, "ERR_VERIFICATION_FAILED");
  says: the recovered address must be signOwner_
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  fn: signOwner_()(address)
  is: '0xb76ccb35c7bf6526966c65ec248930d8efed0db2'
  says: the signer at the block
  for:
  - what
- id: scode
  code: '0xb76ccb35c7bf6526966c65ec248930d8efed0db2'
  is: empty
  says: the signer holds no code
  for:
  - notes
- id: open-wd
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 118
  has: bytes calldata _signature) external {
  says: withdraw is external with no sender check
  for:
  - evidence-1
- id: to-custodian
  source: "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b"
  file: StakingManager.sol
  line: 108
  has: "_asset.safeTransferFrom(msg.sender, custodian_, _amount);"
  says: "deposits go to the custodian, not to this contract"
  for: [notes]
- id: no-owner
  selector: "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b"
  fn: owner()
  absent: true
  says: "the code has no owner()"
  for: [evidence-3, justification, action]
- id: no-upgrade
  selector: "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b"
  fn: upgradeTo(address)
  absent: true
  says: "the code has no upgradeTo(address)"
  for: [evidence-3, justification, action]
- id: no-transfer-owner
  selector: "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b"
  fn: transferOwnership(address)
  absent: true
  says: "the code has no transferOwnership(address)"
  for: [evidence-3, justification, action]
- id: held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b"]
  is: 20100000000
  says: "the contract's USDT, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000124620000775f395f5f620001245f5f73a1c4d914ce176df69fa94bb6be8422e2582cfd0b5af16200003b573d5f5f3e3d5ffd5b620000246200019b5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff393f051f100000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000004ae0da90000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000415cbcf84eafb54f95c7dda7078feffd0766631f1b0307fd1f842fd5492f08b1786487f2a9a36b49dd01989fcc8c3d6b5f922418207c334d3852027bc8c07c55c11b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  is: "0x00000000000000000000000000000000000000000000000000000004ae0da900"
  says: "with a test key as signOwner_, its signature withdraws the contract's whole USDT"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000124620000775f395f5f620001245f5f73a1c4d914ce176df69fa94bb6be8422e2582cfd0b5af16200003b573d5f5f3e3d5ffd5b620000246200019b5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff393f051f100000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000004ae0da90000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000412cd56e21ffb24d3a0f6112b9e2897a342f125d6a916d518d8f58aada91206b784479a5669e342204c19d3619a4518a4bea17e2cf0e71e026d2d81856af7428181c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000124620000775f395f5f620001245f5f73a1c4d914ce176df69fa94bb6be8422e2582cfd0b5af16200003b573d5f5f3e3d5ffd5b620000246200019b5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff393f051f100000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000004ae0da90000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000415cbcf84eafb54f95c7dda7078feffd0766631f1b0307fd1f842fd5492f08b1786487f2a9a36b49dd01989fcc8c3d6b5f922418207c334d3852027bc8c07c55c11b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [stakingmanager-a1c4d914-fixed-signer]
---

## What happens

This staking contract pays the caller whatever one key signed with ECDSA. The key was set at deployment and nothing can change it. A quantum attacker who recovers it withdraws all 20,100 USDT.

## Evidence

- [withdraw](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code) pays any caller whose signed message recovers to signOwner_.
- In a simulation, one test key as signOwner_ withdraws all 20,100 USDT of [the contract](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b); another key is refused.
- [The verified source](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code) writes the signer only in the constructor and has no owner, no upgrade and no other way out.

## Reviewer notes

### Mechanism

withdraw (StakingManager.sol 113) builds a text of the caller, the token, two numbers and the amount, recovers the signer (178) and compares it with signOwner_ (156), then pays the caller (133). Each pair of numbers works once, so a forger picks a fresh one.

Deposits go to a custodian (108), so this balance was sent here directly. Nobody can change the signer or stop withdrawals, and the only way out is an ordinary payout the same key signs: CRITICAL while the owner of the money isn't established (the census on #6482, 2026-12-29).

### Checks

- eth_getCode at block 26,732,540: 4,034 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b: verified, name StakingManager
- value at block 26,732,540: 0.00 ETH + 2 priced tokens = $20,078

### Questions

Whose USDT is this? Two accounts paid it in, 20,000 and 100; neither is the signer or the custodian. If it counts as the signer's own, the proposed rating is MEDIUM.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
