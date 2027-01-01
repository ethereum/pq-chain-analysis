---
id: contract-ee9bca9b-custody-wallets-fixed-signers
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
  address: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  code: bytecode
  code_url: https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 866202
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: gate-operator
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b9620000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003ffa27197da4e2ab9ac1a1ae0b539e21a1650312474c350fdaeeb69281d16a07e29100e3fbf30fbf5f22234a8c679ee4ea824d21f2040f9543235a936749a7e7358985ccf6b8658e1ded59bc94133b8603c1a1edef175aebfad14993f968ec57e00000000000000000000000000000000000000000000000000000000000000031228c90f5f764d54d1423afb9987b4568e457d54b63a23f925075bbb4cb38a246fe53527e57f0d30374a607d5b5562111f9ac39634ec0e687944ade9d206a60b1432af467d8138f2247ed0464770f67428e2280871e12fac30b86d4cff2074de0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb51778381869b007b5f15eaa9fc55c1a96fbbe85'
  at: 25846858
  is: '0x'
  says: "the wallet's latest payment passes one block before it was made, sent by the account its signers named"
  for: [notes]
- id: gate-stranger
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  data: '0xa0ab965300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000018e24850fdeceee577da1e08c63b260cff69b9620000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b51778381869b007b5f15eaa9fc55c1a96fbbe850000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003ffa27197da4e2ab9ac1a1ae0b539e21a1650312474c350fdaeeb69281d16a07e29100e3fbf30fbf5f22234a8c679ee4ea824d21f2040f9543235a936749a7e7358985ccf6b8658e1ded59bc94133b8603c1a1edef175aebfad14993f968ec57e00000000000000000000000000000000000000000000000000000000000000031228c90f5f764d54d1423afb9987b4568e457d54b63a23f925075bbb4cb38a246fe53527e57f0d30374a607d5b5562111f9ac39634ec0e687944ade9d206a60b1432af467d8138f2247ed0464770f67428e2280871e12fac30b86d4cff2074de0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  at: 25846858
  reverts_with: '0x3221267a'
  says: "the same payment sent by another account is refused"
  for: [notes]
- id: dispatch
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 60806040526004361061009f575f3560e01c80639e4e7318116100635780639e4e731814610227578063a0ab965314610251578063a0e67e2b14610279578063affed0e0146102a3578063ba9a91a5146102cd578063f698da25146102f7576100df565b806304622c2e146101435780631279991b1461016d5780632f54bf6e1461019757806333330fe0146101d357806342cde4e8146101fd576100df56
  says: the dispatcher routes eleven selectors, none of which adds, removes or replaces an owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: ecrecover gets all gas; the recovered address must exceed the previous one and be marked in the owner mapping,
    else revert
  for:
  - evidence-1
  - justification
  - what
- id: loop
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: execute writes only nonce + 1 to slot 0
  for:
  - what
- id: selgetowners
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: getOwners()
  says: the owner list getter exists
  for:
  - notes
- id: selisowner
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isOwner(address)
  says: the owner lookup exists
  for:
  - notes
- id: no1271a
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: getOwners()(address[])
  is:
  - '0x3881874c42e2b2ea2928b281a6474d279e107167'
  - '0x50f0832c4c3286057863432307f04605b33d45ce'
  - '0x52d97af11d5ea14907ebf6742df02f7e3a2d09b5'
  - '0x87f4144b6986fd5869fc6619ff6c575b1d4d5329'
  - '0x93bc4829c568e018b887f3fcc8240cedf1b78205'
  - '0xe7ef17b4fb8166bc71779658821e8d7c09a35bdc'
  - '0xf2ba24ff46a9fe7c48428fc29f2d4d20352abe9c'
  says: the wallet has seven owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  is: '480007420000000016384'
  says: the wallet holds about 480 ETH
  for:
  - what
- id: nonce-a
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  at: 25800000
  is: 2
  says: two signed calls had run by block 25,800,000
  for:
  - evidence-2
- id: nonce-b
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  at: 25900000
  is: 3
  says: a third ran before block 25,900,000
  for:
  - evidence-2
- id: nonce-c
  call: '0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f'
  fn: nonce()(uint256)
  is: 3
  says: no further call ran up to the block
  for:
  - evidence-2
- id: o1
  code: '0x3881874c42e2b2ea2928b281a6474d279e107167'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: o2
  code: '0x50f0832c4c3286057863432307f04605b33d45ce'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: o3
  code: '0x52d97af11d5ea14907ebf6742df02f7e3a2d09b5'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: o4
  code: '0x87f4144b6986fd5869fc6619ff6c575b1d4d5329'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: o5
  code: '0x93bc4829c568e018b887f3fcc8240cedf1b78205'
  is: empty
  says: owner 5 has no code
  for:
  - what
- id: o6
  code: '0xe7ef17b4fb8166bc71779658821e8d7c09a35bdc'
  is: empty
  says: owner 6 has no code
  for:
  - what
- id: o7
  code: '0xf2ba24ff46a9fe7c48428fc29f2d4d20352abe9c'
  is: empty
  says: owner 7 has no code
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Dispatch, threshold 3, seven code-less owners, no owner-changing selector, no ERC-1271 and nonce 2 to 3 settle every claim; PQ-17 fits a fixed signer set."
  claims: "68f8e7a97eb5ea43c0017c405ae0b0357a86ba798e97d784d5bbde06a880a299"
related: [contract-ee9bca9b-wallet-owner-keys]
---

## What happens

This wallet moves its ETH only when three of its seven owners sign with ECDSA. The owners are fixed: no function replaces one. If five owners move to real code, the ETH is locked; an EIP-7702 delegation keeps working. It holds 480 ETH; all seven owners are plain accounts today.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f#code) recovers each signature with ECDSA, accepts only listed owners, needs three of seven and has no way to change them.
- [The wallet](https://etherscan.io/address/0xee9bca9bbd54b1b8446ab10ca2007a47f4466b3f) is in use: its signed-call counter went from 2 to 3 between blocks 25,800,000 and 25,900,000 and has not moved since.

## Reviewer notes

### Mechanism

execute needs exactly threshold (slot 1) signatures. For each it calls ecrecover with all remaining gas, requires the recovered address to be above the previous one and marked in the owner mapping (slot 2), else reverts. The only storage write in the code is nonce + 1. The dispatcher has eleven selectors, none of which writes owners or threshold; no delegatecall. Same code hash as the parent card's wallet (0xde6740cf...), but its own state: 3-of-7 owners, 480 ETH.

Who can send: the signers name an executor in what they sign, and execute refuses any other caller. They may also leave it empty, and then anyone can send. So the code does not limit a payment to the signers or the custodian. Every one of the 3 payments this wallet had made by 2026-12-28 named 0xb5177838, which sends every call to this wallet and its sisters, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners or upgrade: only a nonce write exists; not a proxy.
- Ruled out: unused address: its nonce rose after block 25,800,000 and it holds 480 ETH.
- Ruled out: owners already with code: all seven are empty at the block.
- Ruled out: forging three owner keys with a quantum computer is the PQ-12 wallet-owner-keys card of this address, not repeated here.
- Ruled out: the parent card's wallet is a different deployment (other owners, balance).

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? It exchanges real sums with 0x18e24850, which has paid 220 accounts back that had paid ETH in (#6123). Is that enough to show customers' money?
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts the named executor or, when none is named, anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: a run shows its latest payment refused when another account sends it (#6123).
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
