---
id: supertoken-4f228bf9-signed-shortcut-lost
format: 2
title: DAIx holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f228bf911ed67730e4b51b1f82ac291b49053ee'
  name: SuperToken
  code: verified
  code_url: https://etherscan.io/address/0xdbd0cf7716508818b78d76d05c65aeb01ee7be07#code
  proxy_of: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  copies: 18
  family: bac01697e16b55ac72d626d288253761
value:
  usd: 2978
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x4f228bf911ed67730e4b51b1f82ac291b49053ee'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dbd0cf7716508818b78d76d05c65aeb01ee7be07'
  says: this proxy runs the same implementation as the parent card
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
- id: permit-body
  source: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  file: project:/contracts/superfluid/SuperToken.sol
  line: 270
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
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
  - what
- id: approve-body
  source: '0xdbd0cf7716508818b78d76d05c65aeb01ee7be07'
  file: project:/contracts/superfluid/SuperToken.sol
  line: 680
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0x4f228bf911ed67730e4b51b1f82ac291b49053ee'
  fn: symbol()(string)
  is: DAIx
  says: the token's symbol is DAIx
  for:
  - what
- id: supply
  call: '0x4f228bf911ed67730e4b51b1f82ac291b49053ee'
  fn: totalSupply()(uint256)
  is: '2979413608406986171752'
  says: the token has this supply at the pinned block
  for:
  - what
- id: supply-before
  call: '0x4f228bf911ed67730e4b51b1f82ac291b49053ee'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '3048213777421580611323'
  says: the supply was different at block 26,000,000, so the token moved since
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (SuperToken.sol:305-306), no isValidSignature selector, direct approve at line 680; supply changed so in use."
  claims: "fb33ac0d37fa8f40dd987672210dddbd87b8c3d898903296f83bb13bcb4f7834"
related: []
---

## What happens

The DAIx token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply changed between blocks 26,000,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0xdbd0cf7716508818b78d76d05c65aeb01ee7be07#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xdbd0cf7716508818b78d76d05c65aeb01ee7be07#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (project:/contracts/superfluid/SuperToken.sol, line 270) recovers the signer on line 305 with OpenZeppelin ECDSA (v5.1.0) and requires it to equal the holder (line 306) before setting the allowance. approve (line 680) sets the caller's own allowance. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation code.
- Ruled out: an unused copy: totalSupply() differs between block 26,000,000 and the pinned block, so this address is in use. Its name (Super Dai Stablecoin, DAIx) and supply differ from the parent's ETHx.
- Ruled out: no EIP-1967 admin or owner was read for this proxy, so who can upgrade it is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
