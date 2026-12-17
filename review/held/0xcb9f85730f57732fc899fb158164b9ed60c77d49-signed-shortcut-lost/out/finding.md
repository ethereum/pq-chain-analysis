---
id: lyrasafetymodule-cb9f8573-signed-shortcut-lost
format: 2
title: stkLYRA permit and signed delegation stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses them, and approve and delegate stay open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  name: LyraSafetyModule
  project: lyra
  code: verified
  code_url: https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code
  proxy_of: '0x213062749d906f7a15156399f8dee230c28ea39a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa02a1f97d9b4e9cb2c15a00d79dc9923102efd3a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stkLYRA holders whose accounts will take real code to call approve and delegate directly; permit and
  signed delegation stop.
evidence_level: source
checks:
- id: impl
  storage: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000213062749d906f7a15156399f8dee230c28ea39a'
  says: the proxy runs the LyraSafetyModule code at 0x21306274
  for:
  - what
- id: name
  call: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  fn: name()(string)
  is: Staked Lyra
  says: the token's name is Staked Lyra
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  fn: symbol()(string)
  is: stkLYRA
  says: the token's symbol is stkLYRA
  for:
  - notes
- id: domain
  call: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x341932776686d230f8e31fdc540cd17acce44fd5ef0fe79c37ff0aea1add360b'
  says: the EIP-712 domain of permit is set, so the signed path is live at the block
  for:
  - what
- id: staked
  call: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  fn: STAKED_TOKEN()(address)
  is: '0x01ba67aac7f75f647d94220cc98fb30fcc5105bf'
  says: the staked token is the LYRA token at 0x01ba67aa
  for:
  - evidence-3
- id: lyra
  call: '0x01ba67aac7f75f647d94220cc98fb30fcc5105bf'
  fn: symbol()(string)
  is: LYRA
  says: the staked token's symbol is LYRA
  for:
  - evidence-3
- id: held
  call: '0x01ba67aac7f75f647d94220cc98fb30fcc5105bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  is: '256402873046351527453548266'
  says: the proxy holds 256,402,873.046 LYRA (18 decimals)
  for:
  - evidence-3
  - whose
- id: supply
  call: '0xcb9f85730f57732fc899fb158164b9ed60c77d49'
  fn: totalSupply()(uint256)
  is: '256402873046351527453548266'
  says: 256,402,873.046 stkLYRA are in supply, the same amount as the LYRA held
  for:
  - evidence-3
  - whose
- id: permit
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol
  line: 349
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: '@aave/aave-token/contracts/open-zeppelin/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol
  lines:
  - 456
  - 461
  has: _delegateByType(signatory, delegatee, DelegationType.VOTING_POWER);
  says: delegateBySig delegates for the ECDSA-recovered signatory, which must be non-zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-type-sig
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol
  lines:
  - 437
  - 441
  has: _delegateByType(signatory, delegatee, delegationType);
  says: delegateByTypeBySig delegates for the ECDSA-recovered signatory, which must be non-zero
  for:
  - evidence-2
  - what
- id: delegate
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: contracts/stakedToken/virtual-aave/VirtualGovernancePowerDelegationERC20.sol
  lines:
  - 39
  - 42
  has: _delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);
  says: delegate delegates both powers for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-type
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: contracts/stakedToken/virtual-aave/VirtualGovernancePowerDelegationERC20.sol
  lines:
  - 31
  - 33
  has: _delegateByType(msg.sender, delegatee, delegationType);
  says: delegateByType delegates one power for the caller without a signature
  for:
  - what
- id: stake
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol
  line: 132
  has: IERC20(STAKED_TOKEN).safeTransferFrom(msg.sender, address(this), amount);
  says: staking pulls the staker's LYRA into this contract and the staker gets stkLYRA
  for:
  - whose
- id: no1271
  selector: '0x213062749d906f7a15156399f8dee230c28ea39a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - what
- id: admin-code
  code: '0xa02a1f97d9b4e9cb2c15a00d79dc9923102efd3a'
  is: contract
  says: the proxy's admin is a contract
  for:
  - notes
