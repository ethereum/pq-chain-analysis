---
id: usdttablecoin-33f7c9d5-signed-shortcut-lost
format: 2
title: 'Tether-named USDT token: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Only permits of holders who move to real code stop; approve still works and the admin holds the whole
  supply.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  name: USDTtableCoin
  code: verified
  code_url: https://etherscan.io/address/0x33f7c9d580f126766d748eb24cb2704dcababea1#code
  copies: 2
  family: c9b5f01ce56c12904974583fb764063a
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders by calling approve, not by permit, once the admin account takes real code, and tell any
  holders the same.
evidence_level: source
checks:
- id: name
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: name()(string)
  is: Tether
  says: the token's name is Tether
  for:
  - what
- id: symbol
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - what
- id: permit-recover
  source: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner named in the call, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-zero
  source: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: ECDSA calls ecrecover with all gas and treats a zero recovery as an invalid signature, which recover reverts
    on
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - what
- id: ctor-mint
  source: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  file: marketUSDS.sol
  lines:
  - 57
  - 63
  has: _mint(admin, INITIAL_SUPPLY);
  says: the constructor grants every role to the admin and mints the initial supply to it
  for:
  - evidence-2
- id: supply
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: totalSupply()(uint256)
  is: '99761403383800000'
  says: 99,761,403,383.8 USDT (6 decimals) exist
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: admin-balance
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9C6EDB641D3DEbb00e21d5dDc0cE1CCA58B8F34D'
  is: '99761403383800000'
  says: the admin holds the whole supply
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: default-admin
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9C6EDB641D3DEbb00e21d5dDc0cE1CCA58B8F34D'
  is: 'true'
  says: 0x9C6EDB64... holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - what
  - whose
- id: minter
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9C6EDB641D3DEbb00e21d5dDc0cE1CCA58B8F34D'
  is: 'true'
  says: 0x9C6EDB64... holds MINTER_ROLE
  for:
  - notes
- id: pauser
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x9C6EDB641D3DEbb00e21d5dDc0cE1CCA58B8F34D'
  is: 'true'
  says: 0x9C6EDB64... holds PAUSER_ROLE
  for:
  - notes
- id: blacklister
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x98db8a220cd0f09badce9f22d0ba7e93edb3d404448cc3560d391ab096ad16e9'
  - '0x9C6EDB641D3DEbb00e21d5dDc0cE1CCA58B8F34D'
  is: 'true'
  says: 0x9C6EDB64... holds BLACKLISTER_ROLE
  for:
  - notes
- id: admin-code
  code: '0x9c6edb641d3debb00e21d5ddc0ce1cca58b8f34d'
  is: empty
  says: the admin is an account with no code
  for:
  - action
  - what
- id: admin-permit-nonce
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: nonces(address)(uint256)
  args:
  - '0x9C6EDB641D3DEbb00e21d5dDc0cE1CCA58B8F34D'
  is: '0'
  says: no permit of the admin has been accepted
  for:
  - notes
- id: not-paused
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: self-balance
  call: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  is: '0'
  says: the contract holds none of its own token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: born-before
  code: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  at: 23610881
  is: empty
  says: no code at this address at block 23,610,881
  for:
  - evidence-2
- id: born
  code: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  at: 23610882
  is: contract
  says: the token's code appears at block 23,610,882
  for:
  - evidence-2
- id: deploy-tx
  tx: '0x78ead841093ddc00a628d8480f5526cb1d56dd5846bd55e32ee8b4b2b527827c'
  ok: true
  says: the transaction that deployed the token succeeded
  for:
  - evidence-2
- id: mint-log
  logs: '0x33f7c9d580f126766d748eb24cb2704dcababea1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000009c6edb641d3debb00e21d5ddc0ce1cca58b8f34d'
  from: 23610882
  to: 23610882
  count: 1
  has: 01626c77c2fc60c0
  says: at block 23,610,882 the token minted 99,761,403,383.8 USDT to the admin
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-33f7c9d5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDTtableCoin (name Tether, symbol USDT) at 0x33f7c9d5, standalone OZ 5.4 ERC20Permit + AccessControl
    token, not upgradeable. permit recovers the signer with ECDSA.recover and requires it to equal owner; zero recovery
    reverts; no ERC-1271 selector in code. approve gives the same allowance by direct call. Deployed block 23,610,882
    by 0x9c6edb64 (no code), which holds DEFAULT_ADMIN, MINTER, PAUSER and BLACKLISTER roles and all 99,761,403,383.8
    USDT supply at block 26,438,999; its permit nonce is 0. Not paused, holds no ETH. Live, operator-held. INFORMATIONAL
    PQ-19 signed-shortcut-lost: a holder that moves to real code loses permit but keeps approve; an EIP-7702 delegation
    keeps working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20Permit.sol:42-64 and ERC20.sol:120-123 establish PQ-19; pinned checks confirm the live signer, supply, roles and deployment, with no duplicate finding."
  claims: "e9100a0fb7b96af998966a022ba999be17f2a40c557ff7a0599ebc829c37334c"
related: []
---

## What happens

This token, named Tether (USDT), lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its admin, an account with no code, holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x33f7c9d580f126766d748eb24cb2704dcababea1#code) sets an allowance only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.
- [The deployment](https://etherscan.io/tx/0x78ead841093ddc00a628d8480f5526cb1d56dd5846bd55e32ee8b4b2b527827c) at block 23,610,882 minted the whole supply to the admin.

## Reviewer notes

### Mechanism

USDTtableCoin inherits OpenZeppelin 5.4 ERC20Permit, ERC20Burnable, Pausable and AccessControl. permit (ERC20Permit.sol, lines 42-65) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it equals owner, then sets the allowance. ECDSA calls ecrecover with all gas and treats a zero recovery as InvalidSignature (ECDSA.sol, lines 148-150), which recover turns into a revert (lines 160-162, 172-173). Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts for that holder. approve (ERC20.sol, lines 120-123) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. An EIP-7702 delegation still recovers. The constructor grants every role to the admin and mints the whole initial supply to it (marketUSDS.sol, lines 50-65). At block 26,438,999 the token is not paused, totalSupply is 99,761,403,383.8 USDT (6 decimals), all of it held by the admin 0x9C6EDB64..., an account with no code that holds DEFAULT_ADMIN_ROLE, MINTER_ROLE, PAUSER_ROLE and BLACKLISTER_ROLE; its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit recovers with ECDSA only (ERC20Permit.sol, lines 57-62).
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas forwarded (ECDSA.sol, line 148), and no party holds a signature the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no guard beyond its deadline, and the token is not paused at the block; pause would stop transfers, not allowances.
- Ruled out: a proxy or upgradeable code: the address runs its own code with no upgrade path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
