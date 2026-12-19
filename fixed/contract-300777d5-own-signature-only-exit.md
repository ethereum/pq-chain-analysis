---
id: contract-300777d5-own-signature-only-exit
format: 2
title: Users who move their account to real code can no longer stake or request rewards
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a user moves its account to real code; that user then loses these signed functions.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x300777d580e4c6823e533defdcada788413cfee3'
  code: bytecode
  code_url: https://etherscan.io/address/0x300777d580e4c6823e533defdcada788413cfee3#code
  proxy_of: '0x21610ea91dde50c090cb39340d00221eba80062f'
  copies: 4
  family: f123f01c12fb43d0f3b6a92f1b64cfd3
  upgradeable: 'yes'
  admin: '0x197fd292a37d3d6bf34d0a1e7bb0eb1675ceb998'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 79
impact: liveness
action: Finish stakes, MTT returns and reward requests before moving an account to real code; the proxy admin can
  drop the check by upgrade.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 33611d4d82876117dc565b6001600160a01b031614
  says: the signature check compares the address that recovery returns with CALLER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 6001868285856040516000815260200160405260405161181494939291906132fe565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sig-stak
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b611a49838584611d26565b611a65
  says: StakM87 runs the caller signature check and reverts when it fails
  for:
  - evidence-1
  - what
- id: sig-drop
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b6000610ae7838584611d26565b610b03
  says: function 0x1a349680 (return MTT) starts with the caller signature check
  for:
  - evidence-1
  - what
- id: sig-wr1
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b60006108d4838584611d26565b6108f0
  says: WithdrawReward1 starts with the caller signature check
  for:
  - what
- id: sig-wr-1
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b6000610f28838584611d26565b610f44
  says: WithdrawReward_1 starts with the caller signature check
  for:
  - evidence-1
  - what
- id: sig-wr-2
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b6000611382838584611d26565b61139e
  says: WithdrawReward_2 starts with the caller signature check
  for:
  - what
- id: sig-wr2
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b60006114e3838584611d26565b6114ff
  says: function 0x7d22a44f starts with the caller signature check
  for:
  - what
- id: stak-pay
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b60745460405163a9059cbb60e01b81526001600160a01b039091169063a9059cbb90611ab690339089906004016133bd56
  says: after the check, StakM87 transfers the token in slot 0x74 to CALLER
  for:
  - evidence-2
  - what
- id: slot-m87
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0x66'
  is: '0x80122c6a83c8202ea365233363d3f4837d13e888'
  says: the token StakM87 takes is M87
  for:
  - what
- id: slot-mtt
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0x74'
  is: '0xea3d4b135e7e925116555142a354584c656b6285'
  says: the token StakM87 pays out is MTT
  for:
  - what
- id: mtt-held
  call: '0xea3d4b135e7e925116555142a354584c656b6285'
  fn: balanceOf(address)(uint256)
  args:
  - '0x300777d580e4c6823e533defdcada788413cfee3'
  is: 200607508000000000000000000
  says: the proxy holds 200,607,508 MTT of the operator's stock to pay stakes
  for:
  - what
  - whose
- id: mott-held
  call: '0xe91263ac593dfd4f1701b83138cf4e2019783865'
  fn: balanceOf(address)(uint256)
  args:
  - '0x300777d580e4c6823e533defdcada788413cfee3'
  is: 300000000000000000000000000000
  says: the proxy holds 300,000,000,000 MOTT
  for:
  - notes
- id: hex-held
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x300777d580e4c6823e533defdcada788413cfee3'
  is: 100000000
  says: the proxy holds 1 HEX
  for:
  - notes
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x300777d580e4c6823e533defdcada788413cfee3'
  is: 1000000
  says: the proxy holds 1 USDT
  for:
  - notes
- id: m87-held
  call: '0x80122c6a83c8202ea365233363d3f4837d13e888'
  fn: balanceOf(address)(uint256)
  args:
  - '0x300777d580e4c6823e533defdcada788413cfee3'
  is: 0
  says: 'the proxy holds no M87: stakes send it to the oracle'
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x300777d580e4c6823e533defdcada788413cfee3'
  is: 0
  says: 'the proxy holds no ETH: fees go to the oracle'
  for:
  - notes
- id: no1271
  selector: '0x21610ea91dde50c090cb39340d00221eba80062f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - notes
- id: no1271legacy
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - notes
- id: fee
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0x6a'
  is: 2650000000000000
  says: the fee is 0.00265 ETH
  for:
  - what
- id: fee-check
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b606a54341015
  says: the MTT return and the reward requests require msg.value of at least the fee in slot 0x6a
  for:
  - what
- id: setfee
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b6069546001600160a01b03163314611340
  says: setFee requires the caller to be the oracle in slot 0x69, then writes slot 0x6a
  for:
  - what
