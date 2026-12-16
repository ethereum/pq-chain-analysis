---
id: claimcampaigns-8a2725a6-signed-shortcut-lost
format: 2
title: Token claimers lose relayed claims once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a claimer that moves its account to real code; that claimer can still claim by a
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  name: ClaimCampaigns
  label: 'Hedgey Finance: Token Claims (ClaimCampaigns)'
  code: verified
  code_url: https://etherscan.io/address/0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6#code
  copies: 3
  family: b107b9e5a1c4e28db1cdd9c6e71d4dd5
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Tell claimers whose accounts will take real code to claim by a direct call; signed claims stop working for
  them.
evidence_level: source
checks:
- id: sig-recover
  source: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  file: contracts/ClaimCampaigns.sol
  line: 319
  has: address signer = ECDSA.recover(
  says: claimWithSig recovers the claim signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sig-match
  source: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  file: contracts/ClaimCampaigns.sol
  line: 329
  has: require(signer == claimer, 'invalid claim signature');
  says: the recovered address must be the claimer named in the call
  for:
  - evidence-1
  - justification
  - what
- id: direct-claim
  source: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  file: contracts/ClaimCampaigns.sol
  line: 270
  has: function claim(bytes16 campaignId, bytes32[] calldata proof, uint256 claimAmount) external payable forwardEth
    nonReentrant {
  says: claim takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-pay
  source: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  file: contracts/ClaimCampaigns.sol
  line: 274
  has: _claimUnlockedTokens(campaignId, proof, msg.sender, claimAmount);
  says: claim runs the same internal claim for the caller
  for:
  - action
  - evidence-2
- id: pay-claimer
  source: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  file: contracts/ClaimCampaigns.sol
  line: 535
  has: TransferHelper.withdrawTokens(campaign.token, claimer, claimAmount);
  says: an unlocked claim sends the tokens to the claimer
  for:
  - what
- id: cancel-refund
  source: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  file: contracts/ClaimCampaigns.sol
  line: 258
  has: TransferHelper.withdrawTokens(campaign.token, msg.sender, campaign.amount);
  says: a cancelled campaign returns what is left to its manager
  for:
  - notes
- id: code
  code: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  is: contract
  bytes: 17155
  says: the address runs this contract's code
  for:
  - notes
- id: no-1271
  bytecode: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - notes
- id: no-pause
  selector: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  fn: paused()
  absent: true
  says: the contract has no pause
  for:
  - what
- id: open-campaign
  call: '0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6'
  fn: campaigns(bytes16)(address,address,uint256,uint256,uint256,uint8,bytes32,bool)
  args:
  - '0x431f05ff38d04f86a30665d8d511d3c0'
  is:
  - '0xebe7843c81cc3c5b2fc526f688d8f58e99be0276'
  - '0x526526528f35ac738177003b8773b402b8df8143'
  - 1341138709736960000000000
  - 1781787600
  - 1814461200
  - 0
  - '0x3eb2c216b36f2285b88b38ea4ca07b2794fb88aae16d8357e3f5e4369dac3ef5'
  - false
  says: a campaign with unclaimed tokens, unlocked and not delegating, runs from 2026-06-18 to 2027-07-01
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a2725a6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Token claimers lose relayed claims once
    their accounts take real code; claim stays open; live (an open campaign holds tokens). The refuter agreed; the
    card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithSig recovers with ECDSA and requires signer == claimer (lines 319, 329); claim pays msg.sender by the same internal path (270-274); a live campaign was read at the block"
  claims: "584887cb52a610e0af12f9e1ca2afa5c67adf09fa42b01dd9cf6728a631ee4b1"
related: []
---

## What happens

This contract pays campaign token claims to listed wallets. A relayer can claim with the wallet's ECDSA signature, or the wallet claims directly. A wallet that takes real code loses the signed claim; an EIP-7702 delegation keeps working. A campaign is open for claims at the block, until July 2027.

## Evidence

- [claimWithSig](https://etherscan.io/address/0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6#code) recovers the signer with ECDSA and requires it to be the claimer.
- [claim](https://etherscan.io/address/0x8a2725a6f04816a5274ddd9feadd3bd0c253c1a6#code) does the same claim for the caller with no signature.

## Reviewer notes

### Mechanism

claimWithSig (lines 309-336) checks expiry, that the claimer has not claimed and that the campaign is not delegating, recovers the EIP-712 signature with ECDSA (line 319), requires it to equal the claimer argument (329), uses the claimer's nonce (330), then pays through _claimUnlockedTokens or _claimLockedTokens, which check the campaign window, the Merkle proof and the amount left, and pay the claimer. claimMultipleWithSig (338-378) and claimAndDelegateWithSig (423-471) do the same. Their direct twins claim, claimMultiple and claimAndDelegate do the same acts for msg.sender. There is no contract-wide pause or owner; each campaign has its own start, end and amount. At the block campaign 0x431f05ff38d04f86a30665d8d511d3c0 holds unclaimed tokens, is unlocked and not delegating, and runs from 2026-06-18 to 2027-07-01, so the signed path is live; its manager can cancel it, and anyone can start new campaigns.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for claimers with code: the source never calls isValidSignature and the code lacks its selector.
- Ruled out: a stored signer: the recovered address is compared with the claimer in the call, so there is nothing to rotate.
- Ruled out: a lock: delegating campaigns reject claim but accept the direct claimAndDelegate; its token delegateBySig runs only when the claimer is not already delegated (line 569), and that signature is the token's check, not this contract's.
- Ruled out: an implementation used only through proxies: no proxy slot here and the address is called directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
