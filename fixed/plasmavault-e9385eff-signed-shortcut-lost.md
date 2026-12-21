---
id: plasmavault-e9385eff-signed-shortcut-lost
format: 2
title: Reservoir srUSD Looping vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  name: PlasmaVault
  code: verified
  code_url: https://etherscan.io/address/0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f#code
  copies: 1
value:
  usd: 7020
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: name
  call: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  fn: name()(string)
  args: []
  is: Reservoir srUSD Looping Ethereum
  says: the vault's share token is named Reservoir srUSD Looping Ethereum
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  is: '7021749902'
  says: the vault holds 7,021.749902 USDC itself
  for:
  - what
- id: supply
  call: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  fn: totalSupply()(uint256)
  args: []
  is: '52735456728211407529631128'
  says: about 527,354.57 vault shares (20 decimals) are outstanding
  for:
  - whose
- id: assets
  call: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  fn: totalAssets()(uint256)
  args: []
  is: '617323730645845279959549'
  says: the vault reports about 617,323.73 rUSD of total assets
  for:
  - whose
- id: base
  call: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  fn: PLASMA_VAULT_BASE()(address)
  args: []
  is: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
  says: the vault's base code is PlasmaVaultBase at 0x84249464...5062
  for:
  - evidence-1
  - what
- id: fallback
  source: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  file: contracts/vaults/PlasmaVault.sol
  lines:
  - 374
  - 381
  has: return PLASMA_VAULT_BASE.functionDelegateCall(msg.data);
  says: calls the vault does not define run in PlasmaVaultBase by delegatecall
  for:
  - evidence-1
  - what
- id: inherit
  source: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
  file: contracts/vaults/PlasmaVaultBase.sol
  lines:
  - 59
  - 62
  has: ERC20PermitUpgradeable,
  says: PlasmaVaultBase brings permit and signed vote delegation
  for:
  - what
- id: ecdsa
  source: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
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
  source: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
- id: bysig
  source: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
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
  source: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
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
  source: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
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
  call: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on the vault by a direct call
  for:
  - action
  - evidence-2
  - what
- id: permit-revert
  call: '0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e46000000000000000000000000944d3617c46dd755a2ed0149854f7f7670a53e890000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose signature recovers another address reverts with ERC2612InvalidSigner
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
  has: 1626ba7e
  absent: true
  says: the base's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x84249464ca6f1591b4be126a2b531517fd7d5062'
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e9385eff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19; the old row''s LOW lowered by the author). The
    PlasmaVault ''Reservoir srUSD Looping Ethereum'' sends calls it does not define to PlasmaVaultBase 0x8424...5062
    (fixed in its code), whose permit and delegateBySig check only an ECDSA signature, with no ERC-1271 path; approve
    and delegate work directly. It has about 527,354.57 shares outstanding and holds 7,021.75 USDC. depositWithPermit
    checks the rUSD token''s own permit. Project empty (IPOR Labs only authored the base). The refuter agreed, with
    no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fallback (PlasmaVault.sol:374-381) delegatecalls PlasmaVaultBase, whose permit and delegateBySig use ECDSA.recover with no ERC-1271; direct approve and delegate succeed"
  claims: "888d71a8f20412c52488a38658d5d4de295bcfb8312b6ed801d0641322726d5a"
related: []
---

## What happens

This Reservoir srUSD Looping Ethereum vault (7,021.749902 USDC held) accepts permit and delegateBySig for its shares only on the holder's ECDSA signature. A holder whose account takes real code loses both; approve and delegate stay open to it, and an EIP-7702 delegation keeps working.

## Evidence

- [PlasmaVaultBase](https://etherscan.io/address/0x84249464ca6f1591b4be126a2b531517fd7d5062#code), run by delegatecall, recovers permit and delegateBySig signatures with ECDSA; no ERC-1271 branch.
- [The vault](https://etherscan.io/address/0xe9385eff3f937fcb0f0085da9a3f53d6c2b4fb5f#code) takes approve from any holder with no signature and rejects a permit whose signer is not the owner.

## Reviewer notes

### Mechanism

PlasmaVault keeps its base in the immutable PLASMA_VAULT_BASE (0x84249464...5062) and sends every call it does not define there by delegatecall when no fuse execution is running (fallback, PlasmaVault.sol lines 374-381), so the base's ERC20PermitUpgradeable and ERC20VotesUpgradeable run on the vault's own share balances. permit (lines 49-72 of OpenZeppelin's ERC20PermitUpgradeable) recovers the EIP-712 digest with ECDSA.recover, which calls the precompile with no fixed gas amount, and reverts with ERC2612InvalidSigner unless the result is the owner named in the call. delegateBySig (VotesUpgradeable lines 165-184) delegates the votes of whoever signed. approve (ERC20Upgradeable lines 155-159, in the vault itself, not role-restricted) and delegate (VotesUpgradeable lines 157-160) do the same acts for the caller with no signature. A holder whose account takes real code gets nothing back from the recovery, so its permits and signed delegations fail; its direct calls do not. At the block the vault has about 527,354.57 shares (20 decimals) outstanding, reports 617,323.73 rUSD of total assets, and holds 7,021.749902 USDC and 38.545 rUSD itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the base's code, and permit and delegateBySig call ECDSA.recover only.
- Ruled out: A stored-key or own-funds reading: the recovered address must be the owner named in the permit, or is the delegator itself, and that holder can approve or delegate directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets no fixed gas amount; the dossier lists no replay.
- Ruled out: An unused address: the vault has shares outstanding and reports assets at the block; the dossier holds no activity data, so no transaction count is stated.
- Ruled out: depositWithPermit: it calls permit on the asset token (rUSD), whose signature check is that token's own, not this vault's.
- Ruled out: The base 0x84249464...5062 on its own: it holds no shares and is not a card of its own; this card covers the vault that runs it.
- Ruled out: The team: the vault's verified source does not name the curator of this vault, so the project is left empty.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
