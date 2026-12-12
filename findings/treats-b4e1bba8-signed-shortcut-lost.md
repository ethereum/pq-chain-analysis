---
id: treats-b4e1bba8-signed-shortcut-lost
format: 2
title: Treats holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  name: Treats
  project: hokkfi
  code: verified
  code_url: https://etherscan.io/address/0x8336f590e52a0e56819f7f5582d781cd3708aab3#code
  proxy_of: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x174c4906a95040ca45bcd3f925e89a8a5348f98f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: source
checks:
- id: name
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: name()(string)
  is: Treats
  says: the token's name is Treats
  for:
  - name
  - what
- id: symbol
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: symbol()(string)
  is: TREATS
  says: the token's symbol is TREATS
  for:
  - notes
- id: supply
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the supply is 1e26 base units
  for:
  - notes
- id: decimals
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: decimals()(uint8)
  is: 18
  says: 18 decimals, so the supply is 100,000,000 TREATS
  for:
  - notes
- id: proxy
  code: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  is: contract
  bytes: 129
  says: this address is a 129-byte EIP-1822 proxy contract
  for:
  - notes
- id: implslot
  storage: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  says: the proxy's code slot points at the Treats implementation
  for:
  - notes
- id: init
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: initialized()(bool)
  is: true
  says: the proxy is initialized, so its state-changing functions run
  for:
  - upgradeable
- id: sigpath
  source: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  file: Treats.sol
  lines:
  - 1130
  - 1169
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed delegation recovers the delegator with ecrecover and nothing checks the signer's code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  file: Treats.sol
  lines:
  - 1117
  - 1119
  has: return _delegate(msg.sender, delegatee);
  says: a direct call delegates the caller's own weight without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: movedelegates
  source: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  file: Treats.sol
  lines:
  - 1230
  - 1238
  has: _delegates[delegator] = delegatee;
  says: the delegation records the delegate and moves the delegator's balance as its voting weight
  for:
  - what
- id: no1271
  bytecode: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy bytes-magic isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy32
  bytecode: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  has: 0b135d3f
  absent: true
  says: the code holds no legacy bytes32 isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: owner()(address)
  is: '0x174c4906a95040ca45bcd3f925e89a8a5348f98f'
  says: the token's owner at the block
  for:
  - admin
  - upgradeable
- id: updatecode
  source: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  file: Treats.sol
  lines:
  - 856
  - 858
  has: function updateCode(address newCode) public onlyAuthorized delegatedOnly
  says: the owner or an authorized address can set new implementation code
  for:
  - upgradeable
- id: hokkfi
  source: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  file: Treats.sol
  line: 1161
  has: '"HokkFiToken::delegateBySig: invalid signature"'
  says: the verified source names the codebase HokkFiToken
  for:
  - project
- id: implinit
  call: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  fn: initialized()(bool)
  is: false
  says: the implementation copy was never initialized; only the proxy is in use
  for:
  - notes
