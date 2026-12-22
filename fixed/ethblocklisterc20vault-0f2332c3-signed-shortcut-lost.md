---
id: ethblocklisterc20vault-0f2332c3-signed-shortcut-lost
format: 2
title: StakeWise vault shares lose permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; approve by a direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f2332c34fb0f0d94bb2fd10526c4f55f6e7d2a6'
  name: EthBlocklistErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0xd70f1ca0ff6e4944bced43972500d9cfb22a1578#code
  proxy_of: '0xd70f1ca0ff6e4944bced43972500d9cfb22a1578'
  copies: 3
  family: 22a88db4d2940b3434e1acc26627c694
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd70f1ca0ff6e4944bced43972500d9cfb22a1578'
  file: contracts/base/ERC20Upgradeable.sol
  line: 91
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the permit with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd70f1ca0ff6e4944bced43972500d9cfb22a1578'
  file: contracts/base/ERC20Upgradeable.sol
  line: 104
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd70f1ca0ff6e4944bced43972500d9cfb22a1578'
  file: contracts/base/ERC20Upgradeable.sol
  line: 56
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0xd70f1ca0ff6e4944bced43972500d9cfb22a1578'
  file: contracts/base/ERC20Upgradeable.sol
  line: 14
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for:
  - project
  - what
- id: supply
  call: '0x0f2332c34fb0f0d94bb2fd10526c4f55f6e7d2a6'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault's total share supply is 1,000,000,000 units
  for:
  - what
- id: self
  call: '0x0f2332c34fb0f0d94bb2fd10526c4f55f6e7d2a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f2332c34fb0f0d94bb2fd10526c4f55f6e7d2a6'
  is: '1000000000'
  says: the vault's own address holds all 1,000,000,000 share units
  for:
  - what
- id: deposit
  source: '0xd70f1ca0ff6e4944bced43972500d9cfb22a1578'
  file: contracts/vaults/modules/VaultEthStaking.sol
  line: 109
  has: _deposit(address(this), msg.value, address(0));
  says: the security deposit paid at initialization is minted as shares to the vault itself
  for:
  - what
- id: secdep
  source: '0xd70f1ca0ff6e4944bced43972500d9cfb22a1578'
  file: contracts/vaults/modules/VaultEthStaking.sol
  line: 30
  has: uint256 private constant _securityDeposit = 1e9;
  says: the security deposit is at least 1e9 wei
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f2332c3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: StakeWise vault share permit is ECDSA-only, approve open. The refuter
    agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "babc86c8eda28cff444a7152789603e45fda683b790274a208659daf0e60eb68"
related: []
---

## What happens

This StakeWise vault's shares can be approved by an ECDSA-signed permit or by the holder calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit can still be called; the only shares are the vault's own security deposit.

## Evidence

- [permit](https://etherscan.io/address/0xd70f1ca0ff6e4944bced43972500d9cfb22a1578#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

The proxy delegates to EthBlocklistErc20Vault. permit (ERC20Upgradeable.sol, lines 81-111) recovers the EIP-712 permit digest with ecrecover, reverts unless the result equals owner, and sets allowance[owner][spender]. approve (lines 53-60) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 a holder with real code recovers nothing, so permit reverts for it; approve from its own account still works. The vault's only shares are the security deposit minted to the vault itself at initialization (VaultEthStaking.sol, line 109).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none, lines 81-111 compare the ecrecover result with owner only.
- Ruled out: the validators manager signature: checked with OpenZeppelin SignatureChecker, which asks a signer with code through ERC-1271 with the full signature; validatorsManager() is the zero address at the block.
- Ruled out: a fixed gas amount: permit calls ecrecover with all gas, no constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
