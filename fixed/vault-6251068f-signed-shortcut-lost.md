---
id: vault-6251068f-signed-shortcut-lost
format: 2
title: Vault share holders lose permit approvals when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Share holders whose accounts take real code lose permit, but can still approve directly; nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x6251068f8fc3cd295a388074e36d077963e63cee#code
  copies: 3
  family: 7b422c0a912723dbee89f9d721dc790a
  upgradeable: 'no'
  admin: '0x0a1f3a2c20a7e8e4470ffa52c01646e1ff4c759a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve directly, not by permit, before moving their account to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherits
  source: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  file: src/Vault.sol
  line: 13
  has: contract Vault is ERC20, IERC4626, Ownership, BlockDelay {
  says: the vault inherits solmate's ERC20 permit
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  file: src/Vault.sol
  line: 220
  has: function deposit(uint256 _assets, address _receiver) public whenNotPaused returns (uint256 shares) {
  says: anyone can deposit WBTC and receive vault shares when not paused
  for:
  - what
- id: permit-selector
  selector: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit's selector is present in the deployed runtime code
  for:
  - evidence-1
  - what
- id: asset
  call: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  fn: asset()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the vault's asset is WBTC
  for:
  - evidence-3
  - what
- id: wbtc-balance
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6251068f8fc3cd295a388074e36d077963e63cee'
  is: '0'
  says: the vault holds no WBTC at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x6251068f8fc3cd295a388074e36d077963e63cee'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - evidence-3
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
- who: r-6251068f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Vault (solmate ERC20) at 0x6251068f issues WBTC shares and takes approvals by ECDSA permit or direct
    approve; at the block it is not paused, holds no WBTC and has no shares outstanding, but stays open to deposits.
    A holder whose account takes real code loses permit only (ecrecover, no ERC-1271 fallback) and keeps approve:
    migration notice, PQ-19 INFORMATIONAL, nothing locked; the action tells holders to approve directly before moving
    to real code. No correction; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the recovered address to equal owner (no ERC-1271 path); approve is a direct call; at block 26,438,999 the vault holds no WBTC, has no shares outstanding and is not paused; migration notice PQ-19 INFORMATIONAL, nothing locked."
  claims: "853c623e805787664530e055220ade4000886e1179fb646109de9901446de1c1"
related: []
---

## What happens

This WBTC vault issues shares and is not paused; at the block it holds no WBTC and has no shares outstanding. A holder approves a spender by ECDSA permit or directly via approve. Under EIP-8151 a holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works.

## Evidence

- [ERC20.sol](https://etherscan.io/address/0x6251068f8fc3cd295a388074e36d077963e63cee#code) permit recovers the owner with ecrecover and requires the recovered address to equal the owner.
- [approve](https://etherscan.io/address/0x6251068f8fc3cd295a388074e36d077963e63cee#code) sets the caller's allowance directly, with no signature.
- [The vault](https://etherscan.io/address/0x6251068f8fc3cd295a388074e36d077963e63cee) holds no WBTC, has no shares outstanding and is not paused at the block.

## Reviewer notes

### Mechanism

Vault (src/Vault.sol line 13) inherits solmate's ERC20, which carries EIP-2612 permit; neither Vault.sol nor Strategy.sol defines or overrides permit. In lib/solmate/src/tokens/ERC20.sol, permit (lines 116-160) calls ecrecover on the EIP-712 permit digest (line 130), requires the recovered address to be non-zero and equal to the owner argument (line 154) and sets allowance[recoveredAddress][spender] = value (line 156). Under EIP-8151 ecrecover returns nothing when the owner's account has real code (an EIP-7702 delegation still recovers), so permit reverts with INVALID_SIGNER; there is no ERC-1271 fallback. approve (lines 68-74) writes allowance[msg.sender][spender] = amount (line 69), so the holder keeps the same approval power by a direct call. At block 26,438,999 the vault is not paused, totalSupply is 0, its WBTC balance is 0 and its strategy queue is empty; deposit is open to anyone (Vault.sol line 220). The owner and admin are the EOA 0x0a1f3a2c20a7e8e4470ffa52c01646e1ff4c759a (nonce 663, no code). The vault is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: read every function of Vault.sol and Strategy.sol: the only ecrecover in the verified source is solmate ERC20.permit; there is no other signature check and no ERC-1271 path.
- Ruled out: checked permit is in the deployed code: its selector 0xd505accf is present in the runtime bytecode.
- Ruled out: checked for a direct call with the same effect: approve sets allowance[msg.sender][spender] with no signature, and withdraw and redeem need no signature from the share holder.
- Ruled out: checked the state at the block: totalSupply is 0, the vault holds 0 WBTC and its queue is empty, so no share holder exists today; the vault is not paused and deposit is open, so the signed path is not closed for good.
- Ruled out: not a proxy and not upgradeable: the tool read no DELEGATECALL and empty EIP-1967 and related slots, so the code cannot be changed.
- Ruled out: the dossier has no scan, use or replay data for this address, so no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
