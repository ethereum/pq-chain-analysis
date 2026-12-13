---
id: stablecoin-d2a53017-signed-shortcut-lost
format: 2
title: Forte AUD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2a530170d71a9cfe1651fb468e2b98f7ed7456b'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0xc9357d8fb84dd3041612dc5b2a2cd914d9405572#code
  proxy_of: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2dcafce3b4fc7aba1b822637b12d6156fc85edd9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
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
  source: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc9357d8fb84dd3041612dc5b2a2cd914d9405572'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd2a530170d71a9cfe1651fb468e2b98f7ed7456b'
  fn: totalSupply()(uint256)
  is: 4309476521561
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: name
  call: '0xd2a530170d71a9cfe1651fb468e2b98f7ed7456b'
  fn: name()(string)
  is: Forte AUD
  says: the token at this address is named Forte AUD
  for:
  - what
- id: not-paused
  call: '0xd2a530170d71a9cfe1651fb468e2b98f7ed7456b'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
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
- who: r57-d2a53017, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Forte AUD (AUDF) proxy running 0xc9357d8f: standard OpenZeppelin ECDSA permit checked against
    the holder, no ERC-1271 selectors, beside a direct approve; initialized and in use (supply 4,309,476,521,561
    base units). Re-rated LOW to INFORMATIONAL, PQ-19; whose and project empty (nothing names the team). Refuter
    agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin ECDSA permit against holder, no 1271 selectors in 0xc9357d8f; approve direct; not paused"
  claims: "719e83796a240973f063bb2945dfcbc6482e2df0ae5d195e895c88e9da4c2f14"
related: []
---

## What happens

The Forte AUD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc9357d8fb84dd3041612dc5b2a2cd914d9405572#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc9357d8fb84dd3041612dc5b2a2cd914d9405572#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation slot points at the Stablecoin code (0xc9357d8f), initialized as Forte AUD (AUDF). permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA on line 66 and requires it to equal the holder on line 67 before setting the allowance. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance with no signature. No other function in the source recovers a signature, and neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation code, and permit has no such branch (lines 58-71).
- Ruled out: an unused address: totalSupply() at this proxy is 4,309,476,521,561 base units (6 decimals) and name() is Forte AUD, so the proxy is initialized and in use.
- Ruled out: a paused token: paused() is false at the block.
- Ruled out: a rated issue: no fixed gas amount; permit calls the precompile through the ECDSA library with all gas, and no signature is checked later on behalf of another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
