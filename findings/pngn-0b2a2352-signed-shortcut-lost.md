---
id: pngn-0b2a2352-signed-shortcut-lost
format: 2
title: PNGN holders whose accounts take real code lose permit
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
  address: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  name: PNGN
  code: verified
  code_url: https://etherscan.io/address/0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - what
- id: no-proxy
  storage: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: supply
  call: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: symbol
  call: '0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a'
  fn: symbol()(string)
  is: PNGN
  says: the token's symbol is PNGN
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0b2a2352, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: PNGN ERC20Permit permit requires ECDSA-recovered signer equal owner
    with no ERC-1271 selector, direct approve stays open; supply 1,000,000,000 PNGN at this address'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSA.recover against holder with no ERC-1271 selectors, approve is direct; not a proxy, supply 1e9 PNGN."
  claims: "35ecf145fde3b0fdce3eb9c9c7695123303ba043971121845c5e077f8501a89d"
related: []
---

## What happens

The PNGN token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a#code) recovers the signer with ECDSA and requires it to equal the holder; no ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0x0b2a2352ecf200bbe455404b4fdb889d06b2b09a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 42) builds the EIP-712 digest and recovers the signer with ECDSA on line 59; the recovered address must equal the holder named in the call (line 60) before _approve sets the allowance (line 64). ECDSA.recover calls ecrecover (ECDSA.sol line 190) and treats an empty result as invalid (line 191). approve (ERC20.sol line 120) sets the caller's own allowance with no signature. Nothing in the code asks the holder's account for a signature: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch.
- Ruled out: another signed function left out of this card: permit is the only function in the verified source that recovers a signature; ECDSA.recover is called only by permit.
- Ruled out: an unused address: totalSupply() at this address is 1,000,000,000 PNGN, so the token's supply exists.
- Ruled out: a proxy or upgrade path that could add ERC-1271: the EIP-1967 implementation slot is empty, so the code at this address is the code that runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
