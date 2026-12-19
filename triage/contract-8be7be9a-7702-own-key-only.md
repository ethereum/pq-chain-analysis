---
id: contract-8be7be9a-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its wallet logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  move the ETH first.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x8be7be9a229693abd9697c4f09c39d1e9426f83a'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x8be7be9a229693abd9697c4f09c39d1e9426f83a#code
  proxy_of: null
  copies: 27
  family: '0x278e6c2ecc62d7472656cac91853fb77ca01d22e189415f3f9b10dab780af99a'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its ETH out, before it takes this logic as real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-070bbd59-7702-own-key-only
checks:
- id: vuo
  selector: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the logic has the ERC-4337 v0.7 validateUserOp entry
  for:
  - evidence-1
  - what
- id: epgate
  bytecode: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  has: 5f336f71727de22e5e9d8baf0edac6f37da0321461016c57
  says: validateUserOp continues only when the caller is the EntryPoint v0.7
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered with the ecrecover precompile (address 1), forwarding all gas
  for:
  - evidence-1
  - what
- id: selfcmp
  bytecode: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  has: 6001600160a01b03811630146101df57600191505061024356
  says: validateUserOp compares the recovered address with the account itself (ADDRESS) and returns 1, a failed
    signature, otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  has: 336f71727de22e5e9d8baf0edac6f37da0321480159061026b575033301415
  says: execute-type functions run only when the caller is the EntryPoint or the account itself
  for:
  - action
  - evidence-2
  - what
- id: exec
  selector: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  fn: execute(address,uint256,bytes)
  says: the logic has execute
  for:
  - evidence-2
  - what
- id: batch
  selector: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  fn: executeBatch((address,uint256,bytes)[])
  says: the logic has executeBatch
  for:
  - evidence-2
- id: no1271
  selector: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
- id: deleg
  code: '0x8be7be9a229693abd9697c4f09c39d1e9426f83a'
  is: delegation
  target: '0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a'
  says: the account's code is an EIP-7702 delegation to 0x43cb…b50a
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0x8be7be9a229693abd9697c4f09c39d1e9426f83a'
  is: 3
  says: the account's transaction nonce is 3
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8be7be9a229693abd9697c4f09c39d1e9426f83a'
  is: 488373597024788
  says: the account holds 0.000488 ETH
  for:
  - evidence-3
---

## What happens

This account runs ERC-4337 wallet logic through an EIP-7702 delegation, which keeps working. User operations count only if the signature recovers to the account; other calls come from the EntryPoint or the account. As real code its key stops recovering and EIP-3607 stops it sending: its ETH locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a#code) accepts a user operation only when the recovered signer is the account itself.
- Its [execute and batch calls](https://etherscan.io/address/0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a#code) run only for the EntryPoint or the account; it has no ERC-1271 reply.
- The [account](https://etherscan.io/address/0x8be7be9a229693abd9697c4f09c39d1e9426f83a) delegates to this logic, has nonce 3 and holds 0.000488 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified ERC-4337 wallet logic. validateUserOp runs only from EntryPoint v0.7, recovers the signer through the 0x01 precompile, compares it with ADDRESS, and returns a failed signature otherwise. execute and executeBatch run only for the EntryPoint or the account itself, and there is no ERC-1271 isValidSignature. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot act.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x43cbfe695d0e5731180d95197a7ec90e4c9cb50a; the delegate's runtime code is 3,459 bytes and its hash equals the carded twin delegate 0x90eb758023ae47a5dd73b78307d515aebde14228's code. The account holds 0.000488 ETH and has nonce 3.
- Accounts on this delegate: 27. This account holds the most on the delegate (by USD value, then ETH); the other 26 accounts are its copies.
- The code reading is the carded twin's (contract-070bbd59-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-070bbd59-7702-own-key-only).
