---
id: ethpriverc20vault-6e2d7850-signed-shortcut-lost
format: 2
title: Vault share permit is lost to holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e2d7850185137a1085926de4759f7a9db7f8549'
  name: EthPrivErc20Vault
  code: verified
  code_url: https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code
  proxy_of: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: impl
  storage: '0x6e2d7850185137a1085926de4759f7a9db7f8549'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000052f109e42b4f762b361e67a30ce07615f981677e'
  says: the proxy runs the vault implementation
  for:
  - what
- id: recover
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 91
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 104
  has: recoveredAddress != owner
  says: permit requires the recovered address to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 54
  - 56
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6e2d7850185137a1085926de4759f7a9db7f8549'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: total shares issued at the block
  for:
  - what
- id: vm
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/libraries/ValidatorUtils.sol
  line: 61
  has: SignatureChecker.isValidSignatureNow(validatorsManager
  says: validators manager signature asks ERC-1271 for contracts
  for:
  - notes
- id: vault-holds-all
  call: '0x6e2d7850185137a1085926de4759f7a9db7f8549'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e2d7850185137a1085926de4759f7a9db7f8549'
  is: '1000000000'
  says: the vault itself holds all 1e9 shares
  for:
  - what
- id: deposit-self
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/vaults/modules/VaultEthStaking.sol
  line: 109
  has: _deposit(address(this), msg.value, address(0));
  says: the security deposit's shares go to the vault itself
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6e2d7850-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and title: all 1e9 wei of shares are the vault''s own security deposit (balanceOf(vault)
    = totalSupply); the card should say the vault has no depositors yet, so no holder is affected today (the card
    was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakeWise vault proxy of verified implementation 0x52f109e4: its share permit compares ecrecover''s
    result with the owner, no ERC-1271; approve is direct. INFORMATIONAL PQ-19 (row added at LOW). The refuter''s
    objection is taken: the vault itself holds all 1e9 wei of shares, its security deposit, so the card says it
    has no depositors yet; it stays filed (the owner, 2026-12-07).'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: permit compares ecrecover's result with the owner and has no ERC-1271 path, approve sets the caller's allowance directly, and the vault holds all of its own shares. That is a PQ-19 signed shortcut with a direct alternative, rated INFORMATIONAL as a migration notice."
  claims: "931bac5d7b50b5b73450fd35ab20c5f3c5a85801b59385f517823c8a685ce73a"
related: []
---

## What happens

This StakeWise vault's share token takes an ECDSA permit signature from a holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve sets the same allowance. At the block the vault has no depositors: its only shares are its own security deposit.

## Evidence

- [permit](https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot names the implementation. permit (ERC20Upgradeable.sol, lines 81-110) builds the EIP-712 digest, calls ecrecover (line 91) and reverts unless the result equals owner (line 104); there is no ERC-1271 path. approve (lines 54-61) sets allowance[msg.sender][spender] directly, so a holder with real code keeps the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the validators manager's signature: ValidatorUtils uses SignatureChecker, which asks ERC-1271 for a signer with code (line 61).
- Ruled out: a fixed gas amount: permit calls ecrecover from Solidity, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
