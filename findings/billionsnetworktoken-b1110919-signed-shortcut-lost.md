---
id: billionsnetworktoken-b1110919-signed-shortcut-lost
format: 2
title: BILL holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder's own move to real code breaks permit; approve by direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1110919016846972056ab995054d65560d5f05e'
  name: BillionsNetworkToken
  project: billions-network
  code: verified
  code_url: https://etherscan.io/address/0x001b87c2207ad5beb34c4a37055ab8dd7ba1e66c#code
  proxy_of: '0x001b87c2207ad5beb34c4a37055ab8dd7ba1e66c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x22efff623b95d7d73e12d3c2c1dc778dcd2f9a12'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell BILL holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x001b87c2207ad5beb34c4a37055ab8dd7ba1e66c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x001b87c2207ad5beb34c4a37055ab8dd7ba1e66c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: title
  source: '0x001b87c2207ad5beb34c4a37055ab8dd7ba1e66c'
  file: contracts/BillionsNetworkToken.sol
  line: 7
  has: '@title Billions Network Token'
  says: the verified source names the token Billions Network Token
  for:
  - project
  - what
- id: supply
  call: '0xb1110919016846972056ab995054d65560d5f05e'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the proxy is initialized and holders own 1e28 base units of BILL
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b1110919, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The Billions Network Token (BILL) proxy runs OpenZeppelin
    permit, which reverts unless the ECDSA-recovered signer is the owner, with no ERC-1271 selector, while approve
    needs no signature; supply is 1e28. It breaks only if a holder moves its own account to code, so the old LOW
    becomes an INFORMATIONAL migration notice. project billions-network rests on the @title line of the token''s
    own verified source; value is $0 because BILL has no price. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ECDSA.recover and reverts unless signer==owner, no ERC-1271 path; approve sets caller's allowance directly; all checks ok at block 26438999"
  claims: "f9c0abb0fce6e2cf27b2a1596f616f8bb0ef9759a8a288d979793dccdebd6b71"
related: []
---

## What happens

The Billions Network Token (BILL) lets a holder approve a spender by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x001b87c2207ad5beb34c4a37055ab8dd7ba1e66c#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 path.
- [approve](https://etherscan.io/address/0x001b87c2207ad5beb34c4a37055ab8dd7ba1e66c#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to BillionsNetworkToken (EIP-1967 slot), an ERC20PermitUpgradeable with no overrides. permit (ERC20PermitUpgradeable.sol lines 47-70) builds the EIP-712 hash, calls ECDSA.recover, which uses the ecrecover precompile, and reverts unless the result equals owner, then calls _approve. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's allowance directly. The proxy is initialized: totalSupply is 1e28 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 47-70), and ECDSA.recover only calls ecrecover.
- Ruled out: an uninitialized implementation-only address: the proxy answers totalSupply 1e28 and symbol BILL at the block.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