- id: team
  source: '0x213062749d906f7a15156399f8dee230c28ea39a'
  file: contracts/stakedToken/LyraSafetyModule.sol
  line: 13
  has: '@author Lyra'
  says: the verified source names Lyra as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cb9f8573, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: stkLYRA SafetyModule proxy (verified source), the copy in use of the removed implementation 0x21306274
    and the family''s PQ-19 permit card: stkLYRA''s permit and delegateBySig/delegateTypeBySig recover by ECDSA
    only (the recovered signer must equal the owner, or be non-zero) with no ERC-1271 path, so holders whose accounts
    take real code lose the signed shortcuts while direct approve/delegate/delegateByType keep working — PQ-19,
    INFORMATIONAL (the row was LOW): the migration-notice shape, nothing locked. All state read at block 26,438,999:
    supply 256,402,873.046 stkLYRA held 1:1 against the LYRA deposited (users'' money), DOMAIN_SEPARATOR set (the
    signed path is live), and the proxy''s admin 0xa02a1f97 is a contract. Reader note: the author agent inserted
    the row''s take step into the local adders table as reader-80 (the adding commit was not yet on origin/main,
    so no tool could claim it) — a mechanical step matching the next sync''s record, no committed file changed.
    Refuter agreed with no objections (its own reads of the verified implementation''s ecrecover-only gates, the
    absent ERC-1271 selector, the direct approve/delegate paths, the EIP-1967 slot, the DOMAIN_SEPARATOR and the
    1:1 supply); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (349) and both signed delegations (437, 456) recover only via ecrecover, no ERC-1271 selector; direct approve/delegate use msg.sender; the domain check shows the path live at the block."
  claims: "30233cfc7cc8c2dd5278eaf2aa7e092cadf6bb44b0068ebc192929d5b06a1b7a"
related: []
---

## What happens

Staked Lyra lets a holder approve a spender or delegate voting power with an ECDSA signature that anyone can submit. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it. Direct approve and delegate calls keep working.

## Evidence

- [permit](https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code) approves only if the ECDSA-recovered address equals the owner; approve does the same for the caller.
- [delegateBySig](https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code) delegates only for the ECDSA-recovered signatory; delegate does it for the caller.
- [Staked Lyra](https://etherscan.io/address/0xcb9f85730f57732fc899fb158164b9ed60c77d49#code) runs this code and holds about 256.4M LYRA staked by its holders.

## Reviewer notes

### Mechanism

The proxy 0xcb9f8573 (EIP-1967 slot -> 0x21306274) runs LyraSafetyModule, a fork of Aave's StakedTokenV2 (symbol stkLYRA). VirtualAAVEStakedToken.permit (lines 335-352) builds the EIP-712 digest from the owner's nonce against the stored DOMAIN_SEPARATOR and requires owner == ecrecover(digest, v, r, s) (line 349) before _approve; ecrecover is the precompile called with all gas, so under EIP-8151 a holder whose account has real code reverts with INVALID_SIGNATURE and no allowance is set. delegateByTypeBySig (lines 424-442) and delegateBySig (lines 453-462) recover the signatory (lines 437, 456), require it non-zero (lines 438, 457) and delegate its voting and proposition power; a recovered zero fails the same way. Direct equivalents use msg.sender: ERC20.approve (lines 136-138), VirtualGovernancePowerDelegationERC20.delegateByType (lines 31-33) and delegate (lines 39-42); the implementation has no isValidSignature, so there is no ERC-1271 path for owners with code. At the block the domain is set (permit live) and the supply of 256,402,873.046 stkLYRA equals the LYRA held, 1:1. The proxy's admin 0xa02a1f97 is a contract and could install a different implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the implementation has no isValidSignature function (selector check) and permit and the two signed delegations compare only against ecrecover (lines 349, 437-438, 456-457).
- Ruled out: A fixed gas budget: permit and the signed delegations call the ecrecover precompile directly with all forwarded gas (lines 349, 437, 456); nothing here fails before a holder migrates, so no PQ-14 card on this address.
- Ruled out: An unused implementation: this address is the live proxy in use at the block, with 256,402,873.046 stkLYRA supply and the same LYRA held; the implementation 0x21306274 is the code behind it (its own row was removed as not in use alone).
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151, so only accounts that take real code lose the signed paths.
- Ruled out: The earlier stkLYRA proxy 0xb9619d73 (LyraSafetyModuleMigration) is a different deployment with its own settled card; this card judges this address alone. The dossier lists no other copies of this code.
- Ruled out: A sender-gas-limits card: the dossier has no replay for this row and no transaction of this token's own is known to fail on its sender's gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
