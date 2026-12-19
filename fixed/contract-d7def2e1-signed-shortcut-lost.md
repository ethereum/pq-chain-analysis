---
id: contract-d7def2e1-signed-shortcut-lost
format: 2
title: Owners' signatures for this contract stop counting once they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code, and owners keep a direct call that does what a signature
  would.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before an owner's account takes real code, have that owner act through arbitraryCalls instead of signatures.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 600435815282805260015afa
  says: isValidSignature writes the hash from calldata and calls the ecrecover precompile (address 1) with all remaining
    gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 5b6119f391506128d756
  says: the recovered address is passed to the owner test at 0x28d7
  for:
  - evidence-1
  - what
- id: magic
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 15611a465760207f1626ba7e
  says: when the owner test passes, isValidSignature returns the ERC-1271 magic value 0x1626ba7e
  for:
  - what
- id: own1
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 7f0000000000000000000000005678a6dd39b288aa9ef8f3f445ba4b7ac36664d2
  says: owner 0x5678a6dd is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: own2
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 7f0000000000000000000000000f521a9a31bb593eba448891e53f0490b2b16220
  says: owner 0x0f521a9a is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: own3
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 7f000000000000000000000000a47be2bd9e8a69bba338a9a490550b9da8159699
  says: owner 0xa47be2bd is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: own4
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e20
  says: owner 0x315b47a8 is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: isown1
  call: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  fn: isOwner(address)(bool)
  args:
  - '0x5678a6dd39b288aa9ef8f3f445ba4b7ac36664d2'
  is: true
  says: 0x5678a6dd is an owner at the block
  for:
  - what
- id: isown4
  call: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  fn: isOwner(address)(bool)
  args:
  - '0x315b47a8c3780434b153667588db4ca628526e20'
  is: true
  says: 0x315b47a8 is an owner at the block
  for:
  - what
- id: refuse
  call: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  is: '0xffffffff'
  says: a signature that recovers no owner is refused
  for:
  - what
- id: eoa1
  code: '0x5678a6dd39b288aa9ef8f3f445ba4b7ac36664d2'
  is: empty
  says: owner 0x5678a6dd has no code at the block
  for:
  - notes
- id: eoa2
  code: '0x0f521a9a31bb593eba448891e53f0490b2b16220'
  is: empty
  says: owner 0x0f521a9a has no code at the block
  for:
  - notes
- id: eoa3
  code: '0xa47be2bd9e8a69bba338a9a490550b9da8159699'
  is: empty
  says: owner 0xa47be2bd has no code at the block
  for:
  - notes
- id: eoa4
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: owner 0x315b47a8 has no code at the block
  for:
  - notes
- id: direct
  selector: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  fn: arbitraryCalls(address[],bytes[])
  says: the contract has a function that makes arbitrary calls
  for:
  - action
  - what
  - whose
- id: callerowner
  bytecode: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  has: 336128d756
  says: direct functions pass msg.sender to the same owner test, which does not use ecrecover
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
  - whose
- id: direct-ok
  call: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5678a6dd39b288aa9ef8f3f445ba4b7ac36664d2'
  is: 0x
  says: the direct path succeeds when the key holder calls it (here with an empty target), with no signature
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from any other account reverts, so the path is the key holder's alone
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d7def2e1-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract whose ERC-1271 isValidSignature accepts an ECDSA signature only from one of
    four owner addresses written into the code (no SSTORE, SLOAD or DELEGATECALL). Moved from signer-upgrade-only
    to signed-shortcut-lost (PQ-19), INFORMATIONAL from MEDIUM: an owner that moves to real code stops counting
    for signatures, and every owner keeps arbitraryCalls by direct call. Reader correction after the lead''s ruling
    on patterns.md step 3: the author had rejected PQ-19; the reader added eth_call checks that arbitraryCalls succeeds
    from an owner and reverts with OnlyOwner from another account and rewrote the text; a second refuter agrees
    with the PQ-19 card. The old note named one owner; there are four. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only the four constant owners; arbitraryCalls succeeds from an owner and reverts with OnlyOwner otherwise, the direct path PQ-19 names"
  claims: "ba65b60ffb2c7e29cec1ede4be19c89c7bbd5aa9b8fa97a64de49c5c52e4eaf4"
related: []
---

## What happens

The contract vouches for a signature by ECDSA only when it recovers one of four owner addresses written into its code. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Owners still act through arbitraryCalls by direct call. It holds no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0xd7def2e1ae1e1a0b99a7e113acdc8eabfe6de717#code) recovers the signer with ECDSA and compares it with four owner addresses held as constants.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (bytecode 0x1976) accepts a 65-byte or 64-byte compact signature, calls the ecrecover precompile with all remaining gas (0x1aa3-0x1aae), and passes the recovered address to the owner test at 0x28d7. That test compares it with four PUSH32 constants: 0x5678a6dd..., 0x0f521a9a..., 0xa47be2bd... and 0x315b47a8.... If any matches, the function returns 0x1626ba7e; otherwise 0xffffffff. The same owner test gates the direct functions on msg.sender (arbitraryCalls at 0x190c, rescueEther at 0x1872 and others). The code has no SSTORE, SLOAD or DELEGATECALL, so the owner set cannot change without a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 call to an owner that has code: isValidSignature makes no call other than to the ecrecover precompile before it answers.
- Ruled out: an upgrade or setter: the code has no SSTORE, SLOAD or DELEGATECALL opcode and no proxy slot is set, so the owners are constants.
- Ruled out: a single owner as the old note said: isOwner returns true for four distinct addresses; all four are plain accounts with no code and thousands of transactions at the block.
- Ruled out: a fault at activation: the precompile gets all remaining gas, not a fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
