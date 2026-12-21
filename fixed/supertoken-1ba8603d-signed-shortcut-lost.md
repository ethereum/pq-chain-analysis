---
id: supertoken-1ba8603d-signed-shortcut-lost
format: 2
title: USDCx holders whose accounts take real code lose permit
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
  address: '0x1ba8603da702602a8657980e825a6daa03dee93a'
  name: SuperToken
  code: verified
  code_url: https://etherscan.io/address/0xdbd0cf7716508818b78d76d05c65aeb01ee7be07#code
  proxy_of: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  copies: 18
  family: bac01697e16b55ac72d626d288253761
  upgradeable: 'yes'
  admin: '0x06a858185b3b2abb246128bb9415d57e5c09aeb6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x1ba8603da702602a8657980e825a6daa03dee93a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dbd0cf7716508818b78d76d05c65aeb01ee7be07'
  says: the EIP-1967 slot points this address to the implementation that the checks read
  for:
  - notes
- id: no-1271
  bytecode: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  file: project:/contracts/superfluid/SuperToken.sol
  line: 680
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: recover
  source: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  file: project:/contracts/superfluid/SuperToken.sol
  line: 305
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  file: project:/contracts/superfluid/SuperToken.sol
  line: 306
  has: if (signer != owner) revert SUPER_TOKEN_PERMIT_INVALID_SIGNER(signer, owner);
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x1ba8603da702602a8657980e825a6daa03dee93a'
  fn: totalSupply()(uint256)
  is: 799359596359000000000000
  says: the token has a supply at this address
  for:
  - what
- id: supply-earlier
  call: '0x1ba8603da702602a8657980e825a6daa03dee93a'
  fn: totalSupply()(uint256)
  is: 1009641029530000000000000
  at: 26000000
  says: the supply was different at block 26,000,000, so the token moves
  for:
  - notes
- id: symbol
  call: '0x1ba8603da702602a8657980e825a6daa03dee93a'
  fn: symbol()(string)
  is: USDCx
  says: the token's symbol is USDCx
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer==owner (SuperToken.sol:305-306), no isValidSignature in source or code, direct approve at line 680 remains (PQ-19)."
  claims: "9378b8b9d38f314dd11f800e105d8d134742e3dd51c17fc0cb5b0fbd382cef94"
related: []
---

## What happens

The USDCx token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdbd0cf7716508818b78d76d05c65aeb01ee7be07#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xdbd0cf7716508818b78d76d05c65aeb01ee7be07#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy (slot names implementation 0xdbd0cf77...) of the SuperToken code. permit (SuperToken.sol line 270) recovers the signer on line 305 and requires it to equal the holder (line 306) before setting the allowance. approve (line 680) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation, and permit has no such branch.
- Ruled out: an unused copy: totalSupply() differs between blocks 26,000,000 and 26,438,999, so the token moves here.
- Ruled out: this address is USDCx; the parent card's contract is ETHx, a different token on the same code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
