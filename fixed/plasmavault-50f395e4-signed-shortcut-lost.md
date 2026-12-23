---
id: plasmavault-50f395e4-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose share permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  name: PlasmaVault
  code: verified
  code_url: https://etherscan.io/address/0x50f395e423c9251bfdc5b16398f5c7a55d54590a#code
  copies: 5
  family: 91820723e699282cdd3bd580f3edf6ad
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Tell share holders to approve spenders with a direct approve call before they move their accounts to real
  code.
evidence_level: source
checks:
- id: name
  call: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  fn: name()(string)
  is: HYPE Basis USDC (vault-only test)
  says: the vault names itself a test vault
  for:
  - what
- id: asset
  call: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - what
- id: supply
  call: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  fn: totalSupply()(uint256)
  is: '150000000'
  says: users hold 1.5 shares of the vault at the block
  for:
  - whose
- id: route
  source: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  file: lib/ipor-fusion/contracts/vaults/PlasmaVault.sol
  line: 290
  has: return PLASMA_VAULT_BASE().functionDelegateCall(msg.data);
  says: the fallback delegate-calls unknown selectors to the base
  for:
  - evidence-2
  - what
- id: base
  storage: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  slot: '0x708fd1151214a098976e0893cd3883792c21aeb94a31cd7733c8947c13c23000'
  is: '0x00000000000000000000000080f451017066494de93943c36ce453fb98ae0b29'
  says: the base the vault delegates to is 0x80f45101...0b29
  for:
  - evidence-1
  - what
- id: inherit
  source: '0x80f451017066494de93943c36ce453fb98ae0b29'
  file: lib/ipor-fusion/contracts/vaults/PlasmaVaultBase.sol
  lines:
  - 65
  - 67
  has: ERC20PermitUpgradeable,
  says: the base inherits OpenZeppelin's ERC20 permit
  for:
  - what
- id: permit-sel
  selector: '0x80f451017066494de93943c36ce453fb98ae0b29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the base's code has permit
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0x80f451017066494de93943c36ce453fb98ae0b29'
  file: lib/ipor-fusion/node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: match
  source: '0x80f451017066494de93943c36ce453fb98ae0b29'
  file: lib/ipor-fusion/node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit requires the recovered signer to be the holder
  for:
  - evidence-1
  - what
- id: approve
  source: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  file: lib/ipor-fusion/node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the vault's approve is the plain, unrestricted ERC20 approve of the caller's own shares
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votes
  call: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  fn: PLASMA_VAULT_VOTES_PLUGIN()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no votes plugin is set, so delegateBySig is not open
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  is: '0'
  says: the vault holds no USDC itself at the block
  for:
  - notes
- id: approve-sel
  selector: '0x50f395e423c9251bfdc5b16398f5c7a55d54590a'
  fn: approve(address,uint256)
  says: the vault's own code has approve
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50f395e4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PlasmaVault (vault-only test, 1.5 shares): its fallback passes permit to the base 0x80f45101,
    whose OpenZeppelin permit accepts only an ECDSA signature from the holder, no ERC-1271; approve is not overridden
    and stays open. A holder that takes real code loses only permit: INFORMATIONAL PQ-19 (re-rated from LOW). Author
    and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the base code's permit recovers with ECDSA and matches the holder (base, ecdsa, match); the vault routes permit there and keeps approve"
  claims: "b8cd5242327ea7a8fabd9a9316a00bef8ebfeb1d1912e4e32b29f8bdaa6ae925"
related: []
---

## What happens

This test vault for USDC lets a share holder approve a spender of its shares with a signed permit, which it checks with ECDSA against the holder. A holder whose account takes real code loses this shortcut; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://sourcify.dev/server/v2/contract/1/0x80f451017066494de93943c36ce453fb98ae0b29) in the vault's base code recovers the signer with ECDSA and requires it to be the holder.
- [The vault](https://etherscan.io/address/0x50f395e423c9251bfdc5b16398f5c7a55d54590a#code) passes calls it does not define, such as permit, to that base code, and keeps a direct approve.

## Reviewer notes

### Mechanism

The vault (PlasmaVault) has no permit function of its own; its fallback (PlasmaVault.sol line 290) delegate-calls every selector that is not a Votes function, outside a fuse execution, to the base stored at slot 0x708fd115...3000, which holds 0x80f45101...0b29 at the block. The base (PlasmaVaultBase) inherits ERC20PermitUpgradeable without overriding permit; permit (ERC20PermitUpgradeable.sol lines 49-72) recovers the signer with ECDSA.recover and reverts unless it equals the owner, then approves the spender on the vault's shares. The vault's own approve is the unrestricted ERC20Upgradeable one (line 155), so a holder can always approve by a direct call. Guards on the signed path at the block: no access restriction on permit, only the caller's deadline and the holder's nonce; the path is open. The base address is written only in the initializer (PlasmaVault.sol line 1317). The vault is named as a test vault, has 1.5 shares outstanding (8 decimals) and totalAssets of 1.5 USDC, and holds no USDC itself at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares the ECDSA-recovered address with the owner and has no other branch (ERC20PermitUpgradeable.sol lines 66-69).
- Ruled out: delegateBySig: the vault routes Votes functions to a plugin, which is unset (zero address) at the block, so those calls revert and no signed delegation is open.
- Ruled out: depositWithPermit: it calls permit on USDC, so that signature is checked by USDC, not by this vault; if it fails the vault falls back to an existing USDC allowance (PlasmaVault.sol lines 624-631).
- Ruled out: a rated issue: no fixed gas amount is given to the recovery and no signature already held by another party is checked later; nothing breaks with nobody migrating.
- Ruled out: the dossier's note on slot 0x708fd115...3000: it is not an upgrade proxy slot but the vault's fixed PlasmaVaultBase pointer, set only at initialization; the address runs its own PlasmaVault code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
