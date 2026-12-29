---
id: contributorimplementation-b0da10de-rotate-signer-before-migrating
format: 2
title: Any future sale's KYC key must stay an account without real code
status: candidate
severity: INFORMATIONAL
justification: Dormant since sale 17 ended in 2023; only a new conductor sale or an owner upgrade could reopen contributions.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0da10de05467960532413cc0557f7cffa747baf'
  name: ContributorImplementation
  code: verified
  code_url: https://etherscan.io/address/0x5586efa5674d25e0541721a977cb082cbdc54552#code
  proxy_of: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  copies: 1
  upgradeable: 'yes'
  admin: '0x870dc16249b860af63d671e02966b82ff44ac0a6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Name a KYC authority without real code in each new sale's initSale, or update the authority of a sale that
  is still open.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  lines:
  - 2667
  - 2670
  has: address key = ecrecover(hash_, v, r, s);
  says: verifySignature recovers the signer with ecrecover and compares it with the authority
  for:
  - evidence-1
  - what
- id: gate
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  line: 2718
  has: require(verifySignature(encodedHashData, sig, authority(saleId)), "unauthorized contributor");
  says: contribute requires the sale authority's signature
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  lines:
  - 2730
  - 2735
  has: SafeERC20.safeTransferFrom(
  says: contribute takes the contributor's own tokens
  for:
  - whose
- id: rotate
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  lines:
  - 3127
  - 3132
  has: require(verifyConductorVM(vm), "invalid emitter");
  says: saleAuthorityUpdated accepts only a verified message from the conductor
  for:
  - action
  - evidence-2
- id: rotate-set
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  line: 3142
  has: setNewAuthority(update.saleID, update.newAuthority);
  says: saleAuthorityUpdated stores the new authority for the sale
  for:
  - action
  - evidence-2
- id: conductor
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: conductorContract()(bytes32)
  args: []
  is: '0x000000000000000000000000529541ac13f198fa38b55128167f30ea6ac15e67'
  says: the stored conductor whose messages are accepted
  for:
  - action
  - evidence-2
- id: sale17
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: saleExists(uint256)(bool)
  args:
  - 17
  is: 'true'
  says: sale 17 exists on this contributor
  for:
  - justification
  - what
- id: sale17-time
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: getSaleTimeframe(uint256)(uint256,uint256,uint256)
  args:
  - 17
  is:
  - '1679902260'
  - '1679905800'
  - '1679908500'
  says: sale 17 ended at 1679905800 (2023-03-27)
  for:
  - action
  - justification
  - what
- id: sale17-status
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: getSaleStatus(uint256)(bool,bool)
  args:
  - 17
  is:
  - 'true'
  - 'false'
  says: sale 17 is sealed and not aborted
  for:
  - justification
  - what
- id: sale17-auth
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: authority(uint256)(address)
  args:
  - 17
  is: '0xEB15d7699592E1d8Ddab0073499B17C515AD0630'
  says: sale 17's KYC authority
  for:
  - notes
- id: sale17-auth-code
  code: '0xeb15d7699592e1d8ddab0073499b17c515ad0630'
  is: empty
  says: sale 17's authority has no code
  for:
  - notes
- id: upgrade
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  lines:
  - 2462
  - 2467
  has: _upgradeTo(newImplementation);
  says: upgrade replaces the implementation
  for:
  - justification
  - upgradeable
- id: upgrade-guard
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  line: 2522
  has: require(owner() == _msgSender(), "caller is not the owner");
  says: only the owner can upgrade
  for:
  - admin
  - justification
  - upgradeable
- id: owner
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: owner()(address)
  args: []
  is: '0x870Dc16249b860aF63d671e02966B82Ff44Ac0A6'
  says: the owner at the block
  for:
  - admin
  - justification
  - upgradeable
- id: owner-code
  code: '0x870dc16249b860af63d671e02966b82ff44ac0a6'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not a dead address
  for:
  - admin
  - justification
- id: window
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  line: 2696
  has: require(block.timestamp <= end, "sale has ended");
  says: contribute refuses contributions after the sale's end
  for:
  - justification
  - what
- id: init-guard
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  line: 2568
  has: require(verifyConductorVM(vm), "invalid emitter");
  says: initSale accepts a new sale only from a conductor message
  for:
  - action
  - justification
- id: init-window
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  line: 2600
  has: require(saleInit.saleEnd >= block.timestamp, "sale has already ended");
  says: a new sale must end in the future
  for:
  - justification
- id: initsale-authority
  source: '0x5586efa5674d25e0541721a977cb082cbdc54552'
  file: ContributorImplementation.sol
  line: 2591
  has: 'authority : saleInit.authority,'
  says: a new sale takes its authority from the conductor's initSale message
  for:
  - action
- id: no-sale-16
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: saleExists(uint256)(bool)
  args:
  - 16
  is: 'false'
  says: no sale 16 here
  for:
  - justification
- id: no-sale-18
  call: '0xb0da10de05467960532413cc0557f7cffa747baf'
  fn: saleExists(uint256)(bool)
  args:
  - 18
  is: 'false'
  says: no sale 18 here
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-b0da10de, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: the Wormhole ICCO contributor proxy takes
    contributions only on the sale''s KYC authority ECDSA signature, and the conductor can replace that authority
    by Wormhole message; dormant since sale 17 ended in 2023. The first refuter asked for the dormancy and a forward-looking
    title and action; the author made both changes, a second refuter agrees and verify_card accepted the corrected
    card.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contribute requires ecrecover to equal authority(saleId) with no ERC-1271 branch (lines 2667-2718); sale 17 is sealed and ended, and the conductor can still open new sales (2568, 2591)"
  claims: "f3e2d8c1f666b323378a367fdd6da611d18c7847391953cb7f978b2612106169"
related: []
---

## What happens

This token sale contributor accepts a contribution only with an ECDSA signature from the sale's KYC authority key. If that key's account moves to real code, contributions fail; an EIP-7702 delegation keeps working. Its sale 17 ended in March 2023 and is sealed, so contributions have stopped.

## Evidence

- [contribute](https://etherscan.io/address/0x5586efa5674d25e0541721a977cb082cbdc54552#code) requires that the recovered signer equals the sale's stored authority.
- [saleAuthorityUpdated](https://etherscan.io/address/0x5586efa5674d25e0541721a977cb082cbdc54552#code) replaces a sale's authority on a Wormhole message from the sale's conductor.

## Reviewer notes

### Mechanism

The proxy delegates to ContributorImplementation (EIP-1967 slot). contribute (line 2684) checks the sale window (lines 2695-2696), then builds the hash of conductor, sale, token index, amount, sender and prior contribution and requires verifySignature against authority(saleId) (line 2718). verifySignature recovers with ecrecover (line 2667) and compares the result with the authority (line 2670); there is no ERC-1271 branch. The authority is set per sale by initSale from a conductor message (line 2591) and can be replaced by saleAuthorityUpdated (lines 3127-3142), which accepts only a Wormhole-verified message from the stored conductor (conductor 0x529541ac13f198fa38b55128167f30ea6ac15e67 on Wormhole chain 6). The owner, an account with an EIP-7702 delegation, can also replace the implementation with upgrade (lines 2462-2467).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: verifySignature has none (lines 2648-2676).
- Ruled out: a contributor's own signature: contributors are msg.sender and sign nothing; only the KYC authority signs.
- Ruled out: claims after a sale (claimAllocation, claimExcessContribution, claimRefund) and attestContributions need no signature, so a sealed sale's contributors are not affected.
- Ruled out: other sales: saleExists is false for sale ids 0 to 16 and 18 to 120 at the block; only sale 17 exists among them.
- Ruled out: path closed for good: not shown, because initSale accepts a new sale with a new authority from a conductor message.

### Questions

- Can the conductor 0x529541ac13f198fa38b55128167f30ea6ac15e67 on Avalanche (Wormhole chain 6) still start a sale or send an authority update for this contributor? It is on another chain and was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: saleAuthorityUpdated's conductor-VAA gate re-confirmed. Holds.
