---
id: erc20implementation-0310fa27-signed-shortcut-lost
format: 2
title: My Token holders whose accounts take real code lose permit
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
  address: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  name: ERC20Implementation
  code: verified
  code_url: https://etherscan.io/address/0x1cd4428dc30569f985cf35b0142e094729a42716#code
  proxy_of: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  copies: 17
  family: 5ad58cb0a2d2b6bf82bf4a3d61e6a06e
  upgradeable: 'no'
  admin: '0x22079a848266a7d2e40cf0ff71a6573d78adcf37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone-code
  code: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  is: contract
  bytes: 45
  says: this address is a 45-byte contract
  for:
  - evidence-3
- id: clone-target
  bytecode: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  has: 1cd4428dc30569f985cf35b0142e094729a42716
  says: the clone's code names the implementation address as its target
  for:
  - evidence-3
- id: permit-fn
  selector: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: permit-def
  source: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit(
  says: permit is defined in the token's permit extension
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1cd4428dc30569f985cf35b0142e094729a42716'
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
  source: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - justification
  - what
- id: match
  source: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x22079a848266a7d2e40cf0ff71a6573d78adcf37'
  is: true
  says: a direct approve call from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1cd4428dc30569f985cf35b0142e094729a42716'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  fn: name()(string)
  is: My Token
  says: the token's name at this address is My Token
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  fn: symbol()(string)
  is: MYT
  says: the token's symbol is MYT
  for:
  - evidence-3
  - what
- id: supply
  call: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: the token's total supply is 1,000,000 MYT at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  fn: owner()(address)
  is: '0x22079a848266a7d2e40cf0ff71a6573d78adcf37'
  says: the token's owner at the block
  for:
  - what
- id: owner-balance
  call: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x22079a848266a7d2e40cf0ff71a6573d78adcf37'
  is: 1000000000000000000000000
  says: the owner holds the whole 1,000,000 MYT supply
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x22079a848266a7d2e40cf0ff71a6573d78adcf37'
  is: empty
  says: the owner has no code and no delegation
  for:
  - evidence-3
  - what
- id: init-used
  call: '0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3'
  fn: initialize(string,string,uint8,uint256,address,address)
  args:
  - X
  - X
  - 18
  - 0
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Already initialized
  says: initialize is already used at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0310fa27, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Initialized EIP-1167 clone of ERC20Implementation 0x1cd4428dc30569f985cf35b0142e094729a42716
    (My Token, MYT) whose OpenZeppelin ERC20Permit permit recovers the signer with ECDSA and requires it to equal
    the holder, with no ERC-1271 path, beside a direct approve that sets the caller''s allowance. A holder whose
    account takes real code loses permit while approve stays open. Re-rated INFORMATIONAL (PQ-19, migration-notice)
    from the study''s LOW: nothing locks. At block 26,438,999 the clone is initialized with 1,000,000 MYT held by
    its owner 0x22079a848266a7d2e40cf0ff71a6573d78adcf37 (no code). Fix: tell holders whose accounts take real code
    to call approve directly. Refuter agreed; no corrections.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the initialized ERC20Implementation clone uses OpenZeppelin ERC20Permit with ECDSA only and no ERC-1271 selector, and approve stays direct; no duplicate."
  claims: "a66c57d461d7fcd9589a3c2dd770f59ded86844b958a607159a43f11505af247"
related: []
---

## What happens

The My Token (MYT) token lets a holder approve a spender by ECDSA-signed permit or by direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its 1,000,000 MYT supply sits with its owner, an account with no code or delegation.

## Evidence

- [permit](https://etherscan.io/address/0x1cd4428dc30569f985cf35b0142e094729a42716#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1cd4428dc30569f985cf35b0142e094729a42716#code) sets the caller's own allowance with no signature.
- The [token](https://etherscan.io/address/0x0310fa27a547aeeeb53349094d47b4f8f40cd0d3) is an initialized clone with a 1,000,000 MYT supply, all held by its owner.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone whose code names 0x1cd4428dc30569f985cf35b0142e094729a42716 (ERC20Implementation) as its target. The clone is initialized: name() is My Token, symbol() MYT, decimals 18, totalSupply 1,000,000 MYT; owner 0x22079a848266a7d2e40cf0ff71a6573d78adcf37 has no code and holds the whole supply; initialize reverts Already initialized. ERC20Permit.permit (ERC20Permit.sol lines 42-65) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 59), which calls the ecrecover precompile (ECDSA.sol line 148), reverts unless the recovered address equals the holder (line 60), and sets the allowance (line 64). ERC20.approve (ERC20.sol lines 120-124) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code and the source calls no account. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit fails for such a holder; an EIP-7702 delegation still recovers. No other function in the source recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit (ERC20Permit.sol lines 42-65) calls no account.
- Ruled out: Another signed function: the only recovery in the source is ECDSA.recover in permit (ERC20Permit.sol line 59); burn, burnFrom, transfer, transferFrom and approve take no signature.
- Ruled out: An unused implementation or uninitialized clone: this address is initialized (name My Token, symbol MYT, totalSupply 1e24, initialize reverts Already initialized) and the owner holds the whole supply.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover builtin inside OpenZeppelin ECDSA (ECDSA.sol line 148), not a call with a set gas amount.
- Ruled out: A signature another party rechecks later: permit is checked in the same call that sets the allowance, so this is not a rated signature-rechecked finding.
- Ruled out: No direct path: eth_call of approve from the owner succeeds at the block (check approve-call), so the holder keeps the same act without a signature.
- Ruled out: A funds-locking impact: the same act stays open by a direct approve call from the holder, and the owner holds the whole supply in an account without code.
- Ruled out: Copies: 17 addresses run this code; this card states this address's own state and holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
