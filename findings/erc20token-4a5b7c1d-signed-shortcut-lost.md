---
id: erc20token-4a5b7c1d-signed-shortcut-lost
format: 2
title: ZOUK holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x2d878f23a4049b3360ec479d8be1479d711fc41d#code
  proxy_of: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002d878f23a4049b3360ec479d8be1479d711fc41d'
  says: the proxy's EIP-1967 implementation slot holds the ERC20Token implementation
  for:
  - evidence-3
- id: proxy-code
  code: '0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23'
  is: contract
  bytes: 170
  says: the proxy address holds the 170-byte ERC1967 proxy code
  for:
  - notes
- id: permit-sel
  selector: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code has the permit selector
  for:
  - action
  - what
- id: approve-sel
  selector: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  fn: approve(address,uint256)
  says: the implementation's runtime code has the approve selector
  for:
  - action
  - evidence-2
  - what
- id: permit-src
  source: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover-src
  source: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-src
  source: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - what
- id: approve-owner
  source: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: address owner = _msgSender();
  says: approve takes the caller as the allowance owner
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-src
  source: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-src
  source: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is treated as an invalid signature and reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2d878f23a4049b3360ec479d8be1479d711fc41d'
  has: 20c13b0b
  absent: true
  says: the implementation's runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: name-call
  call: '0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23'
  fn: name()(string)
  is: ZOUK
  says: the token's name is ZOUK, which only initialization sets
  for:
  - evidence-3
  - what
- id: symbol-call
  call: '0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23'
  fn: symbol()(string)
  is: ZOUK
  says: the token's symbol is ZOUK
  for:
  - evidence-3
  - what
- id: paused-call
  call: '0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: supply-call
  call: '0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23'
  fn: totalSupply()(uint256)
  is: 900000000
  says: the token's total supply is 900,000,000 base units at the block
  for:
  - evidence-3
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
- who: r-4a5b7c1d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZOUK ERC20Token proxy at 0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23 (EIP-1967 implementation
    0x2d878f23a4049b3360ec479d8be1479d711fc41d) has an EIP-2612 permit recovered with ECDSA and required to equal
    the holder, with no ERC-1271 selector, beside a direct approve call. A holder whose account takes real code
    loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness). The proxy is initialized, unpaused, name/symbol
    ZOUK with 900,000,000 base units supply at the block; it is upgradeable. Refuter agreed with no objection; no
    corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires signer == holder, approve is the direct path, no ERC-1271 selector exists, and the proxy is initialized, unpaused with supply; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "81724256801c80c7668b3d4656288fce55056a9b3afc7df36f9c8fa212593843"
related: []
---

## What happens

The ZOUK token lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is initialized, has a supply, and is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x2d878f23a4049b3360ec479d8be1479d711fc41d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2d878f23a4049b3360ec479d8be1479d711fc41d#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x4a5b7c1d72c7de7c6746d5bbd6fc0667e0224d23#code) is initialized and not paused, with a supply outstanding.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol 49-72) checks the deadline, consumes the owner's nonce, builds the EIP-712 digest and recovers the signer with ECDSA.recover (line 66); the recovered address must equal the owner (line 67) before _approve sets the allowance (line 71). ECDSA.tryRecover calls the ecrecover precompile (ECDSA.sol line 148) and treats a zero result as an invalid signature (lines 149-151), so recover reverts with ECDSAInvalidSignature (lines 172-173) when the precompile returns empty. approve (ERC20Upgradeable.sol 150-154) sets the caller's own allowance from _msgSender() with no signature. Nothing on either path asks the owner's account: neither ERC-1271 isValidSignature selector is in the implementation's runtime code. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. This address is the EIP-1967 proxy of implementation 0x2d878f23a4049b3360ec479d8be1479d711fc41d; its state is initialized (name and symbol ZOUK, supply 900,000,000 base units) and not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: permit calls ECDSA.recover directly and neither isValidSignature selector is in the implementation's runtime code.
- Ruled out: another signed function left out of this card: no other function in the verified source recovers a signature; multicall and the role functions take no signature.
- Ruled out: a stored or fixed signer key: permit compares the recovered address with the owner named in the call, and the implementation has no signer-setting function.
- Ruled out: a fixed gas amount: the recovery is a Solidity call that forwards the remaining gas, and the dossier lists no replay or scan lead for this address.
- Ruled out: a signature another party already holds and the contract checks later: permit is checked in the same call that uses it, so this stays a migration notice.
- Ruled out: not-affected because unused or dormant: the proxy holds the token state at the block (name and symbol ZOUK, supply 900,000,000 base units) and is not paused.
- Ruled out: other copies or proxies: the dossier lists no copies; this address is the EIP-1967 proxy of implementation 0x2d878f23a4049b3360ec479d8be1479d711fc41d, where the code and state live.
- Ruled out: what the address holds: the scaffold reads 0 ETH and no priced tokens; the notice concerns allowances holders set, not funds held here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
