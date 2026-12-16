---
id: fytoken-7f0dd461-signed-shortcut-lost
format: 2
title: Series token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  name: FYToken
  code: verified
  code_url: https://etherscan.io/address/0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24#code
  copies: 4
  family: c6ca359b0d55b4a0b4878342c7f4b375
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  lines:
  - 77
  - 81
  has: signer != address(0) && signer == owner
  says: permit recovers the signer with ecrecover and accepts only the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-head
  source: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  lines:
  - 55
  - 56
  has: 'require(deadline >= block.timestamp, "ERC20Permit: expired deadline");'
  says: permit has no modifier and checks only the deadline before the signature
  for:
  - what
- id: approve-src
  source: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20.sol'
  lines:
  - 69
  - 71
  has: return _setAllowance(msg.sender, spender, wad);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: maturity-src
  source: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  file: '@yield-protocol/vault-v2/contracts/FYToken.sol'
  line: 41
  has: uint256 public immutable override maturity;
  says: the token has a fixed maturity set at deployment
  for:
  - what
- id: sel-permit
  selector: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: sel-approve
  selector: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  fn: totalSupply()(uint256)
  is: '4778009003933814540'
  says: the token has a supply at this address
  for:
  - what
- id: approve-call
  call: '0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve succeeds at the block
  for:
  - action
  - evidence-2
  - justification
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
- who: r-7f0dd461, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): FYToken''s permit checks ECDSA only against
    the named owner; approve does the same directly. Live: permit''s only guard is the signer''s deadline, with
    tokens outstanding. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:55-84) checks only the deadline and accepts only ecrecover == owner, no 1271 selector; approve (ERC20.sol:69-71) sets msg.sender's allowance and succeeds at the block"
  claims: "9191b062760063c907b827758eb3f7977eaf228925922f7a14768c18d6a6a81e"
related: []
---

## What happens

This fixed-maturity token lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. Permit is open: it checks only the signer's deadline. A holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x7f0dd461d77f84cdd3ced46f9d550e35f1969a24#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 55-84) has no modifier and checks only the deadline (line 56); it builds the EIP-712 digest with the owner's nonce, recovers the signer with the ecrecover builtin (line 77), which forwards all gas, requires it non-zero and equal to owner (lines 78-81), then sets the allowance. approve (ERC20.sol lines 69-71) sets msg.sender's allowance with no signature. No isValidSignature path exists. The maturity and auth modifiers guard mint, mintWithUnderlying, flashLoan, redeem and the role functions, not permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code, and permit's source has no such branch.
- Ruled out: another signed function: the only ecrecover in the source is permit's (line 77).
- Ruled out: a fixed gas amount: permit uses the ecrecover builtin, which forwards all gas.
- Ruled out: a signature others rely on later: the permit is used at once to set an allowance, which the holder can reset by approve.
- Ruled out: a path closed for good: permit has no modifier and checks only the deadline the signer sets (lines 55-56); no setter touches it.
- Ruled out: an implementation used only behind a proxy: the contract is built by a constructor with immutables and has no delegatecall; the study's runs table lists no proxy or delegate running it.
- Ruled out: a supply of zero: totalSupply() at this address is 4,778,009,003,933,814,540 base units.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
