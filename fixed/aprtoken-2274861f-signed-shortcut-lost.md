---
id: aprtoken-2274861f-signed-shortcut-lost
format: 2
title: aPriori token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost for a holder who moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2274861f4a3b2e75592a9b1ccd394f68c06a4127'
  name: APRToken
  code: verified
  code_url: https://etherscan.io/address/0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d#code
  proxy_of: '0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d'
  copies: 8
  family: b1bf3bb5544eefa85c5548786a3feec6
  upgradeable: 'yes'
  admin: '0xdfd65ced7a501b26fb122dbc847393e3d34659de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: the recovered address must be the holder before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x2274861f4a3b2e75592a9b1ccd394f68c06a4127'
  fn: symbol()(string)
  is: APR
  says: the token's symbol is APR
  for:
  - what
- id: supply
  call: '0x2274861f4a3b2e75592a9b1ccd394f68c06a4127'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply of one billion tokens at this address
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
- who: r-2274861f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: aPriori (APR) token behind an EIP-1967 proxy, rewritten from the implementation''s verified APRToken
    source after the first card was written from bytecode: permit (ERC20PermitUpgradeable lines 64-69) accepts only
    an ECDSA-recovered signer equal to the holder, with no ERC-1271 path; approve stays open. A PQ-19 migration
    notice, INFORMATIONAL (was LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only check is ECDSA.recover == owner (ERC20PermitUpgradeable.sol:64-69), no 1271 selector in code, approve (ERC20Upgradeable.sol:143-146) stays open; APR and 1e27 supply read"
  claims: "550df832ee4db1a70ddcbbc87af72a14c199245784e2cd98fa68dbdb573ced15"
related: []
---

## What happens

The aPriori (APR) token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x4b4d14287822183d2524fd0fa3cbf51b5a71b23d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to APRToken, an OpenZeppelin ERC20PermitUpgradeable token initialized as aPriori (APR) with a supply of 1,000,000,000 tokens. permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 64), reverts unless it equals owner (lines 65-66), then calls _approve. approve (ERC20Upgradeable.sol, lines 143-146) sets the same allowance for the caller with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for that holder while approve stays open. An EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 47-70).
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile; no fixed gas amount, and the dossier lists no replays.
- Ruled out: an unused address: the proxy is initialized (symbol APR, totalSupply 1e27 base units at the block).
- Ruled out: another signed function: APRToken.sol adds only initialize; the only recovery in the source is permit's.
- Ruled out: the family's other copies: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
