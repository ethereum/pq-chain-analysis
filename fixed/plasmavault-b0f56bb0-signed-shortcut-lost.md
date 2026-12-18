---
id: plasmavault-b0f56bb0-signed-shortcut-lost
format: 2
title: TAU InfiniFi vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  name: PlasmaVault
  project:
  code: verified
  code_url: https://etherscan.io/address/0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f#code
  copies: 1
value:
  usd: 13665
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: name
  call: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  fn: name()(string)
  args: []
  is: TAU InfiniFi Pointsmax
  says: the vault's share token is named TAU InfiniFi Pointsmax
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  is: '13668216910'
  says: the vault holds 13,668.21691 USDC itself
  for:
  - what
- id: supply
  call: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  fn: totalSupply()(uint256)
  args: []
  is: '112387994310811'
  says: 1,123,879.94310811 vault shares are outstanding
  for:
  - whose
- id: assets
  call: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  fn: totalAssets()(uint256)
  args: []
  is: '1170991387812'
  says: the vault reports 1,170,991.387812 USDC of total assets
  for:
  - whose
- id: top-holder
  call: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x514c4ba193c698100ddc998f17f24bdf59c7b6fb'
  is: '45361764228492'
  says: the largest holder has 453,617.64228492 shares, about 40 percent
  for:
  - whose
- id: base
  call: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  fn: PLASMA_VAULT_BASE()(address)
  args: []
  is: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  says: the vault's base code is PlasmaVaultBase at 0x9781413b...b37b
  for:
  - evidence-1
  - what
- id: fallback
  source: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  file: contracts/vaults/PlasmaVault.sol
  lines:
  - 314
  - 322
  has: return PLASMA_VAULT_BASE.functionDelegateCall(msg.data);
  says: calls the vault does not define run in PlasmaVaultBase by delegatecall
  for:
  - evidence-1
  - what
- id: inherit
  source: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  file: contracts/vaults/PlasmaVaultBase.sol
  lines:
  - 59
  - 62
  has: ERC20PermitUpgradeable,
  says: PlasmaVaultBase brings permit and signed vote delegation
  for:
  - what
- id: ecdsa
  source: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - justification
  - what
- id: ecrecover
  source: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
- id: bysig
  source: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of whoever signed, recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 160
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate lets a holder delegate its own votes by a direct call
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on the vault by a direct call
  for:
  - action
  - evidence-2
  - what
- id: permit-revert
  call: '0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e4600000000000000000000000028fc25febc6555b7018d10cbbcde792d5f913eb70000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose signature recovers another address reverts with ERC2612InvalidSigner
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  has: 1626ba7e
  absent: true
  says: the base's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x9781413baff29db7bebdc52c475c780591c7b37b'
  has: 20c13b0b
  absent: true
  says: the base's code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0f56bb0, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (richest PlasmaVault copy in use of the removed unused vault 0xc192...3b5d).
    permit and delegateBySig run in base 0x9781...b37b with ECDSA only; approve and delegate are direct calls; 13,668.22
    USDC idle backing users'' shares (65 holders). INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; the team field is empty, as no verified line or call names one"
  claims: "5ce9b147c9d0a867366d7e1b31291c305f9f396fc359a6beb6276b92b0888f59"
related: []
---

## What happens

This TAU InfiniFi Pointsmax vault (13,668.21691 USDC held) accepts permit and delegateBySig for its shares only on the holder's ECDSA signature. A holder whose account takes real code loses both; approve and delegate stay open to it, and an EIP-7702 delegation keeps working.

## Evidence

- [PlasmaVaultBase](https://etherscan.io/address/0x9781413baff29db7bebdc52c475c780591c7b37b#code), run by delegatecall, recovers permit and delegateBySig signatures with ECDSA; no ERC-1271 branch.
- [The vault](https://etherscan.io/address/0xb0f56bb0bf13ee05fef8cd2d8df5ffdfcac7a74f#code) takes approve from any holder with no signature and rejects a permit whose signer is not the owner.

## Reviewer notes

### Mechanism

PlasmaVault (PLASMA_VAULT_BASE is an immutable) sends every call it does not define to PlasmaVaultBase 0x9781413baff29db7bebdc52c475c780591c7b37b by delegatecall when no fuse execution is running (fallback, PlasmaVault.sol lines 314-322), so the base's ERC20PermitUpgradeable and ERC20VotesUpgradeable run on the vault's own share balances. permit (OpenZeppelin 5, lines 49-72) recovers the EIP-712 digest with ECDSA.recover, which calls the precompile with no fixed gas amount, and reverts with ERC2612InvalidSigner unless the result is the owner named in the call. delegateBySig (VotesUpgradeable lines 165-184) delegates the votes of whoever signed. approve (ERC20Upgradeable lines 155-159, in the vault itself, not restricted) and delegate (lines 157-160) do the same acts for the caller with no signature. Share holders: Transfer logs of the vault from its creation (block 23,120,189) to block 26,438,999, read in 2,000-block ranges, sum to the totalSupply of 1,123,879.94310811 shares spread over 65 addresses; the largest, 0x514c4ba193c698100ddc998f17f24bdf59c7b6fb, holds 453,617.64228492. The last Transfer found is at block 26,436,159.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the base's code, and permit calls ECDSA.recover only.
- Ruled out: A stored-key or own-funds reading: the recovered address must be the owner named in the permit, or is the delegator itself, and that holder can approve or delegate directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets no fixed gas amount; the dossier lists no replay.
- Ruled out: depositWithPermit: it calls permit on the USDC asset, whose own signature check decides; it is not this vault's recovery.
- Ruled out: An unused address: the vault holds 13,668.21691 USDC and 65 addresses hold its shares (Transfer logs to the block).
- Ruled out: The filed card plasmavault-43ee0243-signed-shortcut-lost: same permit and approve pair on another base (0x7ef926cb565fde40dacaa3d5712cfb488a6964d2); this vault's base differs only in a fallback that also handles fuse callbacks, which does not change the signed paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: project ipor-fusion emptied: the code is IPOR Fusion's, but the vault's operator is not established; nothing shows IPOR controls it.
