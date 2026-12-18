---
id: simpletoken-b1b38554-signed-shortcut-lost
format: 2
title: Holders of this USR proxy whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1b385542b6e80f77b94393ba8342c3af699f15c'
  name: SimpleToken
  code: verified
  code_url: https://etherscan.io/address/0x35533f54740f1f1aa4179e57ba37039dfa16868b#code
  proxy_of: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0936bb3fae7f3bb15d92f060b1c06143390e8059'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xb1b385542b6e80f77b94393ba8342c3af699f15c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000035533f54740f1f1aa4179e57ba37039dfa16868b'
  says: the EIP-1967 implementation slot of this address names the SimpleToken code 0x35533f54
  for:
  - what
- id: name
  call: '0xb1b385542b6e80f77b94393ba8342c3af699f15c'
  fn: name()(string)
  is: Resolv USD
  says: the token at this address names itself Resolv USD
  for:
  - what
- id: symbol
  call: '0xb1b385542b6e80f77b94393ba8342c3af699f15c'
  fn: symbol()(string)
  is: USR
  says: the token's symbol at this address is USR
  for:
  - what
- id: supply
  call: '0xb1b385542b6e80f77b94393ba8342c3af699f15c'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address at the block
  for:
  - what
- id: permit-fn
  selector: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x35533f54740f1f1aa4179e57ba37039dfa16868b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-b1b38554b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Resolv-named USR SimpleToken proxy (implementation 0x35533f54, not the main USR), supply 0: permit
    is ECDSA only, approve stays open: PQ-19 INFORMATIONAL notice. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:66-67), no 1271 selector; approve (ERC20Upgradeable.sol:155) is the direct twin"
  claims: "81b4b20d943005f8e7da8d0857bc5d231b6a51623b8619798206bc65a78a54ff"
related: []
---

## What happens

Named Resolv USD (USR) on chain, this upgradeable token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. It has no supply at the block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x35533f54740f1f1aa4179e57ba37039dfa16868b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x35533f54740f1f1aa4179e57ba37039dfa16868b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 slot names the SimpleToken implementation 0x35533f54. permit (ERC20PermitUpgradeable.sol, line 49) builds the EIP-712 digest, recovers the signer with ECDSA on line 66 and requires it to equal the holder on line 67 before setting the allowance. approve (ERC20Upgradeable.sol, line 155) sets the caller's own allowance. Neither ERC-1271 selector is in the code. SimpleToken adds only mint and burn behind SERVICE_ROLE (lines 41-57); no other function recovers a signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. totalSupply is 0 at the block, so no holder exists yet; the mint role can create one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 49-72).
- Ruled out: another signed function: the only recovery in the source is permit's (line 66); SimpleToken adds mint and burn behind SERVICE_ROLE.
- Ruled out: an uninitialized proxy: name() is Resolv USD, symbol() is USR and defaultAdmin() is set at this address; its supply is 0.
- Ruled out: a gas or activation effect: OpenZeppelin ECDSA calls the precompile with all gas, so nothing breaks unless a holder migrates.
- Ruled out: other copies: proxy 0x46c1c168ca597b9e5423aa7081a0dce782caeaab (RLP, supply 0) runs the same implementation 0x35533f54 at the block and has no row or card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
