---
id: plasmavault-43ee0243-signed-shortcut-lost
format: 2
title: IPOR USDC vault holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  name: PlasmaVault
  project: ipor-fusion
  code: verified
  code_url: https://etherscan.io/address/0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2#code
  copies: 4
  family: 27135fa495022bf0b8d65d35ae66b136
value:
  usd: 11234
  whose: users
  basis: held
activity:
  txs_90d: 1438
impact: liveness
action: Tell share holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: name
  call: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  fn: name()(string)
  args: []
  is: IPOR USDC Ethereum Optimizer
  says: the vault's share token is named IPOR USDC Ethereum Optimizer
  for:
  - project
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  is: '11236479324'
  says: the vault holds 11,236.479324 USDC itself
  for:
  - what
- id: supply
  call: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  fn: totalSupply()(uint256)
  args: []
  is: '22971375289502'
  says: 229,713.75289502 vault shares are outstanding
  for:
  - whose
- id: assets
  call: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  fn: totalAssets()(uint256)
  args: []
  is: '258127961143'
  says: the vault reports 258,127.961143 USDC of total assets
  for:
  - whose
- id: base
  call: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  fn: PLASMA_VAULT_BASE()(address)
  args: []
  is: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  says: the vault's base code is PlasmaVaultBase at 0x7ef926cb...64d2
  for:
  - evidence-1
  - what
- id: fallback
  source: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  file: lib/ipor-fusion/contracts/vaults/PlasmaVault.sol
  lines:
  - 174
  - 181
  has: return PLASMA_VAULT_BASE.functionDelegateCall(msg.data);
  says: calls the vault does not define run in PlasmaVaultBase by delegatecall
  for:
  - evidence-1
  - what
- id: inherit
  source: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  file: lib/ipor-fusion/contracts/vaults/PlasmaVaultBase.sol
  line: 13
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable
  says: PlasmaVaultBase brings permit and signed vote delegation
  for:
  - what
- id: ecdsa
  source: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  file: token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  file: token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - justification
  - what
- id: ecrecover
  source: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  file: utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
- id: bysig
  source: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  file: governance/utils/VotesUpgradeable.sol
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
  source: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  file: governance/utils/VotesUpgradeable.sol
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
  source: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  file: token/ERC20/ERC20Upgradeable.sol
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
  call: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on the vault by a direct call
  for:
  - action
  - evidence-2
  - what
- id: permit-revert
  call: '0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e460000000000000000000000003f55b4f5fe71d1b53765b6ee6bdff9e1f87d947b0000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose signature recovers another address reverts with ERC2612InvalidSigner
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
  has: 1626ba7e
  absent: true
  says: the base's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x7ef926cb565fde40dacaa3d5712cfb488a6964d2'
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
- who: r-43ee0243, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IPOR Fusion PlasmaVault ''IPOR USDC Ethereum Optimizer'' (4 addresses): permit and delegateBySig
    run in the fixed base 0x7ef9...64d2 with ECDSA only (no ERC-1271); approve and delegate are direct calls; fuses
    run only through role-gated execute. 11,236.48 USDC held, 229,713.75 shares outstanding (users). LOW -> INFORMATIONAL
    PQ-19, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team ipor-fusion rests on `name`: IPOR USDC Ethereum Optimizer"
  claims: "e9dd955ca73301b5a40ef76254e1fa2411bade93a42bac3d0415011136014800"
related: []
---

## What happens

This IPOR USDC Ethereum Optimizer vault (11,236.479324 USDC held) accepts permit and delegateBySig for its shares only on the holder's ECDSA signature. A holder whose account takes real code loses both; approve and delegate stay open to it, and an EIP-7702 delegation keeps working.

## Evidence

- [PlasmaVaultBase](https://etherscan.io/address/0x7ef926cb565fde40dacaa3d5712cfb488a6964d2#code), run by delegatecall, recovers permit and delegateBySig signatures with ECDSA; no ERC-1271 branch.
- [The vault](https://etherscan.io/address/0x43ee0243ea8cf02f7087d8b16c8d2007cc9c7ca2#code) takes approve from any holder with no signature and rejects a permit whose signer is not the owner.

## Reviewer notes

### Mechanism

PlasmaVault (not upgradeable; PLASMA_VAULT_BASE is an immutable) sends every call it does not define to PlasmaVaultBase 0x7ef926cb565fde40dacaa3d5712cfb488a6964d2 by delegatecall (fallback, PlasmaVault.sol lines 174-181), so the base's ERC20PermitUpgradeable and ERC20VotesUpgradeable run on the vault's own share balances. permit (OpenZeppelin 5, lines 49-72) recovers the EIP-712 digest with ECDSA.recover, which calls the precompile with no fixed gas amount, and reverts with ERC2612InvalidSigner unless the result is the owner named in the call. delegateBySig (VotesUpgradeable lines 165-184) delegates the votes of whoever signed. approve (ERC20Upgradeable lines 155-159, in the vault itself) and delegate (lines 157-160) do the same acts for the caller with no signature. A holder whose account takes real code gets nothing back from the recovery, so its permits and signed delegations fail; its direct calls do not. The path is used: transaction 0xe7a54a3ad0cf6d5544e95be9cf55ed1bcf29460f648939eddc600f8f37091ea7 is a permit on this vault sent by its own owner 0x187a98383ee5c5331c4cc790ce24bb06d9b0517a. The vault has 229,713.75289502 shares (8 decimals) outstanding and reports 258,127.961143 USDC of total assets.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the base's code, and permit calls ECDSA.recover only.
- Ruled out: A stored-key or own-funds reading: the recovered address must be the owner named in the permit, or is the delegator itself, and that holder can approve or delegate directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets no fixed gas amount; the dossier lists no replay.
- Ruled out: An unused address: the vault holds 11,236.479324 USDC and has shares outstanding; the dossier counts 1,438 transactions to it in the 90 days to the block.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: The other 3 addresses of this code family are not judged here; the filed format-1 cards for PlasmaVaultBase (0x50f395e4..., 0xc1926c01...) describe the same permit and approve pair.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
