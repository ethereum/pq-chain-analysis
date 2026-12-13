---
id: curvebtcplus-de79d36a-signed-shortcut-lost
format: 2
title: CurveBTC+ holders whose accounts take real code lose permit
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
  address: '0xde79d36ab6d2489dd36729a657a25f299cb2fbca'
  name: CurveBTCPlus
  code: verified
  code_url: https://etherscan.io/address/0x7f7c8904ef50bb2e1ffb85ef2040c492596af076#code
  proxy_of: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  copies: 1
  upgradeable: 'yes'
  admin: '0x03c7cf9a445a6fb7bd9340659f2b5f4c7c746814'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 248
  has: function permit(address _owner, address _spender, uint256 _value, uint256 _deadline, uint8 _v, bytes32 _r,
    bytes32 _s) external {
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 257
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: match
  source: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 258
  has: require(_recoveredAddress != address(0) && _recoveredAddress == _owner, 'invalid signature');
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-body
  source: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 135
  - 136
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: no-1271
  bytecode: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f7c8904ef50bb2e1ffb85ef2040c492596af076'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xde79d36ab6d2489dd36729a657a25f299cb2fbca'
  fn: totalSupply()(uint256)
  is: '49582031810805785'
  says: the token has holders' supply at this address
  for:
  - what
  - whose
- id: symbol
  call: '0xde79d36ab6d2489dd36729a657a25f299cb2fbca'
  fn: symbol()(string)
  is: CurveBTC+
  says: the token's symbol is CurveBTC+
  for:
  - what
- id: governance
  call: '0xde79d36ab6d2489dd36729a657a25f299cb2fbca'
  fn: governance()(address)
  is: '0x2932516d9564cb799dda2c16559cad5b8357a0d6'
  says: the proxy is initialized with a governance address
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
- who: r76-de79d36a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; CurveBTC+ proxy permit (Plus.sol 248-260) is ECDSA only, approve
    direct; live supply. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Plus.sol 248-260 permit ecrecover vs owner, approve direct; live supply"
  claims: "4426b508f6cf2161a163e0c8c67155732011b7a4cc2be9f003da95ceb3106411"
related: []
---

## What happens

The CurveBTC+ token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7f7c8904ef50bb2e1ffb85ef2040c492596af076#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7f7c8904ef50bb2e1ffb85ef2040c492596af076#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to CurveBTCPlus, whose base Plus (Plus.sol) defines permit at line 248: it builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover on line 257 and requires it to be non-zero and equal to the holder on line 258 before calling _approve. approve (ERC20Upgradeable.sol, line 135) sets the caller's own allowance with no signature. Nothing in the implementation calls the holder's account: neither ERC-1271 selector is in its runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and permit (Plus.sol lines 248-260) has no such branch.
- Ruled out: another signed function: permit is the only ecrecover in the verified source of the implementation and its bases.
- Ruled out: an unused address: this proxy is initialized and in use as the token; totalSupply() is 49,582,031,810,805,785 base units (about 0.0496 CurveBTC+ at 18 decimals) and governance() is 0x2932516d9564cb799dda2c16559cad5b8357a0d6. Its implementation 0x7f7c8904ef50bb2e1ffb85ef2040c492596af076 is not a separate card.
- Ruled out: a fixed gas amount or a failure under EIP-8151 alone: permit calls ecrecover as a Solidity builtin, which forwards all gas; nothing fails unless a holder moves its account to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
