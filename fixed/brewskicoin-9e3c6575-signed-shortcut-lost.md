---
id: brewskicoin-9e3c6575-signed-shortcut-lost
format: 2
title: BREWSKI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e3c6575f674bdee85731d23259971aa6dda7b9b'
  name: BREWSKICoin
  code: verified
  code_url: https://etherscan.io/address/0x16d285342e32430709d59024688d2432f93474bf#code
  proxy_of: '0x16d285342e32430709d59024688d2432f93474bf'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7c49dce58ab2ccb2103bdfc5db4ad5d3287661cb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x9e3c6575f674bdee85731d23259971aa6dda7b9b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x16d285342e32430709d59024688d2432f93474bf'
  says: the proxy runs the BREWSKICoin implementation
  for:
  - what
- id: symbol
  call: '0x9e3c6575f674bdee85731d23259971aa6dda7b9b'
  fn: symbol()(string)
  is: BREWSKI
  says: the token's symbol is BREWSKI
  for:
  - what
- id: supply
  call: '0x9e3c6575f674bdee85731d23259971aa6dda7b9b'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x16d285342e32430709d59024688d2432f93474bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x16d285342e32430709d59024688d2432f93474bf'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x16d285342e32430709d59024688d2432f93474bf'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x16d285342e32430709d59024688d2432f93474bf'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x16d285342e32430709d59024688d2432f93474bf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x16d285342e32430709d59024688d2432f93474bf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x16d285342e32430709d59024688d2432f93474bf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets an allowance over the holder's own tokens
  for:
  - whose
- id: approve-body
  source: '0x16d285342e32430709d59024688d2432f93474bf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9e3c6575, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the BREWSKI proxy (verified implementation 0x16d2...74bf)
    accepts permit only on an ECDSA signature recovering to the holder, with no ERC-1271 path; approve works directly
    and is not paused. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8fa8e30bc206209ccd80d9edd53cecc5a189dde4fa8783df29a3fcafc2c0294f"
related: []
---

## What happens

The BREWSKI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x16d285342e32430709d59024688d2432f93474bf#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x16d285342e32430709d59024688d2432f93474bf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot holds 0x16d2…74bf (BREWSKICoin, OpenZeppelin upgradeable ERC20 with permit). permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71), which calls the ecrecover precompile, and requires the recovered address to equal the owner (line 72) before _approve. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The proxy's admin slot holds a ProxyAdmin, and the implementation is UUPS behind UPGRADER_ROLE, so the team can upgrade it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation code, and permit has no such branch.
- Ruled out: an unused address: totalSupply() at this proxy is 1,000,000,000 BREWSKI (1e27 base units) and paused() is false at the block; the implementation itself is locked by _disableInitializers in its constructor and is not judged here.
- Ruled out: another signed function: the token source defines no signature check other than permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
