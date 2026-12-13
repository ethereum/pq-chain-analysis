---
id: binitokenv2-5a76a283-signed-shortcut-lost
format: 2
title: BINI holders whose accounts take real code lose permit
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
  address: '0x5a76a2830859c321a50937a22fde571fbf4810f3'
  name: BiniTokenV2
  project: binibit
  code: verified
  code_url: https://etherscan.io/address/0x1e3f32578c2c2f1b180d9d419e0996a642a49b69#code
  proxy_of: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa3a7bbf07d49f66f00e298bac81a1d791e389e53'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the holder's own tokens
  for:
  - whose
- id: approve-body
  source: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x5a76a2830859c321a50937a22fde571fbf4810f3'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the token at this address has its full supply minted: it is in use here'
  for:
  - what
- id: symbol
  call: '0x5a76a2830859c321a50937a22fde571fbf4810f3'
  fn: symbol()(string)
  is: BINI
  says: the token's symbol is BINI
  for:
  - what
- id: team
  source: '0x1e3f32578c2c2f1b180d9d419e0996a642a49b69'
  file: src/BiniTokenV2.sol
  line: 113
  has: __ERC20_init("Binibit", "BINI");
  says: the verified source names the token Binibit
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5a76a283, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BINI token proxy (BiniTokenV2), total supply 1e27: ECDSA-only permit beside a direct approve; recovery
    forwards all gas (the fixed 30,000-gas calls go to DEX pools, not the recovery). INFORMATIONAL PQ-19. Refuter
    agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover with no 1271 path (ERC20PermitUpgradeable.sol:64-67, selectors absent) while approve stays direct (ERC20Upgradeable.sol:143-146); not paused at block"
  claims: "87791d3df922a209808e043d4dfc0fa9a4484e2b693432f0e885f9ae24714605"
related: []
---

## What happens

The BINI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1e3f32578c2c2f1b180d9d419e0996a642a49b69#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1e3f32578c2c2f1b180d9d419e0996a642a49b69#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running BiniTokenV2. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover on line 64 and reverts unless it equals the holder, then sets the holder's allowance. approve (ERC20Upgradeable, lines 143-147) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the implementation's code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. At the block the token is not paused, its market is not yet open (transfers into registered DEX addresses are blocked, which permit and approve do not touch), and the whole fixed supply of 1e27 base units is minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no other line of the verified source recovers a signature; BiniTokenV2 adds only role-gated market, pause and upgrade functions.
- Ruled out: an unused address: totalSupply() through this proxy is 1,000,000,000 BINI at the block, so this address is the token in use; the implementation itself is locked by _disableInitializers in its constructor.
- Ruled out: a fault that breaks with nobody migrating: ECDSA.recover calls the precompile with all remaining gas; the 30,000-gas probes (PROBE_GAS) call DEX pools and factories, not the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
