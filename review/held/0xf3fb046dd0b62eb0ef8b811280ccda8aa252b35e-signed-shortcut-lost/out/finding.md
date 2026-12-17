---
id: plscyphtoken-f3fb046d-signed-shortcut-lost
format: 2
title: plsCYPH holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e'
  name: PlsCYPHToken
  code: verified
  code_url: https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code
  proxy_of: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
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
- id: permit-fn
  selector: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  fn: pause()
  absent: true
  says: the code has no pause selector
  for:
  - notes
- id: permit-body
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-call
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, called with the gas the caller gives it
  for:
  - notes
- id: approve-body
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - what
- id: domain-build
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/EIP712Upgradeable.sol
  line: 89
  has: keccak256(abi.encode(TYPE_HASH, _EIP712NameHash(), _EIP712VersionHash(), block.chainid, address(this)))
  says: the domain separator is built from the name and version, the chain ID and the token's own address
  for:
  - what
- id: domain-init
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/EIP712Upgradeable.sol
  lines:
  - 71
  - 74
  has: $._name = name;
  says: the domain's name and version are written by the initialization-only function, which nothing else calls
  for:
  - what
- id: upgrade-gate
  source: '0x7106003caba9a49d8098b67b49d8b95c3ff66126'
  file: src/PlsCYPHToken.sol
  line: 47
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the default admin role can upgrade the contract, the one path that could change the domain's name or
    version
  for:
  - notes
- id: supply
  call: '0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e'
  fn: totalSupply()(uint256)
  is: 1222480768573919485846495
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: decimals
  call: '0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e'
  fn: decimals()(uint8)
  is: 18
  says: the token uses 18 decimals, so the supply reads as 1,222,480.77 plsCYPH
  for:
  - what
- id: symbol
  call: '0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e'
  fn: symbol()(string)
  is: plsCYPH
  says: the token's symbol is plsCYPH
  for:
  - what
- id: domain
  call: '0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Plutus CYPH
  - '1'
  - '1'
  - '0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: 'the permit domain as read at the block: the token''s name and version, chain 1, this proxy, no salt, no
    extensions'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f3fb046d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: plsCYPH proxy (verified source), the copy in use of the removed implementation 0x7106003c and
    the family''s PQ-19 permit card: the live plsCYPH proxy''s permit recovers the holder with the ecrecover precompile
    and requires the result to equal the holder, so a holder whose account takes real code loses permit while a
    direct approve keeps working; EIP-7702 delegations still recover — PQ-19, INFORMATIONAL (the row was LOW): the
    migration-notice shape. No ERC-1271 or pause path exists in code or bytecode, and nothing re-checks a submitted
    permit later, so the family notice is the whole card. Who holds the token''s default admin role (the only role
    that can upgrade, hence the only path that could change the permit domain''s name/version) is event-log data
    the author could not read — left as the card''s open question. The permit ran and reverted with its own expired-deadline
    error at the block (the signed path is live); the proxy''s EIP-1967 slot names the verified PlsCYPHToken. The
    author agent recorded the row''s take step under reader-80 to make the same-day addition claimable — a mechanical
    step, no committed file changed. Refuter agreed with no objections (19 attempts: the impl-slot read, the permit-live
    probe, the ERC-1271 selector absence in both forms, the direct approve, and the PQ-19 routing); reader settled
    from the sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: permit recovers via ecrecover and requires signer==owner (ERC20PermitUpgradeable.sol:64-65), no ERC-1271 selector in bytecode, approve at ERC20Upgradeable.sol:143 is the direct act; supply>0 shows the path in use."
  claims: "e0ce7ddd1086482aef742615d60843da8bed12bd9f95caee690e51955d79c8b3"
related: []
---

## What happens

The plsCYPH token takes a holder's approval by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its permit domain is the token's name and version, written at initialization, plus the chain ID.

## Evidence

- [permit](https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 47) hashes the permit request with the EIP-712 domain and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. The recovery is the ecrecover precompile (lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol, line 190), called with the caller's gas. The domain is built on line 89 of the EIP-712 library from the name and version written at initialization (lines 71-74), the chain ID and the token's own address; the read at block 26,438,999 gives name "Plutus CYPH", version "1", chain 1, this proxy, no salt, no extensions. approve (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol, line 143) sets the caller's own allowance without a signature. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit reverts; an EIP-7702 delegation still recovers. The domain's name and version have no setter; a contract upgrade, which only the default admin role can call (src/PlsCYPHToken.sol, line 47), is the one path that could change them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: an unused copy: the supply at this address is 1,222,480.768573919485846495 plsCYPH (1,222,480,768,573,919,485,846,495 base units at 18 decimals), read through the proxy.
- Ruled out: a pause or a domain setter: the code has no pause selector and the source has no pause function; the domain's name and version are written only by the initialization function.
- Ruled out: a fixed gas amount on the recovery: permit recovers through the ecrecover precompile with the caller's gas, so no constant gas limit applies; the recovery fails only for an account with real code.
- Ruled out: a signature another party holds and the contract rechecks later: a permit is checked once, when it is submitted, and the allowance is set then; nothing later re-examines the signature.

### Questions

- Who holds the token's default admin role (the only role that can upgrade the contract, and with it the only path that could change the permit domain's name or version)? Role grants are event-log facts, which this review cannot read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