- id: escrow
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  is: '20553421561603473926761660'
  says: the contract holds 20,553,421.56 of its own TREATS (unpriced, so outside the tool's dollar figure)
  for:
  - whose
- id: escrowlocks
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: totalLock()(uint256)
  is: '20553421561603473926761660'
  says: the held amount equals the locked balances recorded for holders
  for:
  - whose
- id: locksrc
  source: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  file: Treats.sol
  lines:
  - 972
  - 982
  has: _locks[_holder] = _locks[_holder].add(_amount);
  says: locking moves a holder's tokens into the contract and records the lock for that holder
  for:
  - whose
- id: lockto
  call: '0xb4e1bba882e1058dc9088c69f26f832394cabc77'
  fn: lockToBlock()(uint256)
  is: '15213520'
  says: the lock window ended at block 15,213,520, long before the pinned block
  for:
  - notes
- id: unlocksrc
  source: '0x8336f590e52a0e56819f7f5582d781cd3708aab3'
  file: Treats.sol
  lines:
  - 1002
  - 1011
  has: _transfer(address(this), msg.sender, amount);
  says: a holder unlocks its own locked tokens with a direct call, no signature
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
- who: r-b4e1bba8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Treats token: live EIP-1822 proxy of the never-initialized Treats implementation 0x8336f590 (removed
    earlier as not in use); the proxy is initialized with 100,000,000 TREATS (1e26 at 18 decimals) and holds 20,553,421.56
    TREATS that equal holders'' recorded locked balances, so whose is users. delegateBySig (lines 1130-1169) recovers
    the delegator with plain ecrecover beside the direct delegate, no ERC-1271 selector in the code: a holder whose
    account takes real code loses only the signed delegation. A migration notice: PQ-19, INFORMATIONAL (the study''s
    LOW re-rated), liveness. Fix: tell holders signed delegation stops once their account takes real code and a
    direct delegate call keeps working. Refuter agreed on every part and re-proved the live signed path on chain;
    no corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: delegateBySig recovers the delegator with plain ecrecover (source lines cited), no ERC-1271 selector in the code, the direct delegate is ungated, the signed path is live at the block, and INFORMATIONAL matches the migration-notice rule."
  claims: "d9fc54fb93520c42bcd154fddbbc2ca4515b4114d00923e37438a271f35fa363"
related: []
---

## What happens

The Treats token lets a holder choose which address its voting weight counts for, by signing a message or by a direct call. The signed way sets the delegate of the address the signature recovers, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x8336f590e52a0e56819f7f5582d781cd3708aab3#code) recovers the delegator with ecrecover; no check of the signer's code stands beside it.
- [delegate](https://etherscan.io/address/0x8336f590e52a0e56819f7f5582d781cd3708aab3#code) sets the caller's own delegate without a signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 1130-1169) builds an EIP-712 digest over the domain (name, chainId, this address) and the Delegation struct (delegatee, nonce, expiry), recovers the signatory with ecrecover (line 1158), requires it non-zero (1159-1162), that the nonce equals the signer's stored count (1163-1166) and that expiry has not passed (1167), then delegates the signatory's weight (1168). delegate (lines 1117-1119) does the same for the caller with no signature. _delegate (1230-1238) records _delegates[delegator] and moves the delegator's whole balance as voting weight. Under EIP-8151 the recovery of an account that holds real code returns nothing, the non-zero require fails, and the signed path reverts; a 7702 delegation still recovers. At block 26,438,999 the proxy is initialized, its supply is 1e26 base units (18 decimals, 100,000,000 TREATS), and it holds 20,553,421.56 TREATS recorded as holders' locked balances (totalLock equals balanceOf; the contract's own lock is 0). The lock window ended at block 15,213,520, so a holder unlocks by its own call. The owner is 0x174c4906a95040ca45bcd3f925e89a8a5348f98f, itself a 129-byte proxy of 0xe6413a3597d8573c436d8a3053b8797ea6a1aa61 (not read further); the owner or an authorized address can set new implementation code (updateCode, lines 856-858). The implementation copy was never initialized and has no supply, so only this proxy is in use. The bridge port is unset, so the bridge mint path is unreachable until the owner sets one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the final isValidSignature selector (0x1626ba7e) and both legacy ones (0x20c13b0b, 0x0b135d3f) are absent from the code, and the signed function has no code-checking branch (lines 1130-1169).
- Ruled out: another signed function: ecrecover appears once in the source (line 1158); there is no permit.
- Ruled out: a fixed recovery gas amount: the recovery is a plain ecrecover call with the call's own gas (line 1158); no gas constant stands beside it.
- Ruled out: an unused address: the proxy is initialized and holds 20,553,421.56 TREATS recorded as holders' locked balances; the implementation copy was never initialized and has no supply, so only the proxy is in use.
- Ruled out: a replay or trace lead: the dossier lists none for this row (its scan and use sections are empty).
- Ruled out: who reads these voting weights: the dossier lists no dependents (no address holds this token's address as a constant or calls it), so whether a governance contract reads the checkpoints was not established; the notice stands on the token's own delegation paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
