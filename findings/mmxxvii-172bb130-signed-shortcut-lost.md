---
id: mmxxvii-172bb130-signed-shortcut-lost
format: 2
title: MMXXVII holders whose accounts take real code can no longer use permit
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only the holder's ECDSA signature; a holder with real code keeps approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  name: MMXXVII
  code: verified
  code_url: https://etherscan.io/address/0x172bb13081978a3c455ea4078ad366c7723c4671#code
  copies: 1
  upgradeable: 'no'
  admin: '0x941c3a3467acd66bd2ec283bbb6507965c433a14'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  file: src/ERC451.sol
  line: 462
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: recover
  source: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  file: src/ERC451.sol
  line: 478
  has: address recovered = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  file: src/ERC451.sol
  lines:
  - 493
  - 494
  has: if (recovered == address(0) || recovered != owner_) revert InvalidSigner(); allowance[recovered][spender_]
    = value_;
  says: permit sets the allowance only when the recovered address equals the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  file: src/ERC451.sol
  lines:
  - 343
  - 346
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve, reached from approve, sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code carries permit
  for:
  - what
- id: sel-approve
  selector: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  fn: approve(address,uint256)
  says: the deployed code carries approve
  for:
  - action
  - what
- id: supply
  call: '0x172bb13081978a3c455ea4078ad366c7723c4671'
  fn: totalSupply()(uint256)
  is: '500000000000000000000'
  says: 'the token''s supply at the block: whether it was minted and is in use'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-172bb130, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MMXXVII: permit accepts only an ecrecover result equal to the holder, beside approve for the
    caller; tokens are minted. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ecrecover equal to the holder (permit, recover, match); approve sets the caller's allowance (approve); tokens minted (supply)"
  claims: "dc88a0296828dec38f41f907e660ced7c8a0e7fff630fa100b945bfa39b3984e"
related: []
---

## What happens

MMXXVII is a token whose permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; it still approves directly, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x172bb13081978a3c455ea4078ad366c7723c4671#code) recovers the signer with ecrecover and requires it to equal the holder, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x172bb13081978a3c455ea4078ad366c7723c4671#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC451.sol, lines 462-498) checks the deadline, that the value is not an NFT id, and that spender and owner are non-zero, then recovers the EIP-712 Permit digest with ecrecover (line 478) and reverts unless the recovered address is non-zero and equals owner_ (line 493); it then sets allowance[owner_][spender_]. No other guard (pause, trading flag, window) applies to permit: the tradingEnabled gate sits only in _transferERC20 (line 516). The same allowance is set without a signature by approve (line 326), which dispatches to erc20Approve (lines 343-348) and writes allowance[msg.sender][spender_]. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve from the account itself still works. ERC-721 approvals (erc721Approve, setApprovalForAll) have no signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither ERC451.sol nor MMXXVII.sol calls isValidSignature.
- Ruled out: a fixed gas amount for the recovery: permit uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a signature another party holds and relies on: a permit is checked in the same call that uses it.
- Ruled out: a dormant or closed path: permit has no pause, flag or window; the trading flag guards transfers only (ERC451.sol, line 516).
- Ruled out: an upgrade path: the scaffold reads the contract as not upgradeable; nothing in MMXXVII.sol replaces the permit code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
