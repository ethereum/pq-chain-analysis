---
id: erc20eth-00000000-signed-shortcut-lost
format: 2
title: ERC20ETH accounts must approve directly before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals stop for an account with real code; the direct approve call does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  name: ERC20ETH
  project: uniswap
  code: verified
  code_url: https://etherscan.io/address/0x00000000e20e49e6dcee6e8283a0c090578f0fb9#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1105
impact: liveness
action: 'Holders: approve spenders by calling approve from the account itself before it takes real code, as permit
  then refuses it.'
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: permit-owner
  source: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner argument; a failed recovery returns nothing
    and fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  file: src/ERC20ETH.sol
  line: 96
  has: IERC7914(from).transferFromNative(from, address(this), amount);
  says: ETH is pulled from the owner's own wallet through ERC-7914
  for:
  - whose
- id: permit-selector
  selector: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-selector
  selector: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - what
- id: team
  source: '0x00000000e20e49e6dcee6e8283a0c090578f0fb9'
  file: src/ERC20ETH.sol
  line: 24
  has: security-contact security@uniswap.org
  says: the source names Uniswap as its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Read the card, its checks and the refuter''s thirteen attempts: permit recovers with all gas and
    compares to owner (ERC20.sol 448/454), approve stays open; migration notice, INFORMATIONAL, as filed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol 448-454) requires ecrecover == owner; approve (186) stays open; selectors present (PQ-19)"
  claims: "48b6a00a7c86ce0310aff3d1cf035cc0e4071b712adc4c34611f91267cbb7f68"
related: []
---

## What happens

ERC20ETH sets an allowance by signature: permit recovers the signer with ecrecover and requires it to equal the owner. An owner whose account takes real code stops being accepted; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x00000000e20e49e6dcee6e8283a0c090578f0fb9#code) compares the recovered address with the owner and reverts if they differ.
- [approve](https://etherscan.io/address/0x00000000e20e49e6dcee6e8283a0c090578f0fb9#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

ERC20ETH inherits Solady's ERC20. permit (ERC20.sol 389-470) hashes the typed message, calls the ecrecover precompile with all gas (line 448) and reverts unless the recovered address equals the owner argument (line 454); otherwise it stores the allowance. approve (line 186) stores the caller's allowance with no signature. transferFrom spends the allowance then pulls the ETH from the owner with ERC-7914 transferFromNative (ERC20ETH.sol 84, 96), so the owner must be a wallet implementing ERC-7914. Under EIP-8151 an owner with real code recovers nothing and permit reverts InvalidPermit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: permit forwards all gas to ecrecover (ERC20.sol 448), so nothing fails with nobody migrating.
- Ruled out: ERC-1271: permit has no contract-signature path (ERC20.sol 389-470).
- Ruled out: proxy: the EIP-1967 implementation slot is empty and the code is the verified ERC20ETH; no copies are listed.
- Ruled out: no key rotation or owner role exists in the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
