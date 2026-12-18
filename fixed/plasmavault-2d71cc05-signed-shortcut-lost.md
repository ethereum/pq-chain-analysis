---
id: plasmavault-2d71cc05-signed-shortcut-lost
format: 2
title: srUSD looping vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  name: PlasmaVault
  code: verified
  code_url: https://etherscan.io/address/0x2d71cc054aa096a1b3739d67303f88c75b1d59dc#code
  copies: 2
  family: b4b48409746582466d19ddca562b43d0
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: name
  call: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  fn: name()(string)
  args: []
  is: Reservoir srUSD Looping Ethereum
  says: the vault's share token is named Reservoir srUSD Looping Ethereum
  for:
  - what
- id: supply
  call: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no vault shares are outstanding at the block
  for:
  - what
- id: assets
  call: '0x09d4214c03d01f49544c0448dbe3a27f768f2b34'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  is: '0'
  says: the vault holds none of its asset token
  for:
  - notes
- id: asset
  call: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  fn: asset()(address)
  args: []
  is: '0x09d4214c03d01f49544c0448dbe3a27f768f2b34'
  says: the vault's asset is the token at 0x09d4...2b34
  for:
  - notes
- id: deposit-open
  call: '0xcc9a3e8205ab60e613a044efcea5d3479187acee'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  - '0x6e553f65'
  is:
  - true
  - 0
  says: the access manager lets an arbitrary address deposit with no delay
  for:
  - notes
- id: no-proxy
  storage: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: base
  call: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  fn: PLASMA_VAULT_BASE()(address)
  args: []
  is: '0x4005d5d510fb74f1930c629e0da566ce20160791'
  says: the vault's base code is PlasmaVaultBase at 0x4005d5d5...0791
  for:
  - evidence-1
  - what
- id: fallback
  source: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  file: contracts/vaults/PlasmaVault.sol
  lines:
  - 369
  - 376
  has: return PLASMA_VAULT_BASE.functionDelegateCall(msg.data);
  says: calls the vault does not define run in PlasmaVaultBase by delegatecall
  for:
  - evidence-1
  - what
- id: inherit
  source: '0x4005d5d510fb74f1930c629e0da566ce20160791'
  file: contracts/vaults/PlasmaVaultBase.sol
  lines:
  - 62
  - 63
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable
  says: PlasmaVaultBase brings permit and signed vote delegation
  for:
  - what
- id: ecdsa
  source: '0x4005d5d510fb74f1930c629e0da566ce20160791'
  file: token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x4005d5d510fb74f1930c629e0da566ce20160791'
  file: token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - justification
  - what
- id: bysig
  source: '0x4005d5d510fb74f1930c629e0da566ce20160791'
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
  source: '0x4005d5d510fb74f1930c629e0da566ce20160791'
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
  source: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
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
  call: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on the vault by a direct call
  for:
  - action
  - evidence-2
  - what
- id: delegate-call
  call: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a plain address delegates its votes on the vault by a direct call
  for:
  - action
  - evidence-2
  - what
- id: permit-revert
  call: '0x2d71cc054aa096a1b3739d67303f88c75b1d59dc'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e46000000000000000000000000cd9100b79f9e4be91bed4ba19828431746537f160000000000000000000000001111111111111111111111111111111111111111'
  says: a permit whose signature recovers another address reverts with ERC2612InvalidSigner
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x4005d5d510fb74f1930c629e0da566ce20160791'
  has: 1626ba7e
  absent: true
  says: the base's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x4005d5d510fb74f1930c629e0da566ce20160791'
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2d71cc051, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IPOR Fusion PlasmaVault ''Reservoir srUSD Looping Ethereum'': permit and delegateBySig (in base 0x4005d5)
    are ECDSA only; approve and delegate stay open as direct calls: PQ-19 INFORMATIONAL notice. Dormant (no shares)
    but deposits stay open. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fallback delegatecalls PlasmaVaultBase whose OZ permit and delegateBySig need ECDSA.recover; permit-revert reaches the signer check, approve and delegate calls succeed; no 1271 selector"
  claims: "fadcc070f777b9a2216feb30e7226fbb285e798fa96159027ecfe4e6027c4ad9"
related: []
---

## What happens

This Reservoir srUSD Looping Ethereum vault accepts permit and delegateBySig for its shares only on the holder's ECDSA signature. A holder whose account takes real code loses both; approve and delegate stay open to it, and an EIP-7702 delegation keeps working. No shares exist at the block.

## Evidence

- [PlasmaVaultBase](https://etherscan.io/address/0x4005d5d510fb74f1930c629e0da566ce20160791#code), run by delegatecall, recovers permit and delegateBySig signatures with ECDSA; no ERC-1271 branch.
- [The vault](https://etherscan.io/address/0x2d71cc054aa096a1b3739d67303f88c75b1d59dc#code) takes approve and delegate from any address with no signature and rejects a permit whose signer is not the owner.

## Reviewer notes

### Mechanism

PlasmaVault (no EIP-1967 implementation slot; PLASMA_VAULT_BASE is an immutable) sends every call it does not define to PlasmaVaultBase 0x4005d5d510fb74f1930c629e0da566ce20160791 by delegatecall (fallback, PlasmaVault.sol lines 369-376), so the base's ERC20PermitUpgradeable and ERC20VotesUpgradeable run on the vault's own share balances. permit (OpenZeppelin 5, lines 49-72) recovers the EIP-712 digest with ECDSA.recover, which calls the precompile with no fixed gas amount, and reverts with ERC2612InvalidSigner unless the result is the owner named in the call. delegateBySig (VotesUpgradeable lines 165-184) delegates the votes of whoever signed. approve (ERC20Upgradeable lines 155-159, in the vault itself, unrestricted) and delegate (VotesUpgradeable lines 157-160) do the same acts for the caller with no signature; both succeed in a call from a plain address at the block. At the block the vault has no shares and holds no srUSD, and the access manager answers canCall true for deposit from an arbitrary address, so holders can appear later.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the base's code, and permit calls ECDSA.recover only.
- Ruled out: A stored-key or own-funds reading: the recovered address must be the owner named in the permit, or is the delegator itself, and that holder can approve or delegate directly.
- Ruled out: A failure with nobody migrating: the recovery gets no fixed gas amount; the dossier lists no replay.
- Ruled out: depositWithPermit: it calls the srUSD token's own permit, not this vault's signature check, so it is the asset's issue, not this card's.
- Ruled out: An implementation behind proxies: the EIP-1967 slot is empty and the code-sharing table lists no proxy, delegate or EIP-7702 runner of this code; this address was constructed with its own name and base.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: The team: the vault is named for Reservoir and its source names IPOR's security contact; which team acts is not established, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
