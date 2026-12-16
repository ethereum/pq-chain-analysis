---
id: ethblocklisterc20vault-c25529b4-signed-shortcut-lost
format: 2
title: Holders of shares minted at this vault implementation lose permit on real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder of shares minted here moves its account to real code; approve stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  name: EthBlocklistErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0xc25529b4ee01cc6262146433b6509e9e6e30f14a#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and move any shares minted here by direct call before your account takes real code; permit stops
  then.
evidence_level: source
checks:
- id: deposit-gate-open
  call: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  fn: deposit(address,address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  reverts_with: '0x60dd3f44'
  says: a zero-value deposit passes the keeper harvest gate and stops at the zero-assets check, so only the caller's
    value stands before the mint
  for:
  - evidence-2
  - what
- id: capacity-unlimited
  call: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  fn: capacity()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: capacity() reads type(uint256).max on this address, so no capacity check blocks a deposit
  for:
  - evidence-2
  - what
- id: deposit-mints-shares
  source: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  file: contracts/vaults/modules/VaultEnterExit.sol
  lines:
  - 162
  - 183
  has: _mintShares(to, shares);
  says: after the harvest, zero-address, zero-assets and capacity checks, _deposit mints shares to the receiver
    with no initialization or admin
  for:
  - evidence-2
  - justification
  - what
- id: permit-guard
  call: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x8ce26e94'
  says: 'a permit call with a bad signature reaches the signature check and reverts with PermitInvalidSigner (0x8ce26e94):
    no gate before it'
  for:
  - what
- id: permit-ecrecover
  source: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 99
  - 115
  has: if (recoveredAddress == address(0) || recoveredAddress != owner)
  says: permit recovers a signature with ecrecover, requires it to name the owner argument, and sets that owner's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 53
  - 58
  has: function approve(address spender, uint256 amount) public override returns (bool)
  says: the same act stays open by the direct approve call, which needs no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: init-locked
  storage: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0xffffffffffffffff'
  says: the initializer marker reads its maximum, so the setup function can never run; the deposit and permit paths
    need no setup
  for:
  - notes
- id: impl-supply
  call: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the implementation''s own token supply is 0 at the block: nobody holds shares yet, the notice is dormant'
  for:
  - notes
- id: not-a-proxy
  storage: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not itself a proxy, so the card is about this
    address alone'
  for:
  - notes
- id: manager-direct
  source: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  file: contracts/vaults/modules/VaultValidators.sol
  lines:
  - 80
  - 90
  has: msg.sender != validatorsManager_
  says: the vault's other signed path accepts the validators manager's own call, or its signature through the check
    beside it
  for:
  - notes
- id: manager-erc1271
  source: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 22
  - 27
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: that signature check falls back to ERC-1271 when the signer has code, so a manager whose account takes real
    code keeps a path
  for:
  - notes
- id: team
  source: '0xc25529b4ee01cc6262146433b6509e9e6e30f14a'
  file: contracts/base/ERC20Upgradeable.sol
  line: 13
  has: '@author StakeWise'
  says: the verified source names StakeWise as the code's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c25529b4-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: ''nobody holds its token and nothing can be moved with a permit on this address'' is
    not a closed state - deposit/receive mint shares on this address permissionlessly (harvest gate open, capacity
    unlimited; a simulated 1e15-wei deposit at the block minted 1e15 shares), so anyone can put the PQ-19 permit
    shortcut into use here at any time; the row should stay a notice stating that dormancy, not be removed as not
    affected (the card was edited after this answer)'
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakeWise EthBlocklistErc20Vault implementation running its vault code raw: a direct deposit passes
    the open harvest gate and unlimited capacity and mints the share token (simulated 1e15 wei deposit minted 1e15
    shares; supply 0 at block 26438999, so the notice is dormant), and the share token''s permit is a plain ecrecover
    with no ERC-1271 branch, so a holder whose account takes real code loses permit while approve, transfer and
    redeem stay direct. PQ-19 INFORMATIONAL: nothing breaks unless a holder migrates unprepared; action is to approve
    and move any shares minted here by direct call first. Corrections: first refuter''s removal (''setup can never
    run, nobody holds the token'') was overturned by the second refuter and by my own check that deposit mints shares
    with no setup; I verified the permit path live (bad signature reverts 0x8ce26e94 PermitInvalidSigner) and read
    the verified source (no ERC-1271 branch in permit; validators-manager path accepts the manager''s own call with
    an ERC-1271 fallback, left out of the notice). Filed as finding ethblocklisterc20vault-c25529b4-signed-shortcut-lost.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all 12 checks re-ran ok; I read the source: permit is plain ecrecover with an owner match and no ERC-1271 (ERC20Upgradeable 99-115), approve is direct (53), _deposit mints with no setup (VaultEnterExit 162-183); selectors confirm InvalidAssets 0x60dd3f44 and PermitInvalidSigner 0x8ce26e94"
  claims: "3585339b83f10a6ae794d5fb33a1d355f5c741586d30f29b171648d7f8c81448"
related: []
---

## What happens

This address runs a StakeWise vault's code directly: a deposit of ETH mints its share token. The shares' permit recovers the holder's ECDSA signature and must match the named owner. A holder whose account takes real code loses permit; approve works, and an EIP-7702 delegation still recovers.

## Evidence

- [permit](https://etherscan.io/address/0xc25529b4ee01cc6262146433b6509e9e6e30f14a#code) recovers the signature with ecrecover and requires it to name the owner argument.
- [deposit](https://etherscan.io/address/0xc25529b4ee01cc6262146433b6509e9e6e30f14a#code) mints shares to the receiver after its checks, with no setup or admin needed.
- [approve](https://etherscan.io/address/0xc25529b4ee01cc6262146433b6509e9e6e30f14a#code) sets the allowance from the caller, so the same act stays open by direct call.

## Reviewer notes

### Mechanism

deposit (VaultEnterExit.sol, lines 162-183) runs on this address with no setup: the initializer marker is at its maximum so setup can never run, but the deposit path needs none of it, the keeper harvest gate lets a call through to the zero-assets check, capacity reads type(uint256).max, and _mintShares mints the vault's share token to the receiver. The token (ERC20Upgradeable.sol, lines 99-115) is a plain ERC-20 whose permit recovers a signature with ecrecover over the EIP-712 permit hash and requires the recovered address to equal the owner argument, then sets that owner's allowance; approve sets the allowance from the caller without a signature. The supply is 0 at the block, so nobody holds shares yet. Under EIP-8151 ecrecover returns nothing for an account holding real code, so permit reverts with PermitInvalidSigner for a holder whose account takes real code, while approve, transfer and the redeem paths are direct calls and keep working; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the removal this row first carried, 'setup can never run, so nobody holds the token and nothing can be moved with a permit': not a closed state, because the deposit path mints shares to anyone with no setup or admin (a simulated funded deposit at the block minted shares)
- Ruled out: a proxy running this code: the registry does not list the address as a vault and its factory is unwhitelisted, so no proxy was deployed from it, and the study's scan names none; the card is about this address's own token only
- Ruled out: an ERC-1271 branch in permit: the verified permit has none, ecrecover is its only check (lines 99-115)
- Ruled out: the vault's other signed path, the validators manager's approval: it accepts the manager's own call and its signature check falls back to ERC-1271 for a signer with code, so it is not plainly lost and stays out of this notice
- Ruled out: a fixed gas amount on the recovery: none is set in the permit code

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
