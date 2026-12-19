---
id: xerc20-c15e363e-signed-shortcut-lost
format: 2
title: lmBIFI holders whose accounts take real code lose permit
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
  address: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  name: XERC20
  code: verified
  code_url: https://etherscan.io/address/0xc15e363e515098df61383f92398b0a39dd1b135a#code
  copies: 3
  family: 53f87602b8c983a7e3eaa35501a435ce
  upgradeable: 'no'
  admin: '0x4fed5491693007f0cd49f4614ffc38ab6a04b619'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: recover
  source: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  file: '@openzeppelin-4/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  file: '@openzeppelin-4/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  file: '@openzeppelin-4/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no lmBIFI is in circulation at the block
  for:
  - what
- id: symbol
  call: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  fn: symbol()(string)
  is: lmBIFI
  says: the token's symbol is lmBIFI
  for:
  - what
- id: lockbox
  call: '0xc15e363e515098df61383f92398b0a39dd1b135a'
  fn: lockbox()(address)
  is: '0x0669a9878A029e3b0B3e9c75F27C1daaC431Cb7a'
  says: the token's lockbox is set
  for:
  - what
- id: lockbox-token
  call: '0x0669a9878a029e3b0b3e9c75f27c1daac431cb7a'
  fn: XERC20()(address)
  is: '0xc15E363e515098Df61383f92398B0A39dD1b135A'
  says: the lockbox names this token as its XERC20
  for:
  - what
- id: lockbox-underlying
  call: '0x0669a9878a029e3b0b3e9c75f27c1daac431cb7a'
  fn: ERC20()(address)
  is: '0xB1F1ee126e9c96231Cc3d3fAD7C08b4cf873b1f1'
  says: the lockbox wraps this ERC20
  for:
  - what
- id: underlying-symbol
  call: '0xb1f1ee126e9c96231cc3d3fad7c08b4cf873b1f1'
  fn: symbol()(string)
  is: BIFI
  says: the wrapped token is BIFI
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c15e363e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: lmBIFI (XERC20): permit accepts only an ECDSA signature recovering to the holder, with no ERC-1271
    path, so a holder whose account takes real code loses permit but can still approve directly. Supply is 0 at
    the block but its lockbox can mint again. INFORMATIONAL PQ-19; project left empty (no check names Beefy). Refuter
    agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA (ERC20Permit.sol:64-65) with no 1271 selector in code, approve (ERC20.sol:136) stays direct; lockbox, BIFI and zero supply match the node"
  claims: "657c6ce68025ff1c72edd8a92f20efdb2dfc3a1b5831692a369a12aefece9cf3"
related: []
---

## What happens

The lmBIFI token wraps BIFI through its lockbox and lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No lmBIFI is in circulation at this block.

## Evidence

- [permit](https://etherscan.io/address/0xc15e363e515098df61383f92398b0a39dd1b135a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc15e363e515098df61383f92398b0a39dd1b135a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) builds the EIP-712 digest, recovers the signer with ECDSA on line 64 and requires it to equal the holder on line 65 before setting the allowance. approve (ERC20.sol, line 136) sets the caller's own allowance without a signature. Neither isValidSignature selector is in the runtime code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegation still recovers. The token's lockbox (0x0669a987...) names this address as its XERC20 and BIFI (0xb1f1ee12...) as its ERC20; mint and burn by the lockbox or by bridges within their limits use no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: another signed function: XERC20.sol has no recovery; mint, burn, setLockbox and setLimits check msg.sender, the lockbox, the factory or the owner.
- Ruled out: a rated issue: permit forwards all gas to the recovery through the OpenZeppelin ECDSA library; no fixed gas amount.
- Ruled out: not in use: the address is a deployed token, not an implementation; its lockbox points at it, though totalSupply is 0 at the block, so no holder can lose anything today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
