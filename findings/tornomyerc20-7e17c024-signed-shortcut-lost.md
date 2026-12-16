---
id: tornomyerc20-7e17c024-signed-shortcut-lost
format: 2
title: tDOGE permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  name: TornomyERC20
  code: verified
  code_url: https://etherscan.io/address/0x7e17c0247dfece6fa0f36396df4b46680c175156#code
  copies: 3
  family: a1180f2a310d5406710ac84905c137b9
  upgradeable: 'no'
  admin: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: name()(string)
  is: Transformed DOGE
  says: the token's name at the block
  for:
  - what
- id: ecdsa
  source: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  file: TornomyERC20.sol
  lines:
  - 593
  - 596
  has: holder == ecrecover(digest, v, r, s),
  says: permit grants the allowance only when ecrecover returns the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  call: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)()
  args:
  - '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '0'
  - 'true'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ERC20WithRate: invalid signature'
  says: at the block permit is open and reaches the signature check, which refuses a wrong signature
  for:
  - evidence-1
- id: approve
  source: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  file: TornomyERC20.sol
  lines:
  - 332
  - 335
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1967
  storage: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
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
- who: r-7e17c024, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: tDOGE (TornomyERC20): permit accepts only holder == ecrecover (no ERC-1271, all gas); approve
    stays open; not upgradeable. ~24.98 tDOGE supply. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "6b48a1f8b1fc1d3b8354896e4139ef9e141b781d46a64ccca64070820c6c114c"
related: []
---

## What happens

The Transformed DOGE (tDOGE) token lets a holder grant an allowance with an ECDSA-signed permit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and approve still works by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x7e17c0247dfece6fa0f36396df4b46680c175156#code) requires the holder to equal the address ecrecover returns, with no other way to sign.
- [approve](https://etherscan.io/address/0x7e17c0247dfece6fa0f36396df4b46680c175156#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 565-604) builds an EIP-712 digest over holder, spender, nonce, expiry and allowed, then requires holder != 0, holder == ecrecover(digest, v, r, s), expiry == 0 or now <= expiry, and nonce == nonces[holder]++; it then sets the allowance to the maximum or to zero. There is no ERC-1271 branch, no pause flag and no role check on the path. Under EIP-8151 ecrecover returns nothing for a holder with real code, so the equality fails. approve (lines 332-335) sets the caller's own allowance directly, so the same act stays open. The contract is not a proxy: the EIP-1967 slot is empty and the code has no upgrade selector. owner() is a contract, which can mint and burn; it is not on the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with code: permit has none (lines 592-603).
- Ruled out: a pause, deadline or role guard that closes permit at the block: none in permit; a call with a wrong signature at the block reaches the signature check and reverts with 'invalid signature'.
- Ruled out: a fixed gas amount to the precompile: the source calls ecrecover through Solidity 0.5.16, which forwards the available gas.
- Ruled out: value: the address holds 0 ETH and no priced tokens; whose is left empty because no check settles who holds tDOGE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
