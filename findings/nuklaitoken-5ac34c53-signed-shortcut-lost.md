---
id: nuklaitoken-5ac34c53-signed-shortcut-lost
format: 2
title: NAI holders whose accounts take real code lose permit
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
  address: '0x5ac34c53a04b9aaa0bf047e7291fb4e8a48f2a18'
  name: NuklaiToken
  code: verified
  code_url: https://etherscan.io/address/0x27875488b3ba2dc54d8b2747a199e1773ceb826c#code
  proxy_of: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x97c8cc4d5be164aadaff1429e4f0e56defafb7cd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x5ac34c53a04b9aaa0bf047e7291fb4e8a48f2a18'
  fn: name()(string)
  is: Nuklai Token
  says: the token's name at this address is Nuklai Token
  for:
  - what
- id: symbol
  call: '0x5ac34c53a04b9aaa0bf047e7291fb4e8a48f2a18'
  fn: symbol()(string)
  is: NAI
  says: the token's symbol at this address is NAI
  for:
  - what
- id: supply
  call: '0x5ac34c53a04b9aaa0bf047e7291fb4e8a48f2a18'
  fn: totalSupply()(uint256)
  is: '1327702478931479038949239333'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 56
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover builtin, which forwards all gas
  for:
  - evidence-1
- id: match
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x27875488b3ba2dc54d8b2747a199e1773ceb826c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5ac34c53, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Second Nuklai (NAI) proxy, supply about 1.33e27, not paused: ECDSA-only permit, no ERC-1271; approve
    stays open. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSAUpgradeable.recover and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-72), no 1271 selector; approve (ERC20Upgradeable.sol:141-143) remains"
  claims: "8387c60affd5aa3596972c1a3725ba5b52b6b505d38002b1acbd3ce3852cc8d8"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: permit recovers the holder's ECDSA only (signer == owner), no ERC-1271 selector, and approve sets the caller's allowance directly"
  claims: "8387c60affd5aa3596972c1a3725ba5b52b6b505d38002b1acbd3ce3852cc8d8"
related: []
---

## What happens

The Nuklai token (NAI) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x27875488b3ba2dc54d8b2747a199e1773ceb826c#code) recovers the signer with ecrecover and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x27875488b3ba2dc54d8b2747a199e1773ceb826c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation is NuklaiToken (0x27875488). permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer through ECDSAUpgradeable.recover (line 71), which calls ecrecover with all the gas (ECDSAUpgradeable.sol, line 152), and requires the result to equal the holder (line 72) before setting the allowance. approve (ERC20Upgradeable.sol, lines 141-145) and increaseAllowance set the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so such a holder's permits are refused; an EIP-7702 delegated account still recovers. The token is in use at this address: supply about 1.33e27 base units, not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function: the only recovery in the source is ECDSAUpgradeable.recover, called by permit; NuklaiToken.sol itself recovers nothing.
- Ruled out: an unused address: totalSupply() through this proxy is 1,327,702,478,931,479,038,949,239,333 base units and paused() is false at the block.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: other proxies of the same implementation: none is in the dossier's copies; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
