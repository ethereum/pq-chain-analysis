---
id: stakedtokenv3-b9c189ed-signed-shortcut-lost
format: 2
title: stkBBPT permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: approve and delegate by direct call still work, so nothing is
  locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9c189edb0cbb9f79403583235dd45fd5df603d8'
  name: StakedTokenV3
  code: verified
  code_url: https://etherscan.io/address/0x1daf717179997d862964c05609b1570ec5c96d34#code
  proxy_of: '0x1daf717179997d862964c05609b1570ec5c96d34'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1ea5a0ffb51f8dd60356e091a48d0e1256a0026d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve and delegate by direct call once their accounts take real code, or upgrade permit
  to ask ERC-1271.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x1daf717179997d862964c05609b1570ec5c96d34'
  file: contracts/StakedTokenV3.sol
  line: 404
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit accepts only an ECDSA signature whose recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: deleg-ecdsa
  source: '0x1daf717179997d862964c05609b1570ec5c96d34'
  file: contracts/StakedTokenV3.sol
  lines:
  - 535
  - 536
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig acts for the ECDSA-recovered address and rejects address(0)
  for:
  - what
- id: approve
  source: '0x1daf717179997d862964c05609b1570ec5c96d34'
  file: contracts/helper/ERC20.sol
  lines:
  - 141
  - 142
  has: _approve(_msgSender(), spender, amount);
  says: approve lets the holder set an allowance by direct call, without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x1daf717179997d862964c05609b1570ec5c96d34'
  file: contracts/helper/GovernancePowerDelegationERC20.sol
  lines:
  - 40
  - 42
  has: _delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);
  says: delegate lets the holder delegate by direct call, without a signature
  for:
  - action
  - justification
  - what
- id: stake-mint
  source: '0x1daf717179997d862964c05609b1570ec5c96d34'
  file: contracts/StakedTokenV3.sol
  lines:
  - 168
  - 169
  has: _mint(onBehalfOf, amount);
  says: stake mints stkBBPT to the staker for the BPT it deposits
  for:
  - whose
- id: impl
  storage: '0xb9c189edb0cbb9f79403583235dd45fd5df603d8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1daf717179997d862964c05609b1570ec5c96d34'
  says: the proxy runs StakedTokenV3 at 0x1daf7171
  for:
  - evidence-2
- id: domain
  call: '0xb9c189edb0cbb9f79403583235dd45fd5df603d8'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xfdd9fba057d3a617c8fba88859861b8a711e785f9d404d1b2e0da59a9fffa65d'
  says: the proxy's permit domain separator is set, so permit is usable
  for:
  - evidence-2
- id: held
  call: '0x16f8383e99c22fb33144ee9808b4ab25b06c5bb5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb9c189edb0cbb9f79403583235dd45fd5df603d8'
  is: '346290000000000000'
  says: the proxy holds 0.34629 BPT (18 decimals), the staked token
  for:
  - evidence-2
  - whose
- id: supply
  call: '0xb9c189edb0cbb9f79403583235dd45fd5df603d8'
  fn: totalSupply()(uint256)
  is: '346290000000000000'
  says: 0.34629 stkBBPT are outstanding to stakers
  for:
  - evidence-2
- id: proxy-admin
  storage: '0xb9c189edb0cbb9f79403583235dd45fd5df603d8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x1ea5a0ffb51f8dd60356e091a48d0e1256a0026d'
  says: the proxy's admin is 0x1ea5a0ff
  for:
  - action
- id: admin-owner
  call: '0x1ea5a0ffb51f8dd60356e091a48d0e1256a0026d'
  fn: owner()(address)
  is: '0x48d601d601ed4cde44dd688573e2235aea333ba2'
  says: the admin contract is owned by the Safe 0x48d601d6
  for:
  - action
- id: admin-upgrade
  selector: '0x1ea5a0ffb51f8dd60356e091a48d0e1256a0026d'
  fn: upgrade(address,address)
  says: the admin contract has an upgrade function
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b9c189ed, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: stkBBPT proxy running StakedTokenV3 (initialized; the implementation alone is unused): permit and
    delegateBySig recover with ECDSA only, no ERC-1271 path, while direct approve and delegate do the same acts.
    INFORMATIONAL PQ-19. Path live at the block (no pause or window; supply 0.34629 stkBBPT backed by 0.34629 BPT
    held). The ERC-2771 forwarder 0x84a0856b gives holders with code no other signed path (no ERC-1271 there either).
    Fix: upgrade through ProxyAdmin 0x1ea5a0ff, owned by a 3-of-3 Safe. Refuter agreed; no corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (StakedTokenV3.sol:404) and delegateBySig (535-536) accept only ecrecover, no ERC-1271; approve and delegate stay by direct call; path stated live, DOMAIN_SEPARATOR set"
  claims: "f9a3fb0a0b9ed625725a2955bd0b6bed795a4a62bf9ea16b2759b61e81821a68"
related: []
---

## What happens

This staking token lets holders approve a spender (permit) or delegate votes by ECDSA signature, and accepts no other kind. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and delegate by direct call still work.

## Evidence

- [permit](https://etherscan.io/address/0x1daf717179997d862964c05609b1570ec5c96d34#code) requires the owner to equal the ECDSA-recovered address, with no ERC-1271 call.
- The [proxy](https://etherscan.io/address/0xb9c189edb0cbb9f79403583235dd45fd5df603d8) runs that code, is initialized for permit, and holds 0.34629 BPT staked by its holders.

## Reviewer notes

### Mechanism

The proxy 0xb9c189ed (TransparentUpgradeableProxy, name Staked Bico BPT Token, symbol stkBBPT) delegates to StakedTokenV3 at 0x1daf7171. permit (StakedTokenV3.sol 382-407) checks deadline and the owner's nonce, builds the EIP-712 digest from the stored DOMAIN_SEPARATOR and requires owner == ecrecover(digest, v, r, s), then _approve. delegateBySig and delegateByTypeBySig (495-541) recover the signatory with ecrecover, reject address(0) and act for it. No ERC-1271 and no code check anywhere in the implementation. Under EIP-8151 an owner with real code recovers to nothing, so these calls revert for it. Direct paths: ERC20 approve (_msgSender) and delegate/delegateByType (msg.sender). State at the block: the path is live. permit has no pause, flag or window; its only guards are the caller's deadline and nonce. DOMAIN_SEPARATOR is set in proxy storage (slot 118; it was built with an empty name, so signatures must use that separator). initialize cannot run again (lastInitializedRevision is 1). Supply 0.34629 stkBBPT, backed by 0.34629 BPT held by the proxy. Upgrade: the EIP-1967 admin is 0x1ea5a0ff, whose owner() is the Safe 0x48d601d6 (3 owners, threshold 3); upgrade(address,address) is in its code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for owners with code: none in the implementation source; permit and both BySig functions compare only the ecrecover result.
- Ruled out: A rated issue: the signature is checked in the same call that uses it, no gas amount is fixed for the recovery, and nothing is locked, since approve, delegate, stake, redeem, cooldown and claimRewards take no signature.
- Ruled out: Unused implementation: this row is the proxy users call; its EIP-1967 implementation slot points to 0x1daf7171 and it holds the supply, read through the proxy.
- Ruled out: The ERC-2771 trusted forwarder 0x84a0856b (isTrustedForwarder true) is a second relayed path; its signature check lives in that other contract, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
