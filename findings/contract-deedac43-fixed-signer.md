---
id: contract-deedac43-fixed-signer
format: 2
title: ENS name pool stops if its fixed oracle key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the deposit or purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  code: bytecode
  code_url: https://etherscan.io/address/0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5756326dea5b548ba92a483169d88681a521a245'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  has: 7f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd90449272673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the constant 0x32da57e736e05f75aa4fae2e9be60fd904492726 written into
    the code
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  has: 7f395537e76dcb230984fc10f328a95df716a3205146e2e10a6b1405dc0a670593
  says: the signed message is hashed with the type Message(bytes32 id,bytes payload,uint256 timestamp)
  for:
  - what
- id: msg-id
  bytecode: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  has: 7f29a024135fb63943bd3d9cb5b9202d6bc9aea9466ead8aadef6c00517145348561012c
  says: the price message must carry one fixed id and be at most 300 seconds old
  for:
  - what
- id: collection
  bytecode: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  has: 7f00000000000000000000000057f1887a8bf19b14fc0df6fd9b2acc9af147ea85
  says: the code holds the ENS .eth registrar address as a constant
  for:
  - what
- id: ens
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: ens()(address)
  is: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  says: that collection is the ENS .eth registrar, pointing at the ENS registry
  for:
  - what
- id: invalid
  call: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  data: '0xa007a3f6000000000000000000000000000000000000000000000000000000000000002029a024135fb63943bd3d9cb5b9202d6bc9aea9466ead8aadef6c0051714534850000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6eca2e4b'
  says: a price message without the oracle key's signature is rejected with InvalidMessage()
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the oracle key's account holds an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - evidence-2
  - what
- id: no-setter
  selector: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  fn: updateReservoirOracleAddress(address)
  absent: true
  says: the code has no function to replace the oracle key
  for:
  - justification
- id: no-proxy
  storage: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the code cannot be swapped through it
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: names
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  is: 0
  says: the contract holds no .eth names
  for:
  - what
- id: last
  call: '0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539'
  fn: lastUpdatedAt()(uint256)
  is: 1664292863
  says: the last recorded update is at 2022-09-27
  for:
  - what
- id: "who-sends"
  tx: "0x4935fbb8e81bae738e2f8a3891b3d55d6695b863776d14fafac9b345f4577bdc"
  to: "0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-deedac43, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified pool for ENS .eth names accepts a price only in a message signed by oracle key
    0x32da...2726, a constant in the code with no setter, proxy or upgrade. If that account takes real code, every
    buy and sell reverts (InvalidMessage); today the key holds an EIP-7702 delegation, which still recovers. Re-rated
    from HIGH to INFORMATIONAL PQ-17 (a migration notice). The old claim called it a presale; the code is a name
    pool. It holds no ETH and no names. Action left empty and the key''s holder left as a question (Reservoir''s
    oracle is a lead only). Refuter agreed. Stays a candidate: the code is unverified.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover output with constant 0x32da\u20262726 once, no 1626ba7e, no setter or proxy; invalid call reverts InvalidMessage; signer holds 7702 delegation."
  claims: "0ca3b5f296cea5b077a967fe24496361783092112ba65a16d8188fc721398bfb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: traders hold the key's signature and lose the deposit or purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "3687a715010091b5ed676d681ed471695ba7d9e8b032f59f52f0fe6dea08204e"
related: []
---

## What happens

This pool for .eth names accepts a price only in a message signed by one oracle key fixed in its code. If that key's account takes real code, every price is refused. Traders cannot make it vouch; a 7702 delegation still works. It holds no ETH and no names; its last update was in September 2022.

## Evidence

- The [contract code](https://etherscan.io/address/0xdeedac4343b93d6fb1aafc0a79c9fadf2cfe6539#code) compares the recovered signer with the constant 0x32da…2726 and rejects any other.
- The [oracle key](https://etherscan.io/address/0x32da57e736e05f75aa4fae2e9be60fd904492726) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

Unverified code. a007a3f6 (entry 0x0de8) verifies a Reservoir-style oracle message (id, payload, timestamp, signature): it requires id 0x29a0…3485 and a timestamp within 300 seconds, hashes Message(bytes32 id,bytes payload,uint256 timestamp) under the Ethereum Signed Message prefix, calls the ecrecover precompile (STATICCALL at 0x202f) and compares the result with the constant 0x32da57e736e05f75aa4fae2e9be60fd904492726 pushed at 0x204d; on mismatch it reverts InvalidMessage (0x6eca2e4b). It then decodes (currency, price), requires currency zero (ETH) and price above zero. be8e132f (0x0f5f) and the payable e33b6d68 (0x1227) call this.a007a3f6 with the caller's message before moving names of the ENS .eth registrar 0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85 (pushed as a constant, safeTransferFrom 0x42842e0e). The signer is a code constant, so no function can replace it. Amended text: traders send the key's signature and lose the deposit or purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent and the only STATICCALL is the precompile call.
- Ruled out: a setter for the key: the signer is a constant in the code, updateReservoirOracleAddress(address) is absent, and the address is not a proxy.
- Ruled out: an effect under EIP-8151 with nobody migrating: the precompile call forwards all gas (GAS before STATICCALL).
- Ruled out: withdrawAll (0x0b93) takes no message and reads the caller's own entry; it is not a priced path.

### Questions

- Who holds the oracle key 0x32da57e736e05f75aa4fae2e9be60fd904492726? Reservoir's NFT API reference listed it as one of Reservoir's oracle signers (and the message format is Reservoir's), but that page no longer opens and Reservoir's oracle repositories are gone, so no check backs it; the action stays empty until the holder is known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
