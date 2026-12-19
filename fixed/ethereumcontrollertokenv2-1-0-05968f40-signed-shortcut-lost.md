---
id: ethereumcontrollertokenv2-1-0-05968f40-signed-shortcut-lost
format: 2
title: Token holders lose signed permit approvals once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05968f40939fdc016ad58f82cd08da884825ad55'
  name: EthereumControllerTokenV2_1_0
  code: verified
  code_url: https://etherscan.io/address/0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35#code
  proxy_of: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  copies: 4
  family: f27987e2a8437dc310ebc47a5fddf436
  upgradeable: 'yes'
  admin: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-sel
  selector: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - evidence-2
  - what
- id: approve-sel
  selector: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  fn: approve(address,uint256)
  says: the implementation has approve
  for:
  - action
  - justification
  - what
- id: no-pause
  selector: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  fn: paused()
  absent: true
  says: the implementation has no pause flag
  for:
  - evidence-2
- id: supply
  call: '0x05968f40939fdc016ad58f82cd08da884825ad55'
  fn: totalSupply()(uint256)
  is: '1969000000000000000000'
  says: 1,969 tokens (18 decimals) are in supply through the proxy at the block
  for:
  - evidence-2
- id: decimals-src
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 103
  - 104
  has: return 18;
  says: the token has 18 decimals
  for:
  - evidence-2
- id: permit-recover
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 68
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigcheck
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 23
  - 26
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: burn and recover fall back to asking the holder through ERC-1271
  for:
  - notes
- id: upgrade
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: src/Token.sol
  lines:
  - 65
  - 67
  has: ) internal override onlyOwner {}
  says: only the owner can upgrade the implementation
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-05968f40, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running EthereumControllerTokenV2_1_0 (1,969 supply): permit checked by ECDSA only, approve
    the twin, no pause; the owner can upgrade. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness;
    no project. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and must equal the owner (66-68), approve direct; no paused() selector; another address has its own card"
  claims: "6aca807a571c1bfefb7167697cc7c716fd8bec6075ed3474295ea07f735f17be"
related: []
---

## What happens

This token's permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. That holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x05968f40939fdc016ad58f82cd08da884825ad55#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve needs no signature.
- The [token](https://etherscan.io/address/0x05968f40939fdc016ad58f82cd08da884825ad55#readContract) has 1,969 tokens in supply and its code has no pause, so permit is live.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of EthereumControllerTokenV2_1_0. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals the owner named in the call (lines 67-68), then sets the allowance. No ERC-1271 branch is on this path. approve (ERC20Upgradeable.sol, lines 155-157) sets the caller's own allowance with no signature. The implementation has no paused() function; permit's only guards are the per-signature deadline and the per-owner nonce, so the path is live at the block. The owner can upgrade the implementation (Token.sol, lines 65-67).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for permit: ERC20PermitUpgradeable lines 49-72 recover with ECDSA only.
- Ruled out: burn and recover (Token.sol) check the holder with SignatureChecker, which tries ECDSA and then asks the holder through ERC-1271 (SignatureChecker.sol, lines 23-26); only system accounts call them. Not this issue.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: this address being an unused implementation: it is the proxy, and 1,969 tokens are in supply through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
