---
id: pendleaavev3withrewardssyupg-269b2a2d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed permit; its own approve call does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x269b2a2d136a46b8d48842cb6f306668e0a98161'
  name: PendleAaveV3WithRewardsSYUpg
  code: verified
  code_url: https://etherscan.io/address/0x5bff4a129d2b4b95231bc62165c36301978450e8#code
  proxy_of: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  copies: 2
  family: 6d7b92e3781fc6261c2278a1d8f0beb8
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving an account to real code, approve spenders with the account's own approve call, not a signed
  permit.
evidence_level: source
checks:
- id: phead
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 36
  has: function permit(
  says: the permit function header
  for:
  - evidence-1
  - what
- id: body
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 36
  - 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with the ECDSA library
  for:
  - evidence-1
  - what
- id: recov
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the imported ECDSA library recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: require(signer == owner,
  says: the recovered signer must equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: act
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation's code lacks the ERC-1271 selector
  for:
  - justification
  - what
- id: dhead
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 144
  has: function approve(
  says: the direct approve function header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dact
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve approves the spender for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x269b2a2d136a46b8d48842cb6f306668e0a98161'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: decl
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/AaveV3/PendleAaveV3WithRewardsSYUpg.sol
  line: 14
  has: contract PendleAaveV3WithRewardsSYUpg is
  says: the implementation's declared name
  for:
  - name
- id: downer
  source: '0x5bff4a129d2b4b95231bc62165c36301978450e8'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 145
  has: address owner = _msgSender();
  says: approve acts for the caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x269b2a2d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses signed permit; its own approve
    call does the same act.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit header, ECDSA.recover and ecrecover lines, require(signer == owner), _approve, selector 1626ba7e absent, direct approve header/act, totalSupply 0."
  claims: "9262c026068868ec6fb7d1b3d111e9f71325e937d73e55616981e3e7306ff472"
related: []
---

## What happens

The permit function recovers a signature with ECDSA, requires the signer to equal the owner, then approves the spender. The code lacks the ERC-1271 isValidSignature selector. The holder's own approve call does the same act. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x5bff4a129d2b4b95231bc62165c36301978450e8#code) recovers the signer with ECDSA and requires it to equal the owner before approving.
- [approve](https://etherscan.io/address/0x5bff4a129d2b4b95231bc62165c36301978450e8#code) lets the holder approve a spender with its own call.

## Reviewer notes

### Mechanism

phead and body: the permit function (lines 36-55) recovers with ECDSA.recover; recov: the library's ecrecover line; cmp: the signer must equal the owner; act: _approve. dhead, downer and dact: the direct approve approves for the caller. no1271: the implementation's code lacks selector 1626ba7e.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a second signed function: none read; the verified source's recovery is the permit body (body)
- Ruled out: an ERC-1271 path in permit: body shows none, no1271 shows the selector absent

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
