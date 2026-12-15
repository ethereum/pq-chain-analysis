---
id: decentralizedautonomoustrust-334cd6ac-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder keeps the direct approve call but loses the signed permit once its account takes real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x334cd6acc94a6f11639f007f8c2e4b62140a7764'
  name: DecentralizedAutonomousTrust
  code: verified
  code_url: https://etherscan.io/address/0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa#code
  proxy_of: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc8451d5e10c952f713642be0afe5242abfd79cc6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, before moving the account to real code.
evidence_level: source
checks:
- id: contract
  source: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  file: DecentralizedAutonomousTrust.sol
  line: 1161
  has: contract DecentralizedAutonomousTrust
  says: the implementation's contract declaration
  for:
  - name
- id: permithdr
  source: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  file: DecentralizedAutonomousTrust.sol
  line: 2145
  has: function permit(
  says: the signed function's header
  for:
  - what
- id: permitbody
  source: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  file: DecentralizedAutonomousTrust.sol
  lines:
  - 2145
  - 2178
  has: ecrecover(digest, v, r, s)
  says: the whole permit body recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  file: DecentralizedAutonomousTrust.sol
  line: 2173
  has: require(holder == ecrecover(digest, v, r, s)
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: permitact
  source: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  file: DecentralizedAutonomousTrust.sol
  line: 2177
  has: _approve(holder, spender, wad);
  says: permit approves the spender
  for:
  - what
- id: apprhdr
  source: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  file: DecentralizedAutonomousTrust.sol
  line: 924
  has: function approve(address spender, uint256 amount) public returns (bool) {
  says: the direct approve header
  for:
  - action
  - justification
  - what
- id: appract
  source: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  file: DecentralizedAutonomousTrust.sol
  line: 925
  has: _approve(_msgSender(), spender, amount);
  says: the direct approve acts for the caller
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the implementation code
  for:
  - what
- id: supply
  call: '0x334cd6acc94a6f11639f007f8c2e4b62140a7764'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: total supply read through the proxy
  for:
  - what
- id: implslot
  storage: '0x334cd6acc94a6f11639f007f8c2e4b62140a7764'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002825f4ddaa5809da1af2a2d240c4ac4733016cfa'
  says: the proxy's implementation slot holds this implementation
  for:
  - proxy_of
- id: adminslot
  storage: '0x334cd6acc94a6f11639f007f8c2e4b62140a7764'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000c8451d5e10c952f713642be0afe5242abfd79cc6'
  says: the proxy's admin slot
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x334cd6ac, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder keeps the direct approve call but loses the signed permit once
    its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (DecentralizedAutonomousTrust.sol:2145-2178) requires holder == ecrecover (2173), then _approve (2177); selector 1626ba7e absent; direct approve (924-925) uses _msgSender()."
  claims: "b4f60748b62f8c1eb6e8d87b383b1de2888ccd9569dbda0df480f47a0dd7c6c6"
related: []
---

## What happens

Its permit recovers the signer with ecrecover, requires it to equal the holder, then approves the spender. The code has no ERC-1271 selector, so a holder whose account takes real code cannot sign a permit; its direct approve call still works. Total supply reads 100000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x2825f4ddaa5809da1af2a2d240c4ac4733016cfa#code) recovers with ecrecover and requires the result to equal the holder.

## Reviewer notes

### Mechanism

permithdr and permitbody show the signed function; cmp compares the ecrecover result with the holder; permitact approves; apprhdr and appract show the direct approve; no1271 shows the selector absent from the implementation code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 shows the selector absent from the implementation code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
