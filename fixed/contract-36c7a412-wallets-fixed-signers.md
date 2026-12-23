---
id: contract-36c7a412-wallets-fixed-signers
format: 2
title: A 2-of-2 wallet's ETH locks if either owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner's account takes real code; both owners must sign and no function replaces them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  code: bytecode
  code_url: https://etherscan.io/address/0x36c7a4128fd751f83d8465d75c10f895a390f635#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the ETH out with both owners' signatures before either owner moves its account to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 80631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b7fc4c14883ae9fd8e26d5d59e3485ed29fd126d781d7e498a4ca5c54c8268e4936
  says: the dispatcher has six selectors (getters, generateMessageToSign, spend) and a fallback that logs Funded;
    none sets owners
  for:
  - evidence-2
  - justification
  - what
- id: nonce-write
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: '600160035401600381905550'
  says: spend increments slot 3, the spend counter; the disassembly shows this is the only kind of storage write
    in the code
  for:
  - evidence-2
  - justification
  - what
- id: eth-only
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 5b60011561046657
  says: spend branches to its ERC20 path only if ISZERO(1), which never holds, so it always sends ETH
  for:
  - what
- id: ecdsa
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 600183601b89
  says: each signature goes to the ecrecover precompile (address 1) with v + 27
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-gas
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 6000865af1
  says: the precompile is called with all remaining gas (GAS CALL), not a fixed amount
  for:
  - notes
- id: prefix
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - evidence-1
- id: lens
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 6001805490508751111515156108ed57600080fd5b6002548751101515156108ff57600080fd
  says: the signature count must be at most the owner count (slot 1) and at least required (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 60002060009054906101000a900460ff161515610bea57600080fd
  says: each recovered address must be marked in the isOwner mapping, else the call reverts
  for:
  - action
  - evidence-1
  - what
- id: distinct
  bytecode: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  has: 8483815181101515610c3357fe5b9060200190602002015173ffffffffffffffffffffffffffffffffffffffff161415610c5e57600080fd
  says: two equal recovered addresses make the call revert, so each signature must come from a distinct owner
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: owners
  call: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has two owners
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: required
  call: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  fn: getRequired()(uint256)
  is: 2
  says: two signatures are required, so both owners must sign
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spend-nonce
  call: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  fn: getSpendNonce()(uint256)
  is: 0
  says: the wallet has never spent
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  is: 100000000000000
  says: the wallet holds 0.0001 ETH
  for:
  - action
  - what
- id: owner1-code
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: the first owner is an account without code
  for:
  - evidence-2
  - whose
- id: owner2-code
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: the second owner is an account without code
  for:
  - evidence-2
  - whose
- id: owner1-marked
  storage: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  slot: '0x8cadd419363facf21d9e51462c063b82d7e55a443dc7694543a2d892559ca076'
  is: 1
  says: isOwner (mapping at slot 0) is true for the first owner
  for:
  - evidence-2
- id: owner2-marked
  storage: '0x36c7a4128fd751f83d8465d75c10f895a390f635'
  slot: '0x5864f60902030fbde48eb2421cf3ed3996fddeb6e62aa9a6df2388dd8bdc9662'
  is: 1
  says: isOwner (mapping at slot 0) is true for the second owner
  for:
  - evidence-2
- id: owner1-nonce
  nonce: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: 0
  says: the first owner has never sent a transaction
  for:
  - notes
- id: owner2-nonce
  nonce: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: 0
  says: the second owner has never sent a transaction
  for:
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
- who: r-36c7a412, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 2-of-2 multisig wallet (unverified; the old note''s Ownbit name is not confirmed): spend needs
    ECDSA signatures from both fixed owners, the only storage the code writes is the spend counter, so no function
    replaces an owner, and there is no ERC-1271 path. PQ-17 migration notice, INFORMATIONAL (was HIGH), impact funds-locked:
    if either owner''s account takes real code, the 0.0001 ETH it holds is locked. Both owners have no code and
    nonce 0 at block 26,438,999. The refuter agreed with every part. Stays a candidate: bytecode evidence only.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly at 26438999: spend needs 2 distinct isOwner ecrecover signers, only SSTORE is slot 3, ERC20 branch dead (PUSH1 1 ISZERO), no 1271/setter; owners codeless, required 2"
  claims: "d0c0dfc9b32981fbd53bd60bb857409bd9678704f7c62b2bc594c76ed1d137b5"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the spend (no caller check) and first calls each migrated owner's wallet, which vouches; the 2,300-gas transfer (PUSH2 0x08fc at 0x3c7) pays DUP6, the same calldata destination the signature check hashes (DUP7 into the check called at 0x398), and the runtime has no CALLER check, so the owners can pay a plain account."
related: []
---

## What happens

This wallet sends ETH only when both of its owners sign with ECDSA; it has never spent and holds 0.0001 ETH. If either owner's account takes real code, its signature stops counting and nothing can replace the owners, so the ETH stays locked; an EIP-7702 delegation keeps working.

## Evidence

- [spend](https://etherscan.io/address/0x36c7a4128fd751f83d8465d75c10f895a390f635#code) recovers each signature with ecrecover and needs at least 2, each from a distinct owner.
- [The two owners](https://etherscan.io/address/0x36c7a4128fd751f83d8465d75c10f895a390f635#code) are accounts without code, and no function changes them: the only storage the code writes is the spend counter.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. The dispatcher has six selectors: getRequired, spend(address,address,uint256,uint8[],bytes32[],bytes32[]), getOwners, getSpendNonce, generateMessageToSign(address,uint256), MAX_OWNER_COUNT; anything else falls to a fallback that accepts ETH and logs Funded. spend jumps to a body whose branch on the token argument is a constant (PUSH1 1 ISZERO JUMPI), so the ERC20 branch never runs and spend always sends ETH: it requires balance >= value, then the signature check, then increments the spend counter (slot 3, the code's only SSTORE target) and sends ETH with a 2,300-gas stipend. The signature check requires the v, r, s arrays to have equal length, at most owners.length (slot 1) and at least required (slot 2) entries, hashes keccak(nonce, this, value, destination) under the Ethereum Signed Message prefix, calls the ecrecover precompile with all remaining gas for each entry, and then requires every recovered address to be marked in the isOwner mapping (slot 0) and all of them distinct. At the block the owners are two addresses without code and with nonce 0, required is 2, the spend counter is 0 and the wallet holds 0.0001 ETH. Under EIP-8151 an owner whose account has real code recovers no address, the isOwner test fails and spend reverts; with 2 of 2 required and no owner setter, the ETH can then never leave.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: the ecrecover call forwards all remaining gas (PUSH1 0 DUP7 GAS CALL), so nothing breaks on activation day by itself.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the code.
- Ruled out: a direct path: spend never reads the caller, and no other selector moves value; the fallback only logs.
- Ruled out: replacing an owner or an upgrade: the dispatcher has no owner setter, the only storage write is the spend counter, and the scaffold found no DELEGATECALL and no proxy slot.
- Ruled out: a sender-gas-limits issue: the spend counter is 0, so the wallet has never spent and there is no transaction to replay.
- Ruled out: tokens: the ERC20 branch of spend is unreachable, so tokens sent here can never leave whatever the owners do; the wallet holds no priced tokens at the block.
- Ruled out: dead owner keys: both owners have nonce 0 and no code; a key that never sent a transaction is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
