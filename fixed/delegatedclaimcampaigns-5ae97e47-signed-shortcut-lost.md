---
id: delegatedclaimcampaigns-5ae97e47-signed-shortcut-lost
format: 2
title: Claimers whose accounts take real code lose signed, relayed claims
status: confirmed
severity: INFORMATIONAL
justification: Only claimers who move their accounts to real code lose the signed claim; the direct claim still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  name: DelegatedClaimCampaigns
  code: verified
  code_url: https://etherscan.io/address/0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 74
impact: liveness
action: Tell claimers to claim by a direct call, not a signed claim, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa-1
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  line: 277
  has: address signer = ECDSA.recover(
  says: claimWithSig recovers the signer of the EIP-712 claim with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-1
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  line: 287
  has: require(signer == claimer, 'invalid claim signature');
  says: the recovered address must be the claimer named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-multi
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  lines:
  - 306
  - 324
  has: require(signer == claimer, 'invalid claim signature');
  says: claimMultipleWithSig recovers with ECDSA and requires the claimer
  for:
  - what
- id: ecdsa-deleg
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  lines:
  - 393
  - 411
  has: require(signer == claimer, 'invalid claim signature');
  says: claimAndDelegateWithSig recovers with ECDSA and requires the claimer
  for:
  - what
- id: direct
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  line: 228
  has: function claim(bytes16 campaignId, bytes32[] calldata proof, uint256 claimAmount) external nonReentrant {
  says: claim takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-locked
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  lines:
  - 231
  - 235
  has: _claimLockedTokens(campaignId, proof, msg.sender, claimAmount);
  says: claim pays the caller's own allocation through the same internal functions as claimWithSig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-multi
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  lines:
  - 242
  - 258
  has: _claimLockedTokens(campaignIds[i], proofs[i], msg.sender, claimAmounts[i]);
  says: claimMultiple is the direct twin of claimMultipleWithSig
  for:
  - action
  - evidence-2
- id: direct-delegate
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  lines:
  - 345
  - 370
  has: _claimLockedAndDelegate(campaignId, proof, msg.sender, claimAmount, delegatee);
  says: claimAndDelegate is the direct twin of claimAndDelegateWithSig
  for:
  - action
  - evidence-2
- id: window
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  lines:
  - 523
  - 526
  has: require(campaign.end > block.timestamp, 'campaign ended');
  says: a locked claim needs the campaign started, not ended and funded
  for:
  - evidence-3
  - what
- id: no-admin
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  line: 21
  has: contract DelegatedClaimCampaigns is ERC721Holder, ReentrancyGuard, EIP712, Nonces {
  says: the contract inherits no owner, pause or upgrade logic
  for:
  - notes
- id: open-create
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  line: 147
  has: function createUnlockedCampaign(bytes16 id, Campaign memory campaign, uint256 totalClaimers) external nonReentrant
    {
  says: anyone can open a new campaign
  for:
  - notes
- id: cancel
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  lines:
  - 208
  - 216
  has: require(campaign.manager == msg.sender, '!manager');
  says: a campaign's manager can cancel it and take back what is left
  for:
  - notes
- id: fund
  source: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  file: contracts/DelegatedClaimCampaigns.sol
  line: 198
  has: TransferHelper.transferTokens(campaign.token, msg.sender, address(this), campaign.amount);
  says: the tokens held are deposited by the campaign's creator for its claimers
  for:
  - notes
- id: no-1271
  bytecode: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the deployed code
  for:
  - evidence-1
  - what
- id: no-1271-shl
  bytecode: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
  - what
- id: camp
  call: '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  fn: campaigns(bytes16)(address,address,uint256,uint256,uint256,uint8,bytes32,bool)
  args:
  - '0x104bf79f85a24a0f8b6c3f8d07808cc9'
  is:
  - '0x42565f5d8a3efc5c80bb7ac0f8f646a82d4b434f'
  - '0xbaac2b4491727d78d2b78815144570b9f2fe8899'
  - 1406788951208268700000000000
  - 1730548800
  - 2046081600
  - 1
  - '0xf9500f0c39344724f493c0e70fa6cc14f5996f1c1e7b1e13f49471124b4a0b40'
  - false
  says: campaign 0x104bf79f... is a locked, non-delegating campaign with tokens left, starting 1730548800 and ending
    2046081600
  for:
  - evidence-3
  - what
- id: bal
  call: '0xbaac2b4491727d78d2b78815144570b9f2fe8899'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412'
  is: 1406788951208268700000000000
  says: the contract holds the campaign's remaining DOG tokens
  for:
  - evidence-3
  - what
- id: ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is after the campaign start and before its end
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ae97e47, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Claimers whose accounts take real code
    lose signed, relayed claims. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the three *WithSig functions require ECDSA signer == claimer (287, 324, 411), no 1271; claim, claimMultiple, claimAndDelegate are msg.sender twins; campaign 0x104bf79f is open and funded"
  claims: "5ce1bec75662ac29a40aaa3cea9dd0fc84c836c2e75dc0713e5441d2b302a1c1"
related: []
---

## What happens

Claimers of this contract's token campaigns claim directly or sign an ECDSA claim that anyone can submit. If a claimer's account takes real code, signed claims fail; an EIP-7702 delegation still works, and direct claims stay open. At least one funded campaign is still open.

## Evidence

- [claimWithSig](https://etherscan.io/address/0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412#code) recovers the signer with ECDSA and requires it to be the claimer; the code has no ERC-1271 path.
- [claim](https://etherscan.io/address/0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412#code) pays the caller's own allocation unsigned; claimMultiple and claimAndDelegate match the other signed claims.
- Campaign 0x104bf79f… of the [contract](https://etherscan.io/address/0x5ae97e4770b7034c7ca99ab7edc26a18a23cb412#code) has started, has not ended and still holds tokens to claim.

## Reviewer notes

### Mechanism

claimWithSig (lines 267-294), claimMultipleWithSig (296-336) and claimAndDelegateWithSig (381-429) hash an EIP-712 claim, recover it with OpenZeppelin ECDSA.recover (lines 277, 306, 393) and require the result to equal the claimer named in the call (287, 324, 411), then spend the claimer's nonce and pay the claimer through the same internal functions as the direct path. claim (228-236), claimMultiple (242-259) and claimAndDelegate (345-370) do the same acts for msg.sender without a signature. Guards on the signed path: per-claimer claimed flag (274), the signature's expiry (276) and nonce (288), the campaign's start, end and remaining amount (453-456, 523-526), the delegating flag (275; false for campaign 0x104bf79f…), and for locked campaigns the locker allowance check (565). No contract-wide owner, pause or upgrade: the contract inherits only ERC721Holder, ReentrancyGuard, EIP712 and Nonces (line 21). A campaign's manager can cancel it (208-219); anyone can create a new campaign (147, 172), so the signed path is never closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for claimers with code: the source uses ECDSA.recover only and the runtime code has neither the ERC-1271 selector nor its shifted form.
- Ruled out: a lost act: every signed claim has a direct twin for msg.sender; for an unlocked delegating campaign claimAndDelegate skips the token's own signed delegation when the claimer already delegated to that delegatee (lines 496-497).
- Ruled out: not in use: campaign 0x104bf79f… is open (started, not ended, not delegating, so claimWithSig serves it) and its remaining tokens are held here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