- id: oracle
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0x69'
  is: '0xe32d3c8ad8e6bd15d966ecbf960038167037e16f'
  says: the oracle account at the block
  for:
  - what
- id: tx-stake
  tx: '0xafe3d94aeaf4fa3a0d9777723019a14a281cd11ccbb55ad798588bf63ef753e2'
  to: '0x300777d580e4c6823e533defdcada788413cfee3'
  ok: true
  says: a StakM87 call succeeded at block 26,433,221
  for:
  - evidence-2
  - what
- id: tx-wr
  tx: '0xc9b5f6e770a3c259901efaa9f9527cba84cf5bdc8873b1339ffa74f61aa577cf'
  to: '0x300777d580e4c6823e533defdcada788413cfee3'
  ok: true
  says: a WithdrawReward_1 call succeeded at block 26,026,011
  for:
  - what
- id: mtt-to-user
  logs: '0xea3d4b135e7e925116555142a354584c656b6285'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000300777d580e4c6823e533defdcada788413cfee3'
  - '0x000000000000000000000000cd8a1949b3d42e96283d57bc19631e395eb3b13a'
  from: 26433221
  to: 26433221
  count: 1
  says: in that block the proxy sent MTT to the staking caller
  for:
  - evidence-2
- id: deleg
  code: '0xb30bb95460f4b5788dfd4c1ebfd4e8ecd301e3ff'
  is: delegation
  says: this caller holds an EIP-7702 delegation
  for:
  - what
- id: tx-drop-deleg
  tx: '0x59852515de5c7d129fd5018e50b95d4f751e3d392f17553e3152ab98bcdc95dc'
  to: '0x300777d580e4c6823e533defdcada788413cfee3'
  ok: true
  says: that delegated caller's signed MTT return succeeded
  for:
  - what
- id: admin-slot
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x197fd292a37d3d6bf34d0a1e7bb0eb1675ceb998'
  says: the EIP-1967 admin of the proxy
  for:
  - action
  - evidence-3
- id: pa-upgrade
  selector: '0x197fd292a37d3d6bf34d0a1e7bb0eb1675ceb998'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin contract can upgrade the proxy
  for:
  - action
  - evidence-3
- id: pa-owner
  call: '0x197fd292a37d3d6bf34d0a1e7bb0eb1675ceb998'
  fn: owner()(address)
  is: '0xa2b7f2cc1718755c63931a4ec6fd41d39365b155'
  says: the admin contract's owner
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0xa2b7f2cc1718755c63931a4ec6fd41d39365b155'
  min: 84
  says: that owner has sent 84 transactions
  for:
  - action
  - evidence-3
- id: logic-owner
  call: '0x300777d580e4c6823e533defdcada788413cfee3'
  fn: owner()(address)
  is: '0xa2b7f2cc1718755c63931a4ec6fd41d39365b155'
  says: the same account owns the logic and can replace the oracle
  for:
  - notes
- id: m87-from-user
  logs: '0x80122c6a83c8202ea365233363d3f4837d13e888'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000cd8a1949b3d42e96283d57bc19631e395eb3b13a'
  - '0x000000000000000000000000e32d3c8ad8e6bd15d966ecbf960038167037e16f'
  from: 26433221
  to: 26433221
  count: 1
  says: in that block the staking caller's M87 went to the oracle account
  for:
  - evidence-2
- id: stake-nonpayable
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b3480156106d457600080fd5b506102d06106e3366004612561565b6119aa56
  says: the StakM87 entry reverts on any ETH value, then jumps to its body
  for:
  - what
- id: stake-body
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b606954606654611a84916001600160a01b039182169133911688611eb756
  says: after the signature check StakM87 calls transferFrom(M87 in slot 0x66, CALLER, oracle in slot 0x69, amount),
    with no fee read
  for:
  - what
  - whose
- id: return-body
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b606554610bcc906001600160a01b0316333088611eb7565b606554610be3906001600160a01b03168087611f1556
  says: the MTT return takes MTT from CALLER into the proxy and transfers it to the MTT token contract's own address
  for:
  - whose
- id: slot-mtt-65
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0x65'
  is: '0xea3d4b135e7e925116555142a354584c656b6285'
  says: the token in slot 0x65, which the return takes and forwards, is MTT
  for:
  - whose
- id: wr1-cap
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b606c54861115
  says: WithdrawReward1 requires the amount to be at most slot 0x6c
  for:
  - what
- id: wr2-cap
  bytecode: '0x21610ea91dde50c090cb39340d00221eba80062f'
  has: 5b606d54861115
  says: function 0x7d22a44f requires the amount to be at most slot 0x6d
  for:
  - what
