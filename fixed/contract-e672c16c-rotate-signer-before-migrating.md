---
id: contract-e672c16c-rotate-signer-before-migrating
format: 2
title: USDT vault stops withdrawals if its signer keys move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  code: bytecode
  code_url: https://etherscan.io/address/0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31#code
  proxy_of: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x124f5969ba1c19b88c7a30c37ddca91b827f58ac'
value:
  usd: 248
  whose: users
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: cmp-oracle
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 5b6002549091506001600160a01b038083169116146111225760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the recovered address must equal storage slot 2, else the call reverts with 'Invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: cmp-operator
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 5b6004549091506001600160a01b038083169116146118ac5760405162461bcd60e51b815260206004820152601a60248201527f496e76616c6964206f70657261746f72207369676e6174757265
  says: in the settlement the recovered address must equal storage slot 4, else 'Invalid operator signature'
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: no1271
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - evidence-1
- id: no1271old
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: caller
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 5b33610e566020830183612232565b6001600160a01b031614610eac5760405162461bcd60e51b815260206004820152601760248201527f417070726f76616c206e6f7420666f722063616c6c6572
  says: a withdrawal requires the caller to be the user named in the approval ('Approval not for caller')
  for:
  - what
- id: pay
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 60005461129c906001600160a01b0316336020890135611cde56
  says: after the check the withdrawal transfers the token at slot 0 to the caller
  for:
  - what
- id: deposit
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 5b6000546115ce906001600160a01b0316333084611aa5565b33600090815260056020526040812080548392906115ed90849061258d565b925050819055508060066000828254611606919061258d565b909155
  says: a deposit pulls the token at slot 0 from the caller and adds the amount to the caller's balance (slot 5)
    and to the total (slot 6)
  for:
  - what
  - whose
- id: set-oracle
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 5b610d846119be565b6001600160a01b038116610dda5760405162461bcd60e51b815260206004820152601a60248201527f496e76616c696420706934324f7261636c65206164647265737300000000000060448201526064016105e4565b600280546001600160a01b038381166001600160a01b031983168117909355
  says: a function behind the owner check writes a new nonzero address into slot 2, the oracle key
  for:
  - evidence-2
  - justification
  - what
- id: set-operator
  bytecode: '0x1c9000050d48e646bed915a969352d17c2646a0b'
  has: 5b6114e66119be565b6001600160a01b03811661153c5760405162461bcd60e51b815260206004820152601c60248201527f496e76616c696420776566694f70657261746f7220616464726573730000000060448201526064016105e4565b600480546001600160a01b038381166001600160a01b031983168117909355
  says: a function behind the owner check writes a new nonzero address into slot 4, the operator key
  for:
  - evidence-2
  - justification
  - what
- id: oracle
  storage: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  slot: 2
  is: '0xa558e794f988b0abb76867a0c6aa3723840add03'
  says: the oracle key the withdrawals are checked against
  for:
  - evidence-1
  - what
- id: operator
  storage: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  slot: 4
  is: '0x82865c4d0d891069753922ce5cffc061baccc517'
  says: the operator key the settlements are checked against
  for:
  - evidence-1
  - what
- id: oracle-code
  code: '0xa558e794f988b0abb76867a0c6aa3723840add03'
  is: empty
  says: the oracle key's account has no code
  for:
  - evidence-3
- id: operator-code
  code: '0x82865c4d0d891069753922ce5cffc061baccc517'
  is: empty
  says: the operator key's account has no code
  for:
  - evidence-3
- id: oracle-nonce
  nonce: '0xa558e794f988b0abb76867a0c6aa3723840add03'
  is: 0
  says: the oracle key's account has sent no transaction
  for:
  - evidence-3
- id: operator-nonce
  nonce: '0x82865c4d0d891069753922ce5cffc061baccc517'
  is: 0
  says: the operator key's account has sent no transaction
  for:
  - evidence-3
- id: owner
  call: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  fn: owner()(address)
  is: '0x124f5969ba1c19b88c7a30c37ddca91b827f58ac'
  says: the owner that can replace the keys
  for:
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x124f5969ba1c19b88c7a30c37ddca91b827f58ac'
  is: 15
  says: the owner has sent 15 transactions
  for:
  - evidence-2
- id: owner-sets-oracle
  call: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  data: '0x67ffaaeb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x124f5969ba1c19b88c7a30c37ddca91b827f58ac'
  is: 0x
  says: the owner can call the oracle setter
  for:
  - evidence-2
