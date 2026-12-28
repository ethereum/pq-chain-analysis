---
id: contract-1cfa0822-rotate-signer-before-migrating
format: 2
title: Message checker stops counting a signer that takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if enough validators move their accounts to real code; the contract has functions that
  install a new set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  is: contract
  bytes: 8350
  says: the address runs 8,350 bytes of code of its own, not a proxy
  for:
  - notes
- id: ecdsa
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all the gas
  for:
  - evidence-1
  - what
- id: ecdsa-s
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the upper bound on s that the ECDSA library checks
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: set-no
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: setNumber()(uint64)
  is: 1
  says: one validator set, number 1, is current
  for:
  - notes
- id: signers
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: signersOfSet(uint64)(address[])
  args:
  - 1
  is:
  - '0x179f02ffb18793dc6b7022fe86c29637aaf85920'
  - '0x5e1f6427e296c85954d81f3915b363caf15e2c3b'
  - '0x6b6e617b622c572c0ddb2d76148e9b547c86e6e0'
  - '0xa4b869130b85c5ff0f0351c56a7911975213e2a4'
  says: set 1 holds four keys
  for:
  - evidence-2
  - justification
  - what
- id: quorum
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0x42cde4e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the current set's quorum is three
  for:
  - evidence-2
  - justification
  - what
- id: set-row
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0xe468f7c40000000000000000000000000000000000000000000000000000000000000001'
  is: '0x2bdb005124d44bc71fff360a566e1213d3fceabbdcab2561cce877d1f091562400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004'
  says: set 1 is recorded with quorum 3 and four members
  for:
  - evidence-2
  - what
- id: eoa1
  code: '0x179f02ffb18793dc6b7022fe86c29637aaf85920'
  is: empty
  says: validator 1 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member1
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0x179f02ffb18793dc6b7022fe86c29637aaf85920'
  is: true
  says: validator 1 is a member of set 1
  for:
  - what
- id: eoa2
  code: '0x5e1f6427e296c85954d81f3915b363caf15e2c3b'
  is: empty
  says: validator 2 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member2
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0x5e1f6427e296c85954d81f3915b363caf15e2c3b'
  is: true
  says: validator 2 is a member of set 1
  for:
  - what
- id: eoa3
  code: '0x6b6e617b622c572c0ddb2d76148e9b547c86e6e0'
  is: empty
  says: validator 3 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member3
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0x6b6e617b622c572c0ddb2d76148e9b547c86e6e0'
  is: true
  says: validator 3 is a member of set 1
  for:
  - what
- id: eoa4
  code: '0xa4b869130b85c5ff0f0351c56a7911975213e2a4'
  is: empty
  says: validator 4 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member4
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0xa4b869130b85c5ff0f0351c56a7911975213e2a4'
  is: true
  says: validator 4 is a member of set 1
  for:
  - what
- id: exchange
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: exchange()(address)
  is: '0xe6E46bc4Ac862196ee57fA1D4BB14B167cBb3842'
  says: the contract names one exchange
  for:
  - what
- id: only-exchange
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0x35f49944000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: ONLY_EXCHANGE
  says: the check function refuses a caller that is not the exchange
  for:
  - what
- id: propose-fn
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: c2f98abd
  says: the code has a function that takes a new address list, quorum, grace period and signatures
  for:
  - justification
- id: activate-fn
  selector: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: activateValidators()
  says: the code has a function that installs a proposed set
  for:
  - justification
- id: nothing-pending
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: activateValidators()()
  reverts_with: CHANGE_WAIT
  says: no set change is waiting at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1cfa0822, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: empty; the card should say to replace the validator set before any validator moves its account
    to code, once the proposal path is confirmed'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Message checker stops counting a signer that takes real code. The exchange asks this contract to
    check messages signed by four validator keys; three must sign. Each signature is recovered with ECDSA and the
    signer is looked up in the set; there is no ERC-1271 path. A validator whose account takes real code stops counting;
    an EIP-7702 delegation keeps working. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The exchange asks this contract to check messages signed by four validator keys; three must sign. Each signature is recovered with ECDSA and the signer is looked up in the set; there is no ERC-1271 path. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The signature check](https://etherscan.io/address/0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2#code) recovers each signature with the ecrecover precompile and holds no ERC-1271 selector.
- [Validator set 1](https://etherscan.io/address/0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2#readContract) lists four accounts without code and a quorum of three.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler. The check function (selector 0x35f49944) accepts only the exchange, rejects a replayed message hash, recovers each signature with ECDSA (precompile 1, all gas forwarded) and requires the count of recovered signers that are members of the current set (setNumber) to reach its quorum ('QUORUM'). Set 1: four EOAs, quorum three. A set change is a function with selector 0xc2f98abd (new address list, quorum, grace, signatures) that stores a pending set with a 172,800 s wait (changeDelay); activateValidators() installs it in a 14-day window. The code holds no ERC-1271 selector and no code-size branch; its only other STATICCALL goes to the exchange.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: no 0x1626ba7e or 0x20c13b0b in the code; the one other STATICCALL is to the exchange.
- Ruled out: A fixed gas amount: the ecrecover call forwards all gas (PUSH1 1 GAS STATICCALL).
- Ruled out: An unused implementation: the code is the address's own (not a proxy) and 1 call came in the 90 days to the block (dossier use).
- Ruled out: Another rated issue: no replay in the dossier; a signature held by a third party and checked later is not seen (messages are verified at delivery).

### Questions

- When the check refuses a delivery message, does someone who already paid through the exchange lose the money or have it locked? An offer can be cancelled without a signature, but no way out was found for a buyer who already paid.
- Does a set change need signatures from the current set? The disassembly of 0xc2f98abd suggests so (it recomputes a digest from the set number and nonce and counts signatures against the current quorum); no verified source, and a simulation was not run.
- Who holds the four validator keys? None has sent a transaction (nonce 0); an owner would decide the action for the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: who sends the signed call, and so who loses when it is refused, isn't established (the census on #6011).
