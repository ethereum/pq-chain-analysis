---
id: wspctrethereumv2-3afa0c54-signed-shortcut-lost
format: 2
title: wSPCTR holders whose accounts take real code lose permit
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
  address: '0x3afa0c546c094f03cfe577ee2c21b3e728f08ec4'
  name: WSpctrEthereumV2
  code: verified
  code_url: https://etherscan.io/address/0x15b13162f3ffc38df5c2effb3aeed20df2f854bb#code
  proxy_of: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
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
  selector: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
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
  source: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x15b13162f3ffc38df5c2effb3aeed20df2f854bb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 152
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3afa0c546c094f03cfe577ee2c21b3e728f08ec4'
  fn: totalSupply()(uint256)
  is: '1999978991232078597782340233'
  says: the token has a supply at this address
  for:
  - what
- id: name
  call: '0x3afa0c546c094f03cfe577ee2c21b3e728f08ec4'
  fn: name()(string)
  is: Wrapped Specter Coin
  says: the token's name is Wrapped Specter Coin
  for:
  - what
- id: unpaused
  call: '0x3afa0c546c094f03cfe577ee2c21b3e728f08ec4'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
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
- who: r-3afa0c54, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped Specter Coin (wSPCTR) proxy in use: permit recovers the holder with ECDSA only, no ERC-1271;
    approve by direct call still works and the token is not paused. PQ-19 migration notice, INFORMATIONAL. whose
    left empty. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; ECDSA-only permit with a direct approve, a PQ-19 migration notice at INFORMATIONAL."
  claims: "d9a05638418d1286990363ffc9dbab63a8f46b419b39fabf5f915fac749775b2"
related: []
---

## What happens

The Wrapped Specter Coin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x15b13162f3ffc38df5c2effb3aeed20df2f854bb#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x15b13162f3ffc38df5c2effb3aeed20df2f854bb#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running WSpctrEthereumV2, an ERC20 with ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA (line 66) and requires it to equal the holder (line 67) before setting the allowance. approve (ERC20Upgradeable.sol, lines 150-154) sets the caller's own allowance. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The contract is not paused at the block, and the token has a supply of about 2 billion tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: the token's own source (WSpctrEthereumV2, UpgradeableBase) recovers no signature; only permit does.
- Ruled out: an unused address: totalSupply() at this proxy is 1,999,978,991,232,078,597,782,340,233 base units and paused() is false.
- Ruled out: a rated issue: permit forwards all gas to the recovery through the library and no signature is rechecked later; a holder that does not migrate keeps permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
