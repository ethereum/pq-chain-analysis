---
id: usdt-080653d0-signed-shortcut-lost
format: 2
title: USDT-named token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x080653d09792d926968136448b63bbd06a24436f'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0x080653d09792d926968136448b63bbd06a24436f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90da4792253368535bdbc1b3fd0c83c8d4e4c98f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: name()(string)
  is: USDT
  says: the token's on-chain name is USDT
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: symbol()(string)
  is: USDT
  says: the token's on-chain symbol is USDT
  for:
  - evidence-3
  - what
- id: decimals
  call: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: decimals()(uint8)
  is: 3
  says: the token has 3 decimals
  for:
  - what
- id: supply
  call: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: totalSupply()(uint256)
  is: 50000000000000
  says: the token has 50,000,000,000 USDT in supply at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: owner()(address)
  is: '0x90da4792253368535bdbc1b3fd0c83c8d4e4c98f'
  says: the owner is 0x90da4792253368535bdbc1b3fd0c83c8d4e4c98f
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x90da4792253368535bdbc1b3fd0c83c8d4e4c98f'
  is: empty
  says: the owner account has no code
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90da4792253368535bdbc1b3fd0c83c8d4e4c98f'
  is: 49999485000000
  says: the owner holds 49,999,485,000 USDT at the block
  for:
  - evidence-3
  - what
- id: code
  code: '0x080653d09792d926968136448b63bbd06a24436f'
  is: contract
  bytes: 9699
  says: this address runs its own 9,699-byte token code
  for:
  - notes
- id: impl-slot
  storage: '0x080653d09792d926968136448b63bbd06a24436f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: admin-slot
  storage: '0x080653d09792d926968136448b63bbd06a24436f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: permit-fn
  selector: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ERC20Permit.sol
  line: 44
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: on a matching signature permit sets the holder's allowance
  for:
  - what
- id: ecrecover
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly
  for:
  - what
- id: empty-recovery
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: an empty recovery answer is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes the call revert
  for:
  - what
- id: approve-body
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-write
  source: '0x080653d09792d926968136448b63bbd06a24436f'
  file: ERC20.sol
  line: 291
  has: _allowances[owner][spender] = value;
  says: approve writes the allowance for the caller and spender
  for:
  - evidence-2
- id: approve-call
  call: '0x080653d09792d926968136448b63bbd06a24436f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a direct approve call succeeds at the block
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x080653d09792d926968136448b63bbd06a24436f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x080653d09792d926968136448b63bbd06a24436f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a delegation still recovers
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-080653d0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: USDT-named 20lab token permit uses ECDSA.recover against holder with
    no ERC-1271, direct approve stays open; supply 50,000,000,000 with owner (no code) holding 49,999,485,000; not
    a proxy'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSA.recover against holder with no ERC-1271 selector, approve is direct; 50B supply with no-code owner holding 49,999,485,000; not a proxy."
  claims: "981481d5266e2a5b6da878037524fb260adcc71f745c3cfecf2b6d2850a9a190"
related: []
---

## What happens

The token named USDT lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. It has 50,000,000,000 USDT in supply, and its owner, an account with no code, holds 49,999,485,000.

## Evidence

- [permit](https://etherscan.io/address/0x080653d09792d926968136448b63bbd06a24436f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x080653d09792d926968136448b63bbd06a24436f#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x080653d09792d926968136448b63bbd06a24436f#readContract) has 50,000,000,000 USDT in supply, and its owner, an account with no code, holds 49,999,485,000.

## Reviewer notes

### Mechanism

The token USDT inherits OpenZeppelin v5 ERC20Permit and does not override permit or approve. permit (ERC20Permit.sol, lines 44-67) checks the deadline, hashes the EIP-712 permit with the holder's next nonce (line 57), recovers the signer with ECDSA.recover (line 61), reverts unless the signer equals the owner argument (lines 62-64), and sets that holder's allowance (line 66). ECDSA.recover calls the ecrecover precompile directly (ECDSA.sol line 142), with no fixed gas amount; an empty result is an invalid signature (lines 143-145) and reverts (line 167). There is no ERC-1271 branch: neither isValidSignature selector is in the runtime code. approve (ERC20.sol, lines 132-136) sets the caller's own allowance through _approve (line 291) with no signature. At block 26,438,999 the token has 50,000,000,000 USDT (3 decimals) in supply; its owner, an account with no code, holds 49,999,485,000. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. No other function in the source recovers a signature; recoverToken and recoverForeignERC20 are owner-only token withdrawals.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode, and permit (ERC20Permit.sol lines 44-67) calls no account.
- Ruled out: another signed function: the only signature recovery in the verified source is ECDSA.recover called by permit (ERC20Permit.sol line 61); recoverToken and recoverForeignERC20 are owner-only token withdrawals, and approve, transfer and transferFrom take no signature.
- Ruled out: a fixed gas amount or a rated issue: ECDSA.recover calls the ecrecover precompile directly (ECDSA.sol line 142) with no set gas amount, and permit checks the signature in the same call that sets the allowance.
- Ruled out: an unused implementation: this address is a direct token deployment, not a proxy (EIP-1967 implementation and admin slots are empty); its constructor minted the supply and the owner holds 49,999,485,000 of 50,000,000,000 USDT at the block, and approve succeeds at the block.
- Ruled out: a closed path: permit's guards are only the caller's deadline (ERC20Permit.sol lines 53-55) and the signature match (lines 62-64); it reads no supply, pause or owner state, and the token has no pause function.
- Ruled out: a funds-locking impact: the same act stays open by a direct approve call from the holder (checked at the block), and an EIP-7702 delegation keeps the signed path working.
- Ruled out: the name: the verified source and the on-chain name and symbol are USDT; the title calls it the USDT-named token so it is not read as the other USDT token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
