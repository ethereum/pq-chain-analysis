---
id: contract-2621f522-rotate-signer-before-migrating
format: 2
title: 'Deposit contract: replace the price signer before it moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle account moves to real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2621f522e4ee32dd69ef6cc74511470641558740'
  code: bytecode
  code_url: https://etherscan.io/address/0x2621f522e4ee32dd69ef6cc74511470641558740#code
  proxy_of: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x49ad07611d8462068fac1fc866d7d4bc693186f6'
value:
  usd: 273
  basis: held
activity: {}
impact: liveness
action: Replace the oracle key with setOracleAddress before moving the oracle's account to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 6006546001600160a01b039182169116149056
  says: the recovered address is compared with the address stored in slot 6
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 496e76616c6964207369676e6174757265
  says: a failed check reverts with 'Invalid signature'
  for:
  - what
- id: dep
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 5b6117699084613b5c565b6117729061357c56
  says: the deposit entry point calls the signature routine and requires its result
  for:
  - what
- id: wd
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 612a4e612a539183613b5c565b61357c56
  says: the withdrawal-request entry point calls the same signature routine and requires its result
  for:
  - what
- id: no1271
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: slot6
  storage: '0x2621f522e4ee32dd69ef6cc74511470641558740'
  slot: '0x6'
  is: '0x000000000000000000000000eb0a9b37b17ff34b8a34effbba197920814fb78e'
  says: slot 6 of this proxy holds the oracle key
  for:
  - evidence-1
- id: oracle
  call: '0x2621f522e4ee32dd69ef6cc74511470641558740'
  fn: oracleAddress()(address)
  is: '0xEb0A9b37b17Ff34B8A34EFFBbA197920814fB78e'
  says: the oracle key at the block is 0xeb0a9b37b17ff34b8a34effbba197920814fb78e
  for:
  - action
  - evidence-2
- id: oracle-code
  code: '0xeb0a9b37b17ff34b8a34effbba197920814fb78e'
  is: empty
  says: 'the oracle account has no code: an ECDSA key controls it'
  for:
  - evidence-2
- id: setter
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 5b611a346140d1565b6001600160a01b0390811690611a4b8215156138df565b600654826001600160601b0360a01b82161760065516
  says: setOracleAddress runs the owner check, rejects the zero address and writes the new key to slot 6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsel
  selector: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  fn: setOracleAddress(address)
  says: the code has a setOracleAddress function
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x10562ef0142295d5fbc27e3a284e1c3d9053409d'
  has: 5b600080516020614381833981519152546001600160a01b031633036140f25756
  says: the owner check compares the caller with the owner kept in the OpenZeppelin Ownable slot
  for:
  - evidence-2
  - what
- id: owner
  call: '0x2621f522e4ee32dd69ef6cc74511470641558740'
  fn: owner()(address)
  is: '0x49aD07611d8462068fac1FC866D7D4BC693186f6'
  says: the owner at the block is 0x49ad07611d8462068fac1fc866d7d4bc693186f6
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x49ad07611d8462068fac1fc866d7d4bc693186f6'
  is: contract
  says: the owner is a contract
  for:
  - evidence-2
- id: paused
  call: '0x2621f522e4ee32dd69ef6cc74511470641558740'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: deposits
  call: '0x2621f522e4ee32dd69ef6cc74511470641558740'
  fn: depositCount()(uint256)
  is: '6'
  says: six deposits were made through this proxy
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
- who: r-2621f522, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Deposits and withdrawal requests need a price signature from the stored oracle key; the owner
    can replace it with setOracleAddress: INFORMATIONAL under PQ-17. Bytecode evidence; the question on the self-owned
    governance owner stays, so it is a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared with slot 6 (oracle 0xeb0a, no code) on deposit and withdrawal paths, no ERC-1271, and an onlyOwner setOracleAddress writing slot 6; owner is set."
  claims: "dcf130cc7e498651196eda3a04d1203d77d89ddcd09594e0db6436f571751b3e"
related: []
---

## What happens

This upgradeable contract accepts deposits and withdrawal requests only with an ECDSA price signature from the oracle key it keeps in storage. If that account takes real code, both are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [Its code](https://etherscan.io/address/0x10562ef0142295d5fbc27e3a284e1c3d9053409d#code) recovers the signature with ecrecover and accepts it only if it matches the stored oracle key; it has no ERC-1271 path.
- The oracle key at the block is [0xeb0a…b78e](https://etherscan.io/address/0xeb0a9b37b17ff34b8a34effbba197920814fb78e), an account without code; the owner can replace it with setOracleAddress.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of unverified UUPS code at 0x10562ef0. Two entry points (selectors 0x4d03d380, which adds a deposit and increments the deposit counter in slot 10, and 0x0e784102, which checks the caller's governance-token balance and the minimum withdrawal) call one internal routine (offset 0x3b5c). It hashes three words of a price struct, recovers a signer with OpenZeppelin tryRecover (ecrecover precompile, all gas forwarded), and compares the result with the address in slot 6 (oracleAddress); a mismatch reverts with 'Invalid signature'. The deposit path also requires a whitelisted caller, the system not paused or busy, a price no older than priceValidityPeriod (600 s) and an unused nonce. setOracleAddress (0x4c69c00f) runs the onlyOwner check against the OpenZeppelin Ownable slot, rejects the zero address and writes slot 6. owner() is 0x49ad07611d8462068fac1fc866d7d4bc693186f6, a proxy of a governance contract that owns itself; its code is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the code pushes GAS right before the STATICCALL to the precompile, so it breaks nothing by itself.
- Ruled out: an unused implementation: this proxy has its own state (oracle, owner, six deposits, three withdrawals) and is not paused at the block.
- Ruled out: the recovery routine is called from two places only (offsets 0x1765 and 0x2a4a), the deposit and withdrawal-request entry points.

### Questions

- The owner 0x49ad07611d8462068fac1fc866d7d4bc693186f6 is a governance proxy with unverified code (implementation 0x8cb81d8ed16f820e8c72f8b83e73328ef5c49a28) that owns itself. Its execute(uint256) appears to make one call to a target stored with the proposal: can a passed proposal call setOracleAddress on this contract, and who holds the oracle key?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