- id: owner-sets-operator
  call: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  data: '0xa53332590000000000000000000000000000000000000000000000000000000000000001'
  from: '0x124f5969ba1c19b88c7a30c37ddca91b827f58ac'
  is: 0x
  says: the owner can call the operator setter
  for:
  - evidence-2
- id: other-refused
  call: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  data: '0x67ffaaeb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa558e794f988b0abb76867a0c6aa3723840add03'
  reverts_with: '0x118cdaa7'
  says: another account, here the oracle key, is refused as not the owner
  for:
  - evidence-2
- id: owner-sends
  call: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  data: '0x95ccea67000000000000000000000000124f5969ba1c19b88c7a30c37ddca91b827f58ac00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x124f5969ba1c19b88c7a30c37ddca91b827f58ac'
  is: 0x
  says: the owner can send 1 USDT out to itself without any signature
  for:
  - evidence-2
- id: token
  storage: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  slot: 0
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token at slot 0 is USDT
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  is: 247778402
  says: the vault holds 247.778402 USDT
  for:
  - evidence-3
  - whose
- id: total
  storage: '0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31'
  slot: 6
  is: 247778052
  says: the depositors' total balance is 247.778052 USDT
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e672c16c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy of 0x1c900005: withdrawals need an ECDSA approval from the oracle key (slot 2) and settlements
    from the operator key (slot 4); the owner (live, no code) can replace either and can move the 247.78 USDT, so
    nothing locks. INFORMATIONAL PQ-17 migration notice; candidate because judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks hold: withdrawals/settlements compare ecrecover with stored slot 2/4 keys (no 1271), owner-only setters replace them, keys are codeless; no other card for this address"
  claims: "33fd39659befbee8d672a7df42756a7671b582dd7ae3a1cb4839bd9da41183fd"
related: []
---

## What happens

Users deposit USDT here and withdraw it with an approval that a stored oracle key signs; settlement batches need a stored operator key's signature. If either key's account moves to real code, that path stops until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x1c9000050d48e646bed915a969352d17c2646a0b#code) recovers each approval with ECDSA and compares it with the stored oracle or operator key; it asks no ERC-1271 wallet.
- The [owner](https://etherscan.io/address/0x124f5969ba1c19b88c7a30c37ddca91b827f58ac) can set a new oracle or operator key, and can send the USDT out without any signature.
- Both keys are accounts without code, and the [vault](https://etherscan.io/address/0xe672c16c8c2a0e49deba3453dfcf20b89fb4cc31) holds 247.78 USDT booked to its depositors.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code 0x1c9000050d…; read from bytecode. Withdrawal (selector 0x8f65367a, struct of user, amount, bytes, deadline, approval id, signature): nonReentrant, requires msg.sender == user ('Approval not for caller'), amount and approval id above zero, the approval id unused, the deadline not passed, then hashes the fields as an eth_sign message, recovers it with OpenZeppelin ECDSA (staticcall to 0x01 with all gas) and requires the result to equal slot 2, the oracle ('Invalid signature'). It marks the approval used (a branch for a balance below the amount calls the contract at slot 1 and was not followed), lowers the caller's balance (mapping at slot 5) and the total at slot 6, and transfers USDT (slot 0) to the caller. Settlement (selector 0xeb3e0d73): same recovery, compared with slot 4, the operator ('Invalid operator signature'); it marks the batch used and transfers USDT to slot 3. Deposit (0xb6b55f25) pulls USDT from the caller and raises slot 5 and slot 6. Setters 0x67ffaaeb (slot 2) and 0xa5333259 (slot 4) are onlyOwner (OpenZeppelin Ownable, namespaced slot 0x9016d0…9300) and refuse the zero address. 0x95ccea67 (onlyOwner) sends USDT to any recipient. At block 26,438,999 the owner is an account without code with nonce 15; the oracle 0xa558e794… and the operator 0x82865c4d… are accounts without code that have never sent a transaction; slot 3 equals the operator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: unused implementation: this is the proxy itself; it is initialized (slot 0xf0c57e…6a00 is 1), its keys are set and it holds 247.78 USDT.
- Ruled out: funds locked: the owner's emergency function sends USDT out without a signature, so a migrated key stops withdrawals and settlements but locks nothing.
- Ruled out: the depositors migrating: a withdrawal checks the depositor as msg.sender, not by recovery, so only the oracle and operator keys matter.

### Questions

- Who holds the oracle key 0xa558e794f988b0abb76867a0c6aa3723840add03 and the operator key 0x82865c4d0d891069753922ce5cffc061baccc517? Neither has sent a transaction; without knowing the holder, the action is left empty.
- How many transactions called this vault in the 90 days to block 26,438,999? The dossier has no activity data and logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
