---
id: contract-cd4cde3e-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its ETH if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the ETH to a
  new wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 904815
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000019632821f7dc6000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000346c2e88d4fd709d0a460f331682602c464796dffbc8bf9601c37555e0637cca3a6077d1e7061fb84ef8ca966c6d76bac33f58845d04493cd45d12f9312bc887ca2945ca1440d2e8a3de4cf180425ed3df88444752f863353f5f9d38be7c30fe700000000000000000000000000000000000000000000000000000000000000034229f7b52f1caabdbc1c5b56d962872f277d691e865b42b0539f34b802e6a12f784ee13b289fa2dfacced4087c6a8f46a460196a0149e120e9262eb3f34675c97633dfd19348aa7600748229f21a2c883dfc56a3c7b7eca8e8e09fb6536f83570000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 26636411
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b962000000000000000000000000000000000000000000000019632821f7dc6000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000346c2e88d4fd709d0a460f331682602c464796dffbc8bf9601c37555e0637cca3a6077d1e7061fb84ef8ca966c6d76bac33f58845d04493cd45d12f9312bc887ca2945ca1440d2e8a3de4cf180425ed3df88444752f863353f5f9d38be7c30fe700000000000000000000000000000000000000000000000000000000000000034229f7b52f1caabdbc1c5b56d962872f277d691e865b42b0539f34b802e6a12f784ee13b289fa2dfacced4087c6a8f46a460196a0149e120e9262eb3f34675c97633dfd19348aa7600748229f21a2c883dfc56a3c7b7eca8e8e09fb6536f83570000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 26636411
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors; none sets or changes an owner
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA and must be a listed owner, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures, execute writes only the nonce
  for:
  - action
  - what
- id: threshold
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: getOwners()(address[])
  is:
  - '0x6d167b0e1e12c808a45526075994eef78ce051a1'
  - '0x6d87340dce09a76ae09b692e476b9754a5fb5232'
  - '0x982c0f7696a409f424a4a6f38d675ce5a9adb835'
  - '0xad980991f5e7f1442a085e5e34bae3748fc732c6'
  - '0xbcabc8cd4add079e3dc77e290e543ac5a5518450'
  - '0xbfe96274442088be9dafa5807ce29210e24d6dfa'
  - '0xf414d733ca6e643592e1c0acf2d81a4851c02b8d'
  says: the wallet lists seven owners
  for:
  - evidence-1
  - what
- id: nonce
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: nonce()(uint256)
  is: 13
  says: the wallet's nonce is 13 at the block
  for:
  - what
- id: nonce-before
  call: '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  fn: nonce()(uint256)
  at: 26000000
  is: 10
  says: the nonce was 10 at block 26,000,000, so the wallet executed signed calls since
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd4cde3e4032230dc659a082724b0a88f4151fa0'
  is: '501405000000000016384'
  says: the wallet holds about 501 ETH
  for:
  - what
- id: o1
  code: '0x6d167b0e1e12c808a45526075994eef78ce051a1'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - what
- id: o2
  code: '0x6d87340dce09a76ae09b692e476b9754a5fb5232'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - what
- id: o3
  code: '0x982c0f7696a409f424a4a6f38d675ce5a9adb835'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - what
- id: o4
  code: '0xad980991f5e7f1442a085e5e34bae3748fc732c6'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - what
- id: o5
  code: '0xbcabc8cd4add079e3dc77e290e543ac5a5518450'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
  - what
- id: o6
  code: '0xbfe96274442088be9dafa5807ce29210e24d6dfa'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
  - what
- id: o7
  code: '0xf414d733ca6e643592e1c0acf2d81a4851c02b8d'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show 3-of-7 fixed ECDSA owners, no owner-changing selector, nonce 10 to 13, 501 ETH; PQ-17 covers a wallet signer set fixed in code (rules.md step 3)."
  claims: "5077436cc8d21ee21e441fe94c34fe6a92ce226abcc84fe683bba30b706601bb"
related: [contract-cd4cde3e-wallet-owner-keys]
---

## What happens

Three of its seven owners must sign with ECDSA to move its ETH. Its owners are fixed: no function adds, removes or replaces one. If five owners move to real code, its ETH locks; an EIP-7702 delegation keeps working. It holds about 501 ETH and is in use: its nonce rose from 10 to 13.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#code) recovers each signature with ECDSA, accepts only listed owners and needs three.
- None of the seven [owner accounts](https://etherscan.io/address/0xcd4cde3e4032230dc659a082724b0a88f4151fa0#readContract) has code at the block.

## Reviewer notes

### Mechanism

execute requires threshold signatures (slot 1, 3), recovers each with the ecrecover precompile and requires the recovered address to be above the previous one and marked in the owner mapping (slot 2), else reverts. It then writes nonce+1 and calls the signed destination. The dispatcher has eleven selectors, ten of them getters; none changes owners or threshold, and the code has no delegatecall. Same code as the card for 0x40f9f920 (same recovery and owner-check bytes); owners, threshold, nonce and balance here are this address's own.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. Every one of the 16 payments this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: the code's only static call is the recovery.
- Ruled out: a way to replace owners or upgrade: only the nonce is written after the signatures; no delegatecall.
- Ruled out: unused address: nonce 10 to 13 since block 26,000,000 and about 501 ETH held.
- Ruled out: owners already with code: all seven accounts are empty at the block.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
