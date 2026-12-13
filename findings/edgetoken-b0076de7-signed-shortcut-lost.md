---
id: edgetoken-b0076de7-signed-shortcut-lost
format: 2
title: Edge token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0076de78dc50581770bba1d211ddc0ad4f2a241'
  name: EdgeToken
  code: verified
  code_url: https://etherscan.io/address/0x9406dd76452c172b3cc77092b42398e87dab3161#code
  proxy_of: '0x9406dd76452c172b3cc77092b42398e87dab3161'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 5
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x9406dd76452c172b3cc77092b42398e87dab3161'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9406dd76452c172b3cc77092b42398e87dab3161'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9406dd76452c172b3cc77092b42398e87dab3161'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9406dd76452c172b3cc77092b42398e87dab3161'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x9406dd76452c172b3cc77092b42398e87dab3161'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9406dd76452c172b3cc77092b42398e87dab3161'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb0076de78dc50581770bba1d211ddc0ad4f2a241'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has its full supply at this address
  for:
  - what
  - whose
- id: symbol
  call: '0xb0076de78dc50581770bba1d211ddc0ad4f2a241'
  fn: symbol()(string)
  is: EDGE
  says: the token's symbol is EDGE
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
- who: r-b0076de7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: EdgeToken permit is ECDSA-only beside a direct approve; refuter agreed'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers with ECDSA and requires signer==owner (ERC20PermitUpgradeable.sol:71-72), no 1271 selector, beside direct approve; all checks ok at block 26438999"
  claims: "93b2df03f282365f84167e9e72b0f4f18fe3f52666e7371e7ff66e2302210f5d"
related: []
---

## What happens

The Edge (EDGE) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9406dd76452c172b3cc77092b42398e87dab3161#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9406dd76452c172b3cc77092b42398e87dab3161#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation is EdgeToken (OpenZeppelin upgradeable ERC20 with ERC20Permit, AccessControl and UUPS). permit (ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71) and requires it to equal the owner (line 72) before setting the allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. approve, inherited from ERC20Upgradeable, sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the implementation's code. The UPGRADER_ROLE can replace the implementation (EdgeToken.sol, lines 66-70).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's runtime code, and permit has no such branch.
- Ruled out: an unused address: totalSupply() through this proxy is 1,000,000,000 EDGE (1e27 base units), so the token is set up and in use here.
- Ruled out: another signed function: EdgeToken adds none; permit is the only caller of ECDSA recovery in the sources.
- Ruled out: something that breaks with nobody migrating: permit forwards all gas to the recovery through Solidity's ecrecover, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
