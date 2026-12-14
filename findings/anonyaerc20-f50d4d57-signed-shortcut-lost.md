---
id: anonyaerc20-f50d4d57-signed-shortcut-lost
format: 2
title: NYA holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  name: AnonyaERC20
  code: verified
  code_url: https://etherscan.io/address/0xf50d4d57f79bad576e7fb8dd63bcf2978114379c#code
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
- id: name
  call: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  fn: name()(string)
  is: Anonya
  says: the token's name is Anonya
  for:
  - what
- id: symbol
  call: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  fn: symbol()(string)
  is: NYA
  says: the token's symbol is NYA
  for:
  - what
- id: supply
  call: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: the token has a supply of 1,000,000 NYA at the block
  for:
  - what
- id: permit-fn
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: src/AnonyaERC20.sol
  line: 461
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: src/AnonyaERC20.sol
  line: 486
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: src/AnonyaERC20.sol
  lines:
  - 487
  - 494
  has: signer == owner,
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: src/AnonyaERC20.sol
  lines:
  - 407
  - 414
  has: _setAllowance(_msgSender(), spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: lib/openzeppelin-contracts/contracts/utils/Context.sol
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: approve-sim
  call: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: true
  says: an account with real code approves a spender by calling approve itself at the block
  for:
  - action
  - evidence-2
  - justification
- id: ecdsa-zero
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 149
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - what
- id: ecdsa-throw
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - what
- id: zero-permit
  call: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  data: '0xd505accf000000000000000000000000ad5255fad5b92fdb5523e7936217494884fc0b15000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - what
- id: no1271
  call: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b7c81f9587d32eb3c2c67ae5198d4cdf136838a89dca3bfe326f96e81424e7bf01539506cf2fb42d0944b0af777d40d1a79e40eca2cce8210acad275cb7ddbfe6'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-bytes
  bytecode: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-proxy
  storage: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: guard-none
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: src/AnonyaERC20.sol
  lines:
  - 471
  - 474
  has: T.timestamp() <= deadline,
  says: 'guard: only the deadline stands between the entry and the recovery'
  for:
  - notes
- id: only-recover
  source: '0xf50d4d57f79bad576e7fb8dd63bcf2978114379c'
  file: src/AnonyaERC20.sol
  lines:
  - 497
  - 553
  has: function flashLoan(
  says: flashLoan mints to the receiver and takes repayment through allowance, with no signature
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
- who: r-f50d4d57, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AnonyaERC20 (Anonya, NYA) at 0xf50d4d57 is a standalone token, not a proxy, with a supply of
    1,000,000 NYA at block 26,438,999. permit recovers the signer with OpenZeppelin ECDSA.recover and requires it
    to equal the named owner before setting that owner''s allowance. A zero recovery reverts with ECDSAInvalidSignature().
    The code has no ERC-1271 path, and a simulated holder whose code returns the ERC-1271 magic value is still refused.
    There is no owner, pause or other stored guard: the only check before the recovery is the deadline. The signed
    path is live. A direct approve sets the caller''s own allowance, and a simulated account with real code approves
    this way. It is a migration notice: INFORMATIONAL, PQ-19, signed-shortcut-lost, with whose left null. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and deadline-only guard, passing zero-recovery and direct approve checks, and no duplicate establish the PQ-19 signed-path loss."
  claims: "041999d5c4fcc0c8d2dfe63d0786bc6fff3ab0f7dc43d35d25ea9b7cebd59962"
related: []
---

## What happens

The Anonya (NYA) token lets a holder approve a spender with an ECDSA signature through permit, or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf50d4d57f79bad576e7fb8dd63bcf2978114379c#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xf50d4d57f79bad576e7fb8dd63bcf2978114379c#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (src/AnonyaERC20.sol, lines 461-495) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 486), reverts with ERC2612InvalidSigner unless it equals the named owner (lines 487-493) and sets that owner's allowance (line 494). ECDSA.recover calls ecrecover with all remaining gas (line 148) and reverts with ECDSAInvalidSignature() when it returns zero (lines 149, 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (lines 407-414) sets the caller's own allowance, so a holder with real code grants the same allowance by calling approve itself. permit is the only function in the source that recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither the ERC-1271 nor the legacy isValidSignature selector, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: permit has no pause, owner or other stored guard; only the signature's deadline stands before the recovery.
- Ruled out: an unused implementation: this address is not a proxy and has a supply of 1,000,000 NYA at the block.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and a permit signature is spent when submitted, so no other party holds one the token checks later.
- Ruled out: another signed path: flashLoan, temporaryApprove and temporaryApproveAndCall act for the caller and recover no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
