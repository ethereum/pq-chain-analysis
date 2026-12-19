---
id: contract-bffd7974-rotate-signer-before-migrating
format: 2
title: Deposit contract stalls if two validators move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until two of the three validators take real code; the admin can replace the keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  code: bytecode
  code_url: https://etherscan.io/address/0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 19354
  whose: users
  basis: held
activity:
  txs_90d: 123
impact: liveness
action: Have the admin pause the contract and replace a validator's key before that validator's account takes real
  code.
evidence_level: bytecode
checks:
- id: relay
  tx: '0x374657063c59bd4906ab6a24fe2ac5cd0d862cfe6a359f174913eeccd3e6782f'
  to: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  ok: true
  says: a release call to this contract succeeded
  for:
  - evidence-1
- id: ecr
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 604080515f808252602082018084528a905260ff891692820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa158015612423573d5f803e3d5ffd5b
  says: each signature is recovered by calling precompile 0x01 with all the remaining gas, and a failed call reverts
  for:
  - evidence-1
  - evidence-2
  - what
- id: val
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 6001600160a01b0381165f9081526008602052604090205490915060ff16611be25760405163de8e9f3b60e01b81526001600160a01b038216600482015260240161096c565b826001600160a01b0316816001600160a01b031611611c1457604051632c27d7a360e01b815260040160405180910390fd
  says: each recovered address must be flagged in the validator mapping (slot 8) or the call reverts, and addresses
    must ascend
  for:
  - evidence-1
  - justification
  - what
- id: quo
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 6002811015611b22576040516378f4355360e11b8152600481018290526002602482015260440161096c56
  says: fewer than 2 signatures revert with the quorum error (minimum 2)
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector appears nowhere in the code, so a validator with real code is never asked
  for:
  - evidence-2
  - what
- id: no1271b
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector appears nowhere in the code either
  for:
  - evidence-2
  - what
- id: v0
  storage: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  slot: 5
  is: '0x389c95530a6a663c12e221298e35deee1cf1731b'
  says: validator key 1 in slot 5
  for:
  - notes
- id: v1
  storage: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  slot: 6
  is: '0x541417de330b4fc54b7fa6076b13bbe9f324fed7'
  says: validator key 2 in slot 6
  for:
  - notes
- id: v2
  storage: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  slot: 7
  is: '0x384b26a5415750ef2940cafa5577efb6430f0141'
  says: validator key 3 in slot 7
  for:
  - notes
- id: flag0
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: isValidator(address)(bool)
  args:
  - '0x389c95530a6a663c12e221298e35deee1cf1731b'
  is: true
  says: validator 1 is flagged in the mapping the release path reads
  for:
  - what
- id: plain0
  code: '0x389c95530a6a663c12e221298e35deee1cf1731b'
  is: empty
  says: validator 1 is a plain account today
  for:
  - justification
- id: flag1
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: isValidator(address)(bool)
  args:
  - '0x541417de330b4fc54b7fa6076b13bbe9f324fed7'
  is: true
  says: validator 2 is flagged in the mapping the release path reads
  for:
  - what
- id: plain1
  code: '0x541417de330b4fc54b7fa6076b13bbe9f324fed7'
  is: empty
  says: validator 2 is a plain account today
  for:
  - justification
- id: flag2
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: isValidator(address)(bool)
  args:
  - '0x384b26a5415750ef2940cafa5577efb6430f0141'
  is: true
  says: validator 3 is flagged in the mapping the release path reads
  for:
  - what
- id: plain2
  code: '0x384b26a5415750ef2940cafa5577efb6430f0141'
  is: empty
  says: validator 3 is a plain account today
  for:
  - justification
- id: clear
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 60085f600583600381106118de576118de61290e565b01546001600160a01b0316815260208101919091526040015f20805460ff1916905561190981612853565b90506118bf56
  says: the validator-replacement function clears the flag of each of the three stored keys
  for:
  - action
  - justification
  - what
- id: write
  bytecode: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  has: 5b60038110156119bb5781816003811061192e5761192e61290e565b6020020151600582600381106119465761194661290e565b0180546001600160a01b0319166001600160a01b0392909216919091179055600160085f84846003811061197c5761197c61290e565b602090810291909101516001600160a01b031682528101919091526040015f20805460ff19169115159190911790556119b481612853565b9050611913565b
  says: it then writes three new keys to slots 5 to 7 and flags each in the mapping
  for:
  - action
  - justification
  - what
