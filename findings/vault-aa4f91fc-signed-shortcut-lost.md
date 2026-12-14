---
id: vault-aa4f91fc-signed-shortcut-lost
format: 2
title: spWETH vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only signed approvals; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780#code
  copies: 3
  family: dd13e6a3ba369ca3df8cd0ea2291f992
  upgradeable: 'no'
  admin: '0x254ea7a2862b576e4260939117a026be5fe717ad'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell spWETH holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: inherits
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: src/Vault.sol
  line: 10
  has: contract Vault is ERC4626, Owned {
  says: Vault inherits solmate ERC4626, whose permit and approve it does not override
  for:
  - justification
  - what
- id: ecdsa
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: solmate/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the built-in ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: solmate/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's other guard is the deadline the caller passes
  for:
  - notes
- id: match
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: solmate/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts with INVALID_SIGNER unless the recovered address is non-zero and equals the owner named in
    the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-recovery
  call: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature recovers zero reverts with INVALID_SIGNER
  for:
  - justification
  - what
- id: approve
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: solmate/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve succeeds
  for:
  - justification
  - what
- id: redeem-allowance
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: solmate/mixins/ERC4626.sol
  lines:
  - 101
  - 103
  has: uint256 allowed = allowance[owner][msg.sender];
  says: redeem by a spender spends the owner's share allowance
  for:
  - notes
- id: withdraw-allowance
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: solmate/mixins/ERC4626.sol
  lines:
  - 81
  - 83
  has: uint256 allowed = allowance[owner][msg.sender];
  says: withdraw by a spender spends the owner's share allowance
  for:
  - notes
- id: name
  call: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  fn: name()(string)
  is: Spicy Wrapped Ether
  says: the share token's name is Spicy Wrapped Ether
  for:
  - what
- id: symbol
  call: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  fn: symbol()(string)
  is: spWETH
  says: the share token's symbol is spWETH
  for:
  - what
- id: supply
  call: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  fn: totalSupply()(uint256)
  is: '91429530921589672921'
  says: about 91.43 spWETH exist at the block
  for:
  - what
- id: asset
  call: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  fn: asset()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the vault's asset is WETH
  for:
  - notes
- id: total-assets
  call: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  fn: totalAssets()(uint256)
  is: '96690000000000000000'
  says: the vault counts 96.69 WETH of assets
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  is: '0'
  says: the vault holds 0 WETH itself
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  is: '0'
  says: the vault holds 0 ETH
  for:
  - notes
- id: total-assets-src
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: src/Vault.sol
  line: 49
  has: return idle() + strategist_assets;
  says: totalAssets is the vault's own asset balance plus the value the strategist records
  for:
  - notes
- id: strategist-value
  source: '0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780'
  file: src/Vault.sol
  lines:
  - 57
  - 60
  has: strategist_assets = new_value;
  says: the strategist sets the value it records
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
- who: r-aa4f91fc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault (spWETH, Spicy Wrapped Ether) at 0xaa4f91fc inherits solmate ERC4626/ERC20. permit recovers
    the signer with plain ecrecover and requires a non-zero recovered address equal to owner (INVALID_SIGNER otherwise);
    no ERC-1271 path. approve sets the caller''s own allowance with no signature, and a direct call to it succeeds
    at block 26438999. Shares can be changed only by redeploying the code (not upgradeable). The contract is live
    at block 26438999: permit has no pause; totalSupply is 91.43 spWETH; totalAssets is 96.69 WETH, which is the
    vault''s own 0 WETH plus a value the strategist records; the vault holds 0 ETH. Rating: INFORMATIONAL migration
    notice, PQ-19 signed-shortcut-lost (permit is lost for holders whose accounts take real code; EIP-7702 delegations
    still work). The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks confirm live ECDSA-only permit and surviving direct approve, matching PQ-19; balances and asset accounting are supported, with no duplicate."
  claims: "2f11615aa8af39b613ff58bbf7453e161e270fb5ce2c33674904a3a7f82dd566"
related: []
---

## What happens

spWETH vault shares (about 91.43 exist at the block) can be approved by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xaa4f91fc71ac0d07d57012f3fb002c08dabdc780#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Vault inherits solmate ERC4626, whose share token is solmate ERC20, and Owned; it overrides neither permit nor approve. permit (ERC20.sol lines 116-160) checks the caller's deadline (line 125), builds the EIP-712 digest with the owner's nonce, recovers it with the built-in ecrecover (line 130) and requires the recovered address to be non-zero and equal to owner (line 154) before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts with INVALID_SIGNER, the revert a call with an all-zero signature gets at the block. approve (lines 68-74) sets the caller's own allowance with no signature; a direct call returns true at the block. An allowance lets the spender redeem or withdraw the owner's shares (ERC4626.sol lines 81-83, 101-103). State at block 26,438,999: the asset is WETH; totalSupply is 91,429,530,921,589,672,921 share units; totalAssets is 96.69 WETH, the vault's own WETH balance (0) plus the value its strategist records (Vault.sol lines 49, 57-60).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20.sol lines 116-160).
- Ruled out: a closed path: permit carries no pause or flag, only the caller's deadline and the signature (lines 125, 154), and about 91.43 spWETH exist at the block.
- Ruled out: a rated issue: the recovery is the built-in ecrecover with all gas (line 130), and no other party holds a permit that the vault checks later; nothing breaks with nobody migrating.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
