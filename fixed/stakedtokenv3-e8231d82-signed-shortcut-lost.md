---
id: stakedtokenv3-e8231d82-signed-shortcut-lost
format: 2
title: stkBBPT permit and signed delegation stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses these signed paths; the direct calls remain and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  name: StakedTokenV3
  project: biconomy
  label: 'ERC-20: Staked Bico BPT Token (stkBBPT)'
  code: verified
  code_url: https://etherscan.io/address/0xa702d79523a72bfb3b6f7e4309e5af304f067f01#code
  proxy_of: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  copies: 1
  upgradeable: 'yes'
  admin: '0x40d58e7390e939eafc232e4b221029cd90e6a4bb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use approve, delegateByType or delegate instead of permit and the signed delegations once your account has
  real code.
evidence_level: source
checks:
- id: symbol
  call: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  fn: symbol()(string)
  is: stkBBPT
  says: the token this proxy issues is stkBBPT, the staked Biconomy BPT position
  for:
  - notes
- id: tokenname
  call: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  fn: name()(string)
  is: Staked Bico BPT Token
  says: the token's own name, read from the contract at the block
  for:
  - project
- id: supply
  call: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  fn: totalSupply()(uint256)
  is: '17921286520000000000000'
  says: holders hold 17,921.28652 stkBBPT, so the staking pool is live and in use
  for:
  - whose
- id: domain
  call: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xd76e7f32a5fa8c524f84b5e97b0b0d4e1c4ad099282541124c1f0b019e63a5bd'
  says: 'the staking contract is initialized: its EIP-712 domain is set'
  for:
  - notes
- id: staked-pool
  call: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  fn: STAKED_TOKEN()(address)
  is: '0x9137F3A026Fa419a7a9a0bA8DF6601D4B0aBfd26'
  says: the token staked here is BBPT, the Balancer pool token of Biconomy's BICO/ETH pool
  for:
  - notes
- id: reward-token
  call: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  fn: REWARD_TOKEN()(address)
  is: '0xF17e65822b568B3903685a7c9F496CF7656Cc6C2'
  says: the reward token this contract pays is 0xF17e6582, the token named in Biconomy's own deployment config
  for:
  - project
- id: held
  call: '0x9137f3a026fa419a7a9a0ba8df6601d4b0abfd26'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  is: '17921286520000000000000'
  says: the contract holds 17,921.28652 BBPT, its stakers' deposits, one per stkBBPT minted
  for:
  - whose
- id: permit
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/StakedTokenV3.sol
  lines:
  - 422
  - 424
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit sets the allowance only when the signature recovers the owner named in it
  for:
  - evidence-1
  - justification
  - what
- id: deleg-sig
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/StakedTokenV3.sol
  lines:
  - 513
  - 532
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateByTypeBySig recovers the signer with ECDSA and delegates that signer's power
  for:
  - justification
  - what
- id: deleg-sig-2
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/StakedTokenV3.sol
  lines:
  - 543
  - 559
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's voting and proposal power
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/helper/ERC20.sol
  lines:
  - 141
  - 143
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: the holder approves a spender by calling approve from their own address, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deleg-direct-1
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/helper/GovernancePowerDelegationERC20.sol
  lines:
  - 32
  - 33
  has: _delegateByType(msg.sender, delegatee, delegationType);
  says: delegateByType delegates the caller's own power, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deleg-direct-2
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/helper/GovernancePowerDelegationERC20.sol
  lines:
  - 40
  - 42
  has: _delegateByType(msg.sender, delegatee, DelegationType.PROPOSITION_POWER);
  says: delegate delegates the caller's voting and proposal power, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stake
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/StakedTokenV3.sol
  lines:
  - 156
  - 170
  has: IERC20(STAKED_TOKEN).safeTransferFrom(_msgSender(), address(this), amount);
  says: staking pulls each staker's BBPT into this contract and mints the staker the stkBBPT
  for:
  - whose