- id: gate
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  data: '0x2f29d581000000000000000000000000000000000000000000000000000000000000111100000000000000000000000000000000000000000000000000000000000022220000000000000000000000000000000000000000000000000000000000003333'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f'
  says: the replacement function (selector 0x2f29d581) refuses a caller without the admin role (access-control error)
  for:
  - evidence-3
  - what
- id: needspause
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  data: '0x2f29d581000000000000000000000000000000000000000000000000000000000000111100000000000000000000000000000000000000000000000000000000000022220000000000000000000000000000000000000000000000000000000000003333'
  from: '0xfde0790a0e0ebcc816657746d4220fabdbe92cb9'
  reverts_with: '0x8dfc202b'
  says: even the admin role holder is refused while the contract is not paused (expected-pause error)
  for:
  - action
  - evidence-3
  - what
- id: paused
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: admin
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfde0790a0e0ebcc816657746d4220fabdbe92cb9'
  is: true
  says: the contract at 0xfde0…2cb9 holds the admin role
  for:
  - action
  - evidence-3
  - what
- id: pauser
  call: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0xfde0790a0e0ebcc816657746d4220fabdbe92cb9'
  is: true
  says: the same contract holds the pauser role (keccak of PAUSER_ROLE)
  for:
  - action
  - evidence-3
  - what
- id: pausesel
  selector: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: pause()
  says: pause() exists
  for:
  - notes
- id: unpausesel
  selector: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: unpause()
  says: unpause() exists
  for:
  - notes
- id: dep
  selector: '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  fn: depositNative(address)
  says: users send ETH in through depositNative(address)
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  is: 19125733487
  says: the contract holds 19,125.733487 USDT
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678'
  is: 137103349278305795
  says: the contract holds about 0.137 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bffd7974, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified bridge-style vault: release needs 2 of 3 flagged validator signatures recovered with all
    gas, no ERC-1271 selector, key setter only while paused, validators plain accounts; the open question (can the
    admin contract call pause and the setter through execute) keeps it a candidate. A separate PQ-18 card (contract-bffd7974-sender-gas-limits,
    tight relayer gas limit) is filed for the same address: link both with review.file --link. INFORMATIONAL PQ-17;
    refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: precompile recovery needs 2 flagged validators, no 1271 selector, admin replaces keys only while paused"
  claims: "4e18d254cab13631e21e57c2578bf137fa4f5a17a3b3ee16c60cf8b4461002a9"
related: [contract-bffd7974-sender-gas-limits]
---

## What happens

The contract holds ETH and USDT deposits and releases them on ECDSA signatures from two of its three stored validators. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two do, releases stall until the admin replaces the keys while paused.

## Evidence

- [A recent release](https://etherscan.io/tx/0x374657063c59bd4906ab6a24fe2ac5cd0d862cfe6a359f174913eeccd3e6782f) succeeded; the code recovers each signature and needs a flagged validator.
- The [code](https://etherscan.io/address/0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678#code) never asks a signer's account through ERC-1271.
- The [admin](https://etherscan.io/address/0xfde0790a0e0ebcc816657746d4220fabdbe92cb9) holds the admin and pause roles; the key setter works only while paused.

## Reviewer notes

### Mechanism

The release path (selector 0x7570bbc6: id, token, recipient, amount, deadline, signatures) checks the deadline, requires at least 2 signatures, recovers each with an OpenZeppelin-style ECDSA helper (staticcall to precompile 0x01 with all gas), and requires every recovered address to be flagged in the mapping at slot 8 and the addresses to ascend. The flagged addresses are the three keys in slots 5 to 7. Selector 0x2f29d581 takes three addresses, needs the admin role (role 0) and the paused state, clears the old flags, writes the new keys and flags and increments validatorSetNonce (slot 9). The three validators have no code and nonce 0. The admin role holder is a contract with its own three signers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code; the only external call in the recovery is the precompile.
- Ruled out: Fixed gas (PQ-14): the recovery call forwards all remaining gas, so no fixed amount.
- Ruled out: Unused or unset: 123 calls in the 90 days to the block, the last release in block 26,431,881; the three keys are set.
- Ruled out: A sender-gas-limits notice (PQ-18) sits beside this one: the replay of release 0xf9bdd907…b752d (limit 126,991, used 121,658 today) runs out of gas at 126,991 under EIP-8151 alone; the reader links the two.
- Ruled out: The admin contract has its own three signers and a threshold of 2; its signature checks are not reviewed in this card.
- Ruled out: A direct path without signatures: none seen in the selectors; not exhaustively excluded (decompiled code).

### Questions

- Can the admin contract at 0xfde0790a0e0ebcc816657746d4220fabdbe92cb9 call pause and the validator setter through its execute function? Its code is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
