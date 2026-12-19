---
id: liempotoken-be9cf7e1-signed-shortcut-lost
format: 2
title: LEPO holders whose accounts take real code lose permit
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
  address: '0xbe9cf7e1603dee2494bec965f345cb728485f33c'
  name: LiempoToken
  code: verified
  code_url: https://etherscan.io/address/0x23a5691937df07d40582a3cede6e07cc49e892c7#code
  proxy_of: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x29d2846aef8e4e15a166161134b414024a5fc942'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance to the spender
  for:
  - what
- id: ecrecover
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 56
  has: if (block.timestamp > deadline) {
  says: the deadline is a caller-supplied permit argument
  for:
  - notes
- id: nonce
  source: '0x23a5691937df07d40582a3cede6e07cc49e892c7'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 60
  has: _useNonce(owner)
  says: permit consumes the holder's nonce
  for:
  - notes
- id: impl-slot
  storage: '0xbe9cf7e1603dee2494bec965f345cb728485f33c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000023a5691937df07d40582a3cede6e07cc49e892c7'
  says: this address delegates to the LiempoToken implementation
  for:
  - what
- id: supply
  call: '0xbe9cf7e1603dee2494bec965f345cb728485f33c'
  fn: totalSupply()(uint256)
  is: 2100000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: decimals
  call: '0xbe9cf7e1603dee2494bec965f345cb728485f33c'
  fn: decimals()(uint8)
  is: 6
  says: the token uses 6 decimals
  for:
  - what
- id: symbol
  call: '0xbe9cf7e1603dee2494bec965f345cb728485f33c'
  fn: symbol()(string)
  is: LEPO
  says: the token's symbol is LEPO
  for:
  - what
- id: zero-balance
  call: '0xbe9cf7e1603dee2494bec965f345cb728485f33c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: no supply sits at the zero address
  for:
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
- who: r-be9cf7e1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiempoToken proxy at 0xbe9cf7e1603dee2494bec965f345cb728485f33c (EIP-1967 implementation 0x23a5691937df07d40582a3cede6e07cc49e892c7)
    has an EIP-2612 permit recovered with ECDSA and required to equal the holder, with no ERC-1271 selector, beside
    a direct approve call. A holder whose account takes real code loses only the signed path, so this is INFORMATIONAL
    PQ-19 (liveness). The token has 2,100,000,000 LEPO supply at 6 decimals; the implementation is UUPS-upgradeable
    with owner 0x29d2846aef8e4e15a166161134b414024a5fc942. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires signer == holder, approve is the direct path, no ERC-1271 selector exists, and the token has 2.1B supply at 6 decimals; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "a2695144bece4a975c411a1c119117090ff1fbec66ba1df72305e17242cb9e20"
related: []
---

## What happens

The LEPO token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The token has a supply of 2,100,000,000 at this address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x23a5691937df07d40582a3cede6e07cc49e892c7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x23a5691937df07d40582a3cede6e07cc49e892c7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code that runs at this address is the LiempoToken implementation 0x23a5691937df07d40582a3cede6e07cc49e892c7, reached through the ERC-1967 proxy. permit (node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 47) checks the deadline, consumes the holder's nonce, recovers the signer with ECDSA on line 64 and reverts unless it equals the holder (line 65); then it sets the allowance on line 69. approve (node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol, line 143) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library it calls; the EIP-712 library's mention of ECDSA.recover is a comment.
- Ruled out: a closed or dormant path: permit has no pause or admin switch; its guards are the caller-supplied deadline (line 56) and the holder's nonce (line 60), and the token is initialized and in use.
- Ruled out: a proxy-only implementation row: this row's address is the ERC-1967 proxy and its state is read through it; the token has a supply of 2,100,000,000 at this address and none at the zero address.
- Ruled out: an upgrade path that removes permit: the implementation is UUPS-upgradeable and owner() at the block is 0x29d2846aef8e4e15a166161134b414024a5fc942, an account with no code and 12 transactions; the team can change the code, and the notice applies to the code as it runs at the block.
- Ruled out: a replay or real transaction: the row has no scan, use or replay leads, so no transaction is cited and the evidence rests on the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