- id: redeem
  source: '0xa702d79523a72bfb3b6f7e4309e5af304f067f01'
  file: contracts/StakedTokenV3.sol
  lines:
  - 194
  - 215
  has: function redeem(address to, uint256 amount) external override nonReentrant {
  says: redemption after the cooldown is a direct call that checks no signature
  for:
  - justification
- id: tx-claim
  tx: '0xfcb15f7c2ea0613defbda9d1c93e99499b5c4b50a6e20e4fdcb7e36aaf9fc156'
  to: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  ok: true
  says: a holder's call to the contract succeeded (a claimRewards call, selector 0x9a99b4f0)
  for:
  - evidence-3
- id: tx-redeem
  tx: '0x54ea6b8f2fb86422dcc8fce765ce6ac2a51777fd2f687e8c59b08b16dceeddd9'
  to: '0xe8231d82bb34b5d95de53de17b8c535ef7cfea4a'
  ok: true
  says: a holder's call to the contract succeeded (a redeem call, selector 0x1e9a6950)
  for:
  - notes
- id: team
  ref: https://github.com/bcnmy/SM-smart-contract/blob/9e911afe00924a712c1a03a0676cff7b8af56488/scripts/deploy-ethereum.ts
  says: Biconomy's own repository configures the stkBBPT staking deployment with reward token 0xF17e6582 and the
    name Staked Bico BPT Token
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
- who: r-e8231d82, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Biconomy StakedTokenV3 (stkBBPT, live EIP-1967 proxy) holds 17,921.29 BBPT backing stakers'' deposits
    and signs three paths: permit, and two signed delegations; all recover the holder''s own address with bare ecrecover
    (StakedTokenV3.sol 422/527/553), no ERC-1271 selector in the runtime, so under EIP-8151 a holder whose account
    takes real code loses the signed shortcuts while direct approve/delegate/delegateByType keep working; nothing
    locks, so the PQ-19 migration notice at INFORMATIONAL stands, users'' money. Fix: tell stakers who move to real
    code to use the direct calls; no upgrade needed. Draft''s proxy claim, holdings and project biconomy check out;
    refuter agreed.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's claims are each backed by re-run checks at block 26438999: the proxy delegates to verified StakedTokenV3, its three ecrecover sites (permit 422, delegateByTypeBySig 527, delegateBySig 553) recover the holder's own address with no ERC-1271 anywhere, and the same acts stay open through direct approve, delegateByType and delegate on the caller. The pool is live (17,921.29 stkBBPT minted 1:1 against 17,921.29 BBPT held, domain set), so the PQ-19 migration notice at INFORMATIONAL follows; nothing fails with nobody migrating."
  claims: "f5fdbf9e05f0c03841d9a04fe34ddde0e8d4a52f6f82e372a50893b4155f5408"
related: []
---

## What happens

Holders can approve a spender and delegate voting power by signature. Each signature must recover the holder's own address, so a holder whose account takes real code loses these paths; an EIP-7702 delegation still works. The same acts stay open as direct calls: approve, delegateByType, delegate.

## Evidence

- [permit](https://etherscan.io/address/0xa702d79523a72bfb3b6f7e4309e5af304f067f01#code) requires the signature to recover the owner named in it, then sets that owner's allowance.
- [delegateBySig](https://etherscan.io/address/0xa702d79523a72bfb3b6f7e4309e5af304f067f01#code) recovers the signer and delegates that signer's voting and proposal power; approve, delegateByType and delegate do the same acts with no signature.
- A holder's reward claim through the contract succeeded at block 23,591,546 ([transaction](https://etherscan.io/tx/0xfcb15f7c2ea0613defbda9d1c93e99499b5c4b50a6e20e4fdcb7e36aaf9fc156)).

## Reviewer notes

### Mechanism

The proxy delegates to StakedTokenV3 at 0xa702d79523a72bfb3b6f7e4309e5af304f067f01 (its EIP-1967 slot, read by the scaffold at the block); the cited lines are that verified implementation, the code the proxy runs. permit (StakedTokenV3.sol lines 400-424) hashes the EIP-712 digest for the owner named in the call and requires owner == ecrecover(digest, v, r, s) (line 422) before bumping the nonce and writing that owner's allowance. delegateByTypeBySig (lines 513-532) and delegateBySig (lines 543-559) recover the signatory (lines 527, 553) and delegate that signatory's voting or proposal power. The file holds three ecrecover calls and no others: stake, cooldown, redeem, immediatelyRedeemAll and claimRewards check no signature. The direct paths act on the caller: approve (helper/ERC20.sol lines 141-143) approves the caller's own spender, and delegateByType and delegate (helper/GovernancePowerDelegationERC20.sol lines 32-43) delegate the caller's power. Under EIP-8151 ecrecover returns nothing when the recovered account holds real code (an EIP-7702 delegation indicator still recovers), so a holder whose account takes real code reverts INVALID_SIGNATURE on all three, and keeps the direct paths. The staking contract is initialized (its DOMAIN_SEPARATOR is set) and holds 17,921.28652 BBPT, one per stkBBPT minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: none of the three recoveries (lines 422, 527, 553) asks the account; they compare against plain ecrecover.
- Ruled out: An EIP-7702 delegation keeps working: the change still recovers accounts whose code is a delegation indicator, so only accounts that take real code lose the paths.
- Ruled out: A closed or paused pool: the staking code has no pause, holders' 17,921.28652 BBPT still sit in the contract, and holders claimed rewards and redeemed through it (blocks 23,242,847 and 23,591,546; checks tx-claim, tx-redeem).
- Ruled out: A different root issue: the recovered address is compared with the owner named in the permit or used as the delegating account, beside direct functions for the same acts, so this is the signed-shortcut notice, not a stored or fixed signer.
- Ruled out: The implementation address 0xa702d79523a72bfb3b6f7e4309e5af304f067f01 runs the same code but was settled not affected at its own address because it was never initialized there; this card is the proxy alone, the address users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
