---
id: singleassetvault-d8969609-signed-shortcut-lost
format: 2
title: Permit approvals on vault shares stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to approve is lost, and only when a holder's account takes real code; the direct
  call works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  name: SingleAssetVault
  code: verified
  code_url: https://etherscan.io/address/0xd8969609d81d4d72dc0a4cf533178bf72788d9f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8888888888888888888888888888888888888888'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: psrc
  source: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 63
  - 64
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - what
- id: esrc
  source: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile call, with no ERC-1271 branch
  for:
  - justification
  - what
- id: apsrc
  source: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 138
  - 139
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's allowance by direct call, with no signature
  for:
  - action
  - evidence-2
  - what
- id: depsrc
  source: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  file: contracts/vaults/SingleAssetVault.sol
  line: 127
  has: function deposit(uint256 _amount, address _recipient) external whenNotPaused nonReentrant
  says: deposits stop while the vault is paused
  for:
  - what
- id: unpause
  source: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  file: contracts/vaults/SingleAssetVault.sol
  lines:
  - 98
  - 101
  has: function unpause() external { _onlyGovernance(); _unpause(); }
  says: only governance can lift the pause
  for:
  - what
- id: upg
  source: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  file: contracts/vaults/SingleAssetVault.sol
  lines:
  - 516
  - 517
  has: function _authorizeUpgrade(address) internal view override { _onlyGovernance();
  says: upgrades are authorized only for the stored governance account
  for:
  - admin
- id: mnt
  source: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  file: contracts/vaults/SingleAssetVault.sol
  line: 292
  has: _mint(_recipient, shares);
  says: the deposit path is where shares are minted
  for:
  - notes
- id: supply
  call: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding
  for:
  - what
- id: paused
  call: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  fn: paused()(bool)
  is: 'true'
  says: the vault is paused at the block
  for:
  - what
- id: tokbal
  call: '0xae1eaae3f627aaca434127644371b67b18444051'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  is: '0'
  says: the vault holds none of its YOP underlying token
  for:
  - notes
- id: gov
  call: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  fn: governance()(address)
  is: '0x8888888888888888888888888888888888888888'
  says: the stored governance account is 0x8888888888888888888888888888888888888888
  for:
  - admin
  - what
- id: govnonce
  nonce: '0x8888888888888888888888888888888888888888'
  is: 0
  says: the governance account has never sent a transaction
  for:
  - notes
- id: pok
  call: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ba9d25eac857b8c0c795c7d5aeba6d216606f17a6727c092a4424c541b47cb28d11d143fea2515dbb6d2c5abc08d9a2a0be2e4899033fa736eb9d1c28cb51072a'
  is: 0x
  says: a valid permit from a plain key is accepted at the block
  for:
  - notes
- id: astub
  call: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 'true'
  says: an account with real code can approve by direct call
  for:
  - evidence-2
  - justification
  - what
- id: e1967-slot
  storage: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so no proxy points here and the code at this address cannot be
    swapped
  for:
  - upgradeable
- id: e1967-beacon
  storage: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is empty, so no beacon serves this address either
  for:
  - upgradeable
- id: no-1271
  bytecode: '0xd8969609d81d4d72dc0a4cf533178bf72788d9f3'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the vault's runtime code, so a code-holding owner is never asked
  for:
  - evidence-1
  - justification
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
- who: r-d8969609-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-2: the author''s pstub check is vacuous as run - it reverts identically without the code override
    (my pstub-no-override), and a valid permit with real code at the owner still succeeds on today''s chain (my
    permit-code-ok), so it shows only that its signature is invalid; the sentence still holds on my esrc and no-1271
    checks, so I agree (the card was edited after this answer)'
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: YOP''s SingleAssetVault, an ERC20Permit share vault: permit recovers the signer with plain ecrecover
    and never asks the owner''s account, so a holder whose account takes real code loses permit while approve stays
    a direct call (verified from source; the runtime code has no ERC-1271 selector). PQ-19 INFORMATIONAL: the vault
    is paused since initialize, deposits are blocked, no shares are outstanding and it holds no YOP, so nothing
    breaks unless governance unpauses and a future holder then migrates unprepared; action is to approve by direct
    call first. Corrections: first refuter''s header-fact objection adopted (upgradeable no, both EIP-1967 slots
    empty); the author''s stubbed-permit check was vacuous (it reverts identically without the code override), so
    the second refuter''s control was adopted and the refusal claim now rests on the source and bytecode checks
    with a live valid-permit control. Both refuters'' verdicts hold on the settled text; verify accepted.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card claim is backed by a re-run check: permit recovers with the ecrecover precompile and requires the signer to equal the owner (psrc, esrc), the runtime code has no ERC-1271 selector so a code-holding owner is never asked (no-1271), approve works by direct call even from an account with real code (apsrc, astub), and the vault is paused with zero supply and no underlying balance (paused, supply, tokbal, depsrc, mnt). The corrected header fact upgradeable no is backed by empty EIP-1967 implementation and beacon slots (e1967-slot, e1967-beacon); the admin address is backed by governance() and _onlyGovernance (gov, upg). The prior vacuous pstub call was replaced by the source and bytecode checks; ruled_out[0] now states nothing is refused before the change, with pok as the live control. Reader-visible text uses neutral state facts only."
  claims: "0ac7a4063c3b59bf90250361816ec5313c7d13d1ebb0d4668dce170495580f9b"
related: []
---

## What happens

The vault's shares set allowances by signed permit or direct approve call; permit recovers the signer with ECDSA. A holder whose account takes real code loses permit; direct approve still works. The vault is paused, deposits are blocked, no shares are outstanding; only governance can unpause it.

## Evidence

- [permit](https://etherscan.io/address/0xd8969609d81d4d72dc0a4cf533178bf72788d9f3#code) requires the ECDSA-recovered signer to equal the owner; it never asks the owner's account itself.
- [approve](https://etherscan.io/address/0xd8969609d81d4d72dc0a4cf533178bf72788d9f3#code) sets the allowance for the calling account, so the same act stays open by a direct call.

## Reviewer notes

### Mechanism

BaseVault extends OpenZeppelin's ERC20Permit: permit hashes the Permit struct over a domain of name "y", version "1", chain id 1 and this address, recovers the signer with ECDSA's ecrecover call, requires it to equal the owner, and sets the allowance (psrc, esrc). It never asks the owner's account itself: the recovery has no ERC-1271 branch and the runtime code has no ERC-1271 selector, so a code-holding owner gets no fallback path (esrc, no-1271). Under the change the precompile returns nothing for an account with real code, so permit fails outright for such owners; an account holding only an EIP-7702 delegation still recovers and keeps permit. approve sets the allowance of the calling account and needs no signature (apsrc, astub), so the act stays open by a direct call. State at the block: initialize pauses the vault and it was never unpaused; deposits are blocked while paused (depsrc) and the deposit path is where shares are minted (mnt), so with no shares outstanding (supply) no holder exists; the vault holds no YOP (tokbal). Only governance can unpause (unpause) or authorize an upgrade (upg); that account has never sent a transaction (gov, govnonce), so the vault may still open, and a future holder would lose only the signed shortcut, never the direct one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with real code: the recovery is the ecrecover precompile alone and permit never asks the owner's account (esrc, no-1271); a valid permit is accepted at the block (pok), so nothing is refused before the change.
- Ruled out: A closed signed path: a valid permit from a plain key is accepted at the block, even with the vault paused (pok).
- Ruled out: A restart nobody can trigger: deposits are the only way shares are minted and they stop while paused (depsrc, mnt); unpausing is governance-only (unpause) and that account has never sent a transaction, so it may still act (gov, govnonce).
- Ruled out: A second signature path in the vault's own contracts: none; the only signature recovery in the verified source is permit's.
- Ruled out: Copies of this code in use elsewhere: the dossier lists none, and this address was initialized itself (its name, governance and underlying token are set), so the card is about this address.
- Ruled out: A rated finding instead of a notice: nothing fails by itself under the change; a plain key's permit is accepted today (pok), and only a holder that moves its own account to real code loses the shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
