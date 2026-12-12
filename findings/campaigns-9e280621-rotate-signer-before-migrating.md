---
id: campaigns-9e280621-rotate-signer-before-migrating
format: 2
title: Coinvise campaign claims stop if the trusted signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e2806219ad15f13c6303f13f3ba548bf748349e'
  name: Campaigns
  project: coinvise
  code: verified
  code_url: https://etherscan.io/address/0x3b929708ccfbd49f34497ca5a8979ff2132ce2a4#code
  proxy_of: '0x3b929708ccfbd49f34497ca5a8979ff2132ce2a4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbfd22d3da29ac1f8c35fc08f7dbd351205c1d3bf'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the trusted address with setTrustedAddress before moving the signing key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b929708ccfbd49f34497ca5a8979ff2132ce2a4'
  file: contracts/campaigns/Campaigns.sol
  lines:
  - 340
  - 347
  has: ) != trustedAddress
  says: claim recovers the signature with ECDSA and compares the result with the stored trusted address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3b929708ccfbd49f34497ca5a8979ff2132ce2a4'
  file: contracts/campaigns/Campaigns.sol
  lines:
  - 483
  - 493
  has: function setTrustedAddress(address _trustedAddress) external payable onlyOwner {
  says: the owner can store a new trusted address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: author
  source: '0x3b929708ccfbd49f34497ca5a8979ff2132ce2a4'
  file: contracts/campaigns/Campaigns.sol
  line: 16
  has: /// @author Coinvise
  says: the verified source names Coinvise as its author
  for:
  - project
  - what
- id: trusted
  storage: '0x9e2806219ad15f13c6303f13f3ba548bf748349e'
  slot: 203
  is: '0x0000000000000000000000003459793a4f7e0879054cb1c7fe53e896a9afe264'
  says: the stored trusted address is 0x3459...e264
  for:
  - justification
  - what
- id: trusted-eoa
  code: '0x3459793a4f7e0879054cb1c7fe53e896a9afe264'
  is: empty
  says: the trusted address has no code at the block, so its signatures count today
  for:
  - what
- id: owner
  call: '0x9e2806219ad15f13c6303f13f3ba548bf748349e'
  fn: owner()(address)
  is: '0x8df737904ab678b99717ef553b4efda6e3f94589'
  says: the owner that can replace the trusted address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x8df737904ab678b99717ef553b4efda6e3f94589'
  is: 898
  says: the owner has sent 898 transactions, so its key is live
  for:
  - what
- id: impl
  storage: '0x9e2806219ad15f13c6303f13f3ba548bf748349e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003b929708ccfbd49f34497ca5a8979ff2132ce2a4'
  says: the proxy runs the Campaigns code at 0x3b92...2ce2a4
  for:
  - what
- id: campaign
  call: '0x9e2806219ad15f13c6303f13f3ba548bf748349e'
  data: '0x11555dbc00000000000000000000000055e93a82c3b793fc86ae79a9a2e4d9b7da8d0ab50000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'campaigns(0x55e9...0ab5, 0): an active ETH campaign of 1 claim of 0.001 ETH, none claimed, which is the
    ETH the proxy holds'
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e2806219ad15f13c6303f13f3ba548bf748349e'
  is: '1000000000000000'
  says: the proxy holds 0.001 ETH
  for:
  - whose
- id: fees-zero
  call: '0x9e2806219ad15f13c6303f13f3ba548bf748349e'
  fn: totalClaimFees()(uint256)
  is: '0'
  says: no claim fees are held for the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9e280621, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 0.001 ETH held is the unclaimed ETH campaign 0 of manager 0x55e93a82c3b793fc86ae79a9a2e4d9b7da8d0ab5
    (totalClaimFees is 0), so value.whose should be users, not left unestablished (the card was edited after this
    answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate: the Coinvise Campaigns proxy pays a claim only
    on an ECDSA signature from the trusted address in slot 203 (no code); the live owner replaces it with setTrustedAddress,
    and managers withdraw campaigns without a signature, so nothing is locked. Correction from the refuter''s objection:
    whose set to users, since the 0.001 ETH held is the unclaimed escrow of campaign 0 of manager 0x55e9...0ab5
    and totalClaimFees is 0 (checks added); the token question dropped with it. Activity stays an open question.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: claims pay only on an ECDSA signature equal to the stored trusted address (lines 340-347, no ERC-1271), the live owner can replace it, and the 0.001 ETH held is campaign 0's unclaimed escrow with no fees held, so whose is users. A PQ-17 notice at INFORMATIONAL; activity is an open question, so it stays a candidate."
  claims: "b182ace5da774e0c3dd0a7e6816ea4e0f227f68306cf9e987bc766ee25d3c81e"
related: []
---

## What happens

This Coinvise Campaigns proxy pays a claimer from a campaign only with an ECDSA signature from one stored trusted address. If that key's account moves to real code, claims stop; an EIP-7702 delegation keeps working. The owner can set a new trusted address.

## Evidence

- [claim](https://etherscan.io/address/0x3b929708ccfbd49f34497ca5a8979ff2132ce2a4#code) recovers the claim signature with ECDSA and reverts unless it equals the stored trusted address.
- [setTrustedAddress](https://etherscan.io/address/0x3b929708ccfbd49f34497ca5a8979ff2132ce2a4#code) lets the [owner](https://etherscan.io/address/0x8df737904ab678b99717ef553b4efda6e3f94589) replace that address.

## Reviewer notes

### Mechanism

The proxy delegates to Campaigns 0x3b92...2ce2a4. claim (lines 269-370) checks the campaign, takes the claim fee, then recovers an EIP-712 Claim(campaignManager, campaignId, claimer) signature with ECDSA (lines 340-352) and reverts with InvalidAddress unless the result equals trustedAddress (storage slot 203, 0x3459...e264, an account with no code and nonce 8 at the block). Only then does it pay amountPerClaim to the caller. setTrustedAddress (lines 483-495, onlyOwner) replaces the key; the owner 0x8df7...4589 is an account with an EIP-7702 delegation and nonce 898, so it can still send transactions. The same owner holds the ProxyAdmin 0xbfd2...d3bf, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a trusted address with code: claim calls ECDSAUpgradeable.recover only (lines 340-352).
- Ruled out: funds locked by a lost signer: withdrawCampaign (lines 379-421) returns a campaign's unclaimed funds to its manager by a direct call, without a signature.
- Ruled out: a gas amount fixed in the code: the recovery goes through the library, which forwards all gas to the precompile.
- Ruled out: an unused implementation: this address is the initialized proxy (initialized flag 1, owner and trusted address set at the block); the implementation 0x3b92...2ce2a4 is not the card's address.

### Questions

- Is the proxy still used: how many claims called it in the 90 days to block 26,438,999?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
