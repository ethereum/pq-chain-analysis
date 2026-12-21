---
id: contract-27f97020-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its AAVE if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if five of seven owners move their accounts to real code; three owners can first move
  the AAVE out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  code: bytecode
  code_url: https://etherscan.io/address/0x27f97020500124548aa8504e5dc776a19b3ce6a7#code
  copies: 622
  family: 41d5f6fd5664c2004bb441bf88ab4aa7
  upgradeable: 'no'
value:
  usd: 58663
  basis: held
activity: {}
impact: funds-locked
action: Before owners move their accounts to real code, have three owners sign a transfer of the AAVE to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: loop
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5b60015481101561073c575f6001
  says: the loop runs threshold times and calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5afa15801561063a573d5f5f3e3d5ffd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16116106ab576040517f39d43e8800000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b60025f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661072b57
  says: each signature is recovered with ECDSA; the address must exceed the previous one and be marked in the owner
    mapping at slot 2, else revert
  for:
  - evidence-1
  - justification
  - what
- id: lencheck
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5b600154875114
  says: execute compares the number of signatures with the threshold in slot 1
  for:
  - notes
- id: sstore
  bytecode: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  has: 5b5060015f5461074b9190611293565b5f81905550
  says: after the signatures execute writes nonce + 1 to slot 0, the only storage write in the code
  for:
  - what
- id: no1271a
  selector: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: threshold
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: getOwners()(address[])
  is:
  - '0x202a220534aab0c290efde01db47325656413352'
  - '0x2e1e80d6ddf778b44cd0023ff398542f2e74610a'
  - '0x3d11d29e635e81b84474a835967223794b269fc5'
  - '0x7267855067006a24b9626802b3ce043c0a6024eb'
  - '0x7ec465f1405bee9b8d183faaf3f05efc66edd4c4'
  - '0x9486a1bdffc9623eda761a1e151fc7777052dffc'
  - '0xa14b8c241a72912ee4c76ca51512f5e8719b501b'
  says: the wallet stores seven owners
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: nonce()(uint256)
  is: 1
  says: one signed execute has run
  for:
  - what
- id: nonce-old
  call: '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  fn: nonce()(uint256)
  is: 0
  at: 25000000
  says: none had run at block 25,000,000
  for:
  - what
- id: aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  is: '528000000000000000000'
  says: the wallet holds 528 AAVE
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27f97020500124548aa8504e5dc776a19b3ce6a7'
  is: '0'
  says: it holds no ETH
  for:
  - what
- id: o1
  code: '0x202a220534aab0c290efde01db47325656413352'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o2
  code: '0x2e1e80d6ddf778b44cd0023ff398542f2e74610a'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o3
  code: '0x3d11d29e635e81b84474a835967223794b269fc5'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o4
  code: '0x7267855067006a24b9626802b3ce043c0a6024eb'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o5
  code: '0x7ec465f1405bee9b8d183faaf3f05efc66edd4c4'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o6
  code: '0x9486a1bdffc9623eda761a1e151fc7777052dffc'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
  - justification
  - what
- id: o7
  code: '0xa14b8c241a72912ee4c76ca51512f5e8719b501b'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ECDSA recovery against a fixed owner mapping, threshold 3 of 7, no ERC-1271, only nonce written, 528 AAVE held; fits PQ-17 (a wallet's owners) as a notice."
  claims: "e7f3387805cc424d7303b593d7a548edff2a2326ed75f0a4a1a31b24253c7628"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: [contract-27f97020-wallet-owner-keys]
---

## What happens

This wallet runs a call when three of its seven fixed owners sign with ECDSA. No function changes the owners. It holds 528 AAVE and has run one execute. If five owners move to real code, fewer than three count and the AAVE is locked; an EIP-7702 delegation keeps working.

## Evidence

- [Its code](https://etherscan.io/address/0x27f97020500124548aa8504e5dc776a19b3ce6a7#code) recovers each signature with ECDSA, accepts only stored owners and needs three.
- [Seven owners](https://etherscan.io/address/0x27f97020500124548aa8504e5dc776a19b3ce6a7#readContract) have no real code today.

## Reviewer notes

### Mechanism

Same code as the filed wallet contract-40f9f920 (same code hash at this block). execute requires exactly threshold signatures, recovers each with precompile 0x01 and requires the address to exceed the previous and be a stored owner; it writes only nonce + 1 and calls the signed destination. This address's owners, token and state are its own: three of seven, 528 AAVE, no ETH, nonce 1. Forging owner keys is the PQ-12 card; this card is the loss of owners that take real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 622 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: an owner change or upgrade: execute writes only the nonce.
- Ruled out: owners already with real code: all seven accounts are empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
