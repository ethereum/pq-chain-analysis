---
id: contract-36d758c5-rotate-signer-before-migrating
format: 2
title: Reward claim operator must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop when the one operator moves to real code; the admin can add another operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  code: bytecode
  code_url: https://etherscan.io/address/0x36d758c58bedf3f819bd102be4361e4fd0a33268#code
  copies: 3
  family: 0aed7ffc98ba72c525243aba239b97a6
  upgradeable: 'no'
  admin: '0x01bf1d7c5e192313c26414e134584275f46271cf'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new operator key with addOperators and remove the old one before moving the operator account to real
  code.
evidence_level: bytecode
checks:
- id: claimsel
  selector: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: claim(address,uint256,uint256,uint256,bytes)
  says: the contract has the claim function
  for:
  - what
  - whose
- id: recover
  bytecode: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  has: 60019260a0808401939192601f1981019281900390910190855afa158015610fe857
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: opcheck
  bytecode: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  has: 206000610a08828463ffffffff610c7416565b600160a060020a03811660009081526002602052604090205490915060ff161515610a3257600080fd
  says: after hashing the claim, the recovered address must be set in the operator mapping (slot 2) or the call
    reverts
  for:
  - evidence-1
  - justification
  - what
- id: payout
  bytecode: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  has: 5b8160000151600160a060020a031663a9059cbb87
  says: the claim calls the reward token's transfer for the recipient named in the claim
  for:
  - what
  - whose
- id: isop
  call: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: operator(address)(bool)
  args:
  - '0x01bf1d7c5e192313c26414e134584275f46271cf'
  is: 'true'
  says: the admin's address is an operator
  for:
  - what
- id: op0
  call: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: operators(uint256)(address)
  args:
  - 0
  is: '0x01bf1d7C5e192313C26414e134584275F46271cF'
  says: the first operator is the admin's address
  for:
  - evidence-2
  - justification
  - what
- id: op1
  call: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: operators(uint256)(address)
  args:
  - 1
  reverts: true
  says: there is no second operator
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: admin()(address)
  is: '0x01bf1d7C5e192313C26414e134584275F46271cF'
  says: the admin is 0x01bf...71cf
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  is: empty
  says: the admin and operator is an account without code
  for:
  - action
  - what
- id: adminnonce
  nonce: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  min: 2857
  says: the admin key has sent transactions
  for:
  - action
- id: addop
  bytecode: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  has: 5b600054600160a060020a031633146108a357600080fd
  says: addOperators reverts unless the caller is the admin stored in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: addset
  bytecode: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  has: 600081815260026020526040808220805460ff1916909417909355
  says: addOperators sets the new address in the operator mapping
  for:
  - action
- id: addsel
  selector: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: addOperators(address[])
  says: the contract has addOperators
  for:
  - action
  - evidence-2
- id: rmsel
  selector: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: removeOperators(address[])
  says: the contract has removeOperators
  for:
  - action
- id: paused
  call: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: reward
  call: '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  fn: rewardMap(uint256)(address,uint256)
  args:
  - 1
  is:
  - '0xF5D669627376EBd411E34b98F19C868c8ABA5ADA'
  - '1'
  says: reward 1 pays the token at 0xf5d6...5ada
  for:
  - what
- id: token
  call: '0xf5d669627376ebd411e34b98f19c868c8aba5ada'
  fn: name()(string)
  is: Axie Infinity Shard
  says: the reward token is Axie Infinity Shard
  for:
  - what
- id: bal
  call: '0xf5d669627376ebd411e34b98f19c868c8aba5ada'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  is: '0'
  says: the contract holds none of that token
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36d758c58bedf3f819bd102be4361e4fd0a33268'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-36d758c5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The reward-claim contract
    pays a claim only when ecrecover returns a stored operator; the only operator is the admin''s own account (no
    code), and the admin can add another with addOperators. The admin can already cancel outstanding claims (pause,
    removeOperators, withdrawToken), so it is not PQ-15. It holds nothing at the block, so the old value does not
    hold; project stays empty. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show ecrecover then the slot-2 operator check before transfer; operators(0) is the admin EOA, operators(1) reverts, addOperators is admin-gated"
  claims: "9a99d445c84465b9bacd7593fb8ab2c8dd62179c9f7c86868777136288e980d0"
related: []
---

## What happens

It pays token rewards to the account named in a claim a stored operator signed with ECDSA. Its one operator is its admin's key. If that account moves to real code, claims stop; an EIP-7702 delegation keeps working. It is not paused and holds none of its reward token and no ETH.

## Evidence

- The [contract code](https://etherscan.io/address/0x36d758c58bedf3f819bd102be4361e4fd0a33268#code) recovers the claim's signer with ECDSA and reverts unless that address is a stored operator.
- The [contract](https://etherscan.io/address/0x36d758c58bedf3f819bd102be4361e4fd0a33268#readContract) lists its admin as its only operator; addOperators lets the admin add another.

## Reviewer notes

### Mechanism

claim(address,uint256,uint256,uint256,bytes) (selector 0xcf503460) reverts while paused (slot 3), hashes the packed recipient, reward id and two amounts, and recovers the signer through the ecrecover precompile with all remaining gas (STATICCALL at 0x0fd7). It reverts unless the recovered address is true in the operator mapping (slot 2, code at 0x09f6-0x0a31), then reads rewardMap (slot 5) for the reward id and calls the token's transfer to the recipient (0x0d26 on). addOperators (0x088c) is gated on msg.sender == admin (slot 0) and sets the mapping and the list; removeOperators (0x0a47) clears them. admin is the EOA 0x01bf1d7c5e192313c26414e134584275f46271cf, which is also operators(0), the only entry (operators(1) reverts). The admin functions are direct calls, so the admin still controls them after moving to real code. Judged from the bytecode disassembly; the source is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the claim compares the recovered address with the operator mapping only; no isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (bytes ...855afa at 0x0fd5-0x0fd7).
- Ruled out: a rated signature finding: the operator is the admin, which can pause, remove operators or withdraw tokens without migrating, and the contract holds no reward token at the block.
- Ruled out: path closed: not paused at the block, and the admin key is an EOA with 2,857 transactions, so the admin can refill and restart claims.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
