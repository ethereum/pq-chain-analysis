---
id: vyper-contract-81bdc3a9-signed-shortcut-lost
format: 2
title: SADF holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x81bdc3a9d788729d563291770ce0368b8e2044fe#code
  copies: 2
  family: 8af9387bb92b62239e93e72fda3204fd
  upgradeable: 'no'
  admin: '0x6eaba4b6bb659035eed45e2f6993ba9723717af8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  fn: permit(address,uint256,uint256,bytes)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  fn: approve(address,uint256)
  says: the deployed code has the approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-def
  source: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  file: Vyper_contract.vy
  line: 351
  has: 'def permit(spender: address, tokenId: uint256, deadline: uint256, sig: Bytes[65]) -> bool:'
  says: permit is defined here, taking a spender, token id, deadline and signature
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  file: Vyper_contract.vy
  line: 370
  has: 'owner: address = self.idToOwner[tokenId]'
  says: the owner permit compares against is the token's current owner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  file: Vyper_contract.vy
  line: 416
  has: assert ecrecover(message, v, r, s) == owner
  says: permit recovers the signer with ecrecover and requires it to equal the token's owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sets-approval
  source: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  file: Vyper_contract.vy
  lines:
  - 418
  - 419
  has: self.idToApprovals[tokenId] = spender
  says: permit increments the nonce and sets the approved spender in the same call
  for:
  - notes
- id: approve-body
  source: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  file: Vyper_contract.vy
  lines:
  - 328
  - 348
  has: self.idToApprovals[tokenId] = operator
  says: approve sets the approved spender directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  file: Vyper_contract.vy
  line: 345
  has: assert owner == msg.sender or (self.isApprovedForAll[owner])[msg.sender]
  says: approve accepts a call from the token's owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: gas-forward
  bytecode: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  has: 60015afa
  says: the recovery call pushes address 1 and forwards GAS, not a fixed amount
  for:
  - notes
- id: name
  call: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  fn: name()(string)
  is: SongADayFann
  says: the token's name is SongADayFann
  for:
  - what
- id: symbol
  call: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  fn: symbol()(string)
  is: SADF
  says: the token's symbol is SADF
  for:
  - what
- id: owner0
  call: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0x601729aCddB9E966822A90DE235d494647691F1d'
  says: token 0 exists and is owned
  for:
  - notes
- id: nonce0
  call: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  fn: nonces(uint256)(uint256)
  args:
  - 0
  is: '1'
  says: token 0 has moved or been permitted once
  for:
  - notes
- id: balance0
  call: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  fn: balanceOf(address)(uint256)
  args:
  - '0x601729aCddB9E966822A90DE235d494647691F1d'
  is: '1'
  says: the owner of token 0 holds one token
  for:
  - notes
- id: no-proxy
  storage: '0x81bdc3a9d788729d563291770ce0368b8e2044fe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-81bdc3a9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SongADayFann (SADF) NFT permit recovers the token owner with ecrecover (Vyper_contract.vy 416)
    and compares it with idToOwner[tokenId]; approve (328-348) sets the same approval directly without a signature.
    The card states an EIP-7702 delegation still recovers and the token is in use (token 0 owned, nonce 1); no ERC-1271
    or fixed-gas recovery. Re-rated LOW to INFORMATIONAL (PQ-19): only the signed permit stops when a holder''s
    account takes real code; approve remains. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: permit recovers the token owner with ecrecover (Vyper_contract.vy:416) and approve sets the approval directly (328-348); token 0 exists and no ERC-1271 or fixed-gas recovery is present."
  claims: "f0a0df28990ec10f861b34993586dd22b1ea25e75abf42855ac0983a90ba424c"
related: []
---

## What happens

The SongADayFann (SADF) NFT lets a token's owner approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x81bdc3a9d788729d563291770ce0368b8e2044fe#code) recovers the signer with ecrecover and requires it to equal the token's owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x81bdc3a9d788729d563291770ce0368b8e2044fe#code) sets the approved spender from the token's owner or an approved operator, without a signature.

## Reviewer notes

### Mechanism

permit (Vyper_contract.vy, lines 351-421) builds an EIP-712 digest over spender, tokenId, nonce and deadline, recovers the signer with ecrecover (line 416) and requires it to equal the token's owner (line 416), then increments the nonce and sets idToApprovals[tokenId] (lines 418-419). The source has no ERC-1271 branch and neither isValidSignature selector is in the code. approve (lines 328-348) lets the token's owner or an approved operator set idToApprovals[tokenId] (line 347) with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; a delegated account still recovers. Token 0 exists (ownerOf(0) = 0x601729aCddB9E966822A90DE235d494647691F1d) and nonces(0) is 1, so the contract is in use.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the deployed code, and permit has no such branch (lines 351-421).
- Ruled out: a fixed gas amount on the recovery: the Vyper ecrecover builtin compiles to PUSH1 0x01 GAS STATICCALL (bytecode 0x858-0x85b), and no 3,000 constant is in the code.
- Ruled out: another signed function in the source: ecrecover appears once, in permit (line 416).
- Ruled out: a signature another party relies on: permit sets the approval in the same call (lines 418-419), so nothing is checked later.
- Ruled out: an unused address: token 0 exists and is owned by 0x601729aCddB9E966822A90DE235d494647691F1d, balanceOf at that address is 1 and nonces(0) is 1.
- Ruled out: a closed or paused path: permit checks only the caller-supplied deadline and token ownership, approve has no pause or owner gate, and the address is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