- id: cap-6c
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0x6c'
  is: 163557489061785306451
  says: about 163.56 tokens are left under the first reward cap
  for:
  - what
- id: cap-6d
  storage: '0x300777d580e4c6823e533defdcada788413cfee3'
  slot: '0x6d'
  is: 18455087894081257157632
  says: about 18,455.09 tokens are left under the second reward cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-300777d5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: staking takes no fee (StakM87 is non-payable and reads no fee); only the MTT return and
    reward requests charge 0.00265 ETH, and the reward requests are capped by slots 0x6c/0x6d; whose: the proxy
    holds no user deposit (M87 goes to the oracle, returned MTT to the token contract); its MTT is the operator''s
    stock, so whose is operator (the card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified M87 staking proxy: six signed functions (stake M87 for MTT, return MTT, four reward-withdrawal
    requests) need an ECDSA signature that recovers to the caller, with no ERC-1271 path; no stored signer key,
    so PQ-16 under own-signature-only-exit, not PQ-17. Candidate INFORMATIONAL, live. Refuter objections resolved:
    staking takes no fee (only the return and reward requests charge 0.00265 ETH), the reward caps have room left,
    and whose is operator (no user deposits; the MTT held is the operator''s stock), each backed by checks.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show six functions revert unless ecrecover returns CALLER, no ERC-1271; fee, caps and a recent stake show them live; token CALLs sit only in those six"
  claims: "34d9f5a218dd11d2bcf88652e066eed163e4e195b6e1dd9036f862d8dd97ab06"
related: []
---

## What happens

Staking M87 for MTT, returning MTT and requesting rewards each need a signature recovering to the caller. All are live; the return and reward requests cost a 0.00265 ETH fee, staking none, and two reward caps have room left. A caller whose account takes real code is refused; a 7702 delegation works.

## Evidence

- The [implementation](https://etherscan.io/address/0x21610ea91dde50c090cb39340d00221eba80062f#code) compares the address ecrecover returns with the caller; each signed function reverts if they differ.
- [A recent stake](https://etherscan.io/tx/0xafe3d94aeaf4fa3a0d9777723019a14a281cd11ccbb55ad798588bf63ef753e2) took M87 from the caller and sent it MTT from this proxy, on the caller's own signature.
- The [proxy admin](https://etherscan.io/address/0x197fd292a37d3d6bf34d0a1e7bb0eb1675ceb998) can upgrade the code; its owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

Unverified implementation, read from its disassembly. An internal check at 0x1d26 hashes the packed salt in slot 0x71 with the signed address and nonce, adds the eth_sign prefix, recovers with ecrecover (all gas forwarded, no zero check) and returns recovered == CALLER. Six functions call it first and revert on false: StakM87 (0xa06d30a3: needs the caller's M87 balance, takes M87 to the oracle, sends MTT from this proxy to the caller), 0x1a349680 (takes the caller's MTT into the proxy and sends it on to the MTT token contract, fee to the oracle), WithdrawReward1 (0x0a60a299) and 0x7d22a44f (fee to the oracle, require the amount to be at most what is left in slot 0x6c or 0x6d, lower it, which only these calls write, emit an event), WithdrawReward_1 and WithdrawReward_2 (fee to the oracle, emit an event). StakM87 rejects any ETH and reads no fee; the other five need msg.value >= slot 0x6a (0.00265 ETH); setFee writes it and requires the caller to be the oracle in slot 0x69, which the owner replaces with changeOracle. No ERC-1271 path. The proxy is EIP-1967; its admin is a ProxyAdmin whose owner is the same EOA as the logic's owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a stored signer key (the old root issue): the recovered address is compared with CALLER, not with slot 0x69 or any stored key (bytes at 0x1d43).
- Ruled out: an ERC-1271 path for callers with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation.
- Ruled out: a direct path for the same acts: the only CALL opcodes in the implementation sit in the six signed functions; the owner and oracle functions (setFee, changeOracle, InjectHalo, PutDarkList and others) move no tokens or ETH.
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas (GAS before STATICCALL).
- Ruled out: users' deposits held by this proxy: a stake sends the caller's M87 to the oracle account and a return forwards the caller's MTT to the MTT token contract; the 200,607,508 MTT, 300,000,000,000 MOTT, 1 HEX and 1 USDT it holds are the operator's, and only StakM87 pays MTT out of that stock.
- Ruled out: the oracle-signed rewards of the old note: no function compares a recovered address with the oracle.
- Ruled out: a dormant reward path: the caps on WithdrawReward1 and 0x7d22a44f have about 163.56 and 18,455.09 tokens left (slots 0x6c, 0x6d).

### Questions

- Does the oracle pay rewards only after a withdrawal request recorded here, so that a user who moves to real code first loses those rewards? The payout happens outside this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
