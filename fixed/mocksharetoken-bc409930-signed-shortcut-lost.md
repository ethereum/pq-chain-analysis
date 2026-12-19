---
id: mocksharetoken-bc409930-signed-shortcut-lost
format: 2
title: Mock share token permit stops working for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose permit; a direct approve call still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  name: MockShareToken
  code: verified
  code_url: https://etherscan.io/address/0xbc4099300e69ff4e52f3b18728054ef00449b9e5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  fn: name()(string)
  is: DO NOT USE - Mock Share Token
  says: the token's name at the block marks it as a mock not to be used
  for:
  - what
- id: permit
  source: '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  lines:
  - 51
  - 53
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the owner's signature and then sets the allowance
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  lines:
  - 88
  - 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the signature counts only if ecrecover returns the owner; there is no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 151
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: no-proxy
  storage: '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc4099300e69ff4e52f3b18728054ef00449b9e5'
  is: 0
  says: the address holds no ETH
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
- who: r-bc409930, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b2af4b4ad68eeed57f37478a406510fffd942a5aaf8ffd7dc74948c819bac04c"
related: []
---

## What happens

This test token, named "DO NOT USE - Mock Share Token", sets an allowance by permit when the holder's ECDSA signature recovers the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xbc4099300e69ff4e52f3b18728054ef00449b9e5#code) sets the allowance only if ecrecover returns the owner named in the call.
- [approve](https://etherscan.io/address/0xbc4099300e69ff4e52f3b18728054ef00449b9e5#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) hashes the EIP-712 Permit struct with the owner's next nonce and calls _ensureValidSignature (EOASignaturesValidator.sol, lines 46-67), which requires _isValidSignature: a 65-byte signature whose ecrecover result is non-zero and equals the owner (lines 69-92). There is no ERC-1271 branch. Then the deadline is checked and the nonce advanced, and _approve sets the allowance. approve (ERC20.sol, lines 148-151) sets the caller's allowance directly. The contract has no owner and no upgrade path; its name at the block is "DO NOT USE - Mock Share Token" and it holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: _isValidSignature has none (EOASignaturesValidator.sol, lines 69-92).
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: a fixed gas amount for the recovery: the code calls ecrecover with Solidity's built-in, which forwards all gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
