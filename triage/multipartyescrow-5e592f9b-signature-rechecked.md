---
id: multipartyescrow-5e592f9b-signature-rechecked
format: 2
title: "A channel sender can void a service provider's signed payment claim"
status: candidate
severity: CRITICAL
justification: "No update path: a provider who relied on a signed payment message loses it once the sender or signer has code."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5e592f9b1d303183d963635f895f0f0c48284f4e"
  name: "MultiPartyEscrow"
  project: singularitynet
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e592f9b1d303183d963635f895f0f0c48284f4e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 22
  last: 2026-09-20
impact: funds-loss
action: "Publish a migration cutoff for signed payment messages; move channels to an escrow that verifies post-quantum signatures."
evidence_level: source
primitive: ecrecover
checks:
- id: code
  code: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  is: contract
  bytes: 7411
  says: the address runs 7,411 bytes of contract code
  for: [what, notes]
- id: no-upgrade
  selector: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for: [notes]
- id: claim-recovery
  source: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  file: MultiPartyEscrow.sol
  lines: [913, 925]
  has: signAddress == channel.signer || signAddress == channel.sender
  says: channelClaim recovers the signature and requires it to be the channel's signer or sender before paying
  for: [what, evidence-1, justification]
- id: claim-recipient-only
  source: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  file: MultiPartyEscrow.sol
  lines: [916, 918]
  has: require(msg.sender == channel.recipient, "Invalid recipient")
  says: only the channel's recipient may call channelClaim
  for: [what, evidence-1]
- id: claim-message
  source: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  file: MultiPartyEscrow.sol
  lines: [921, 922]
  has: "__MPE_claim_message"
  says: the signed message binds the contract, the channel id, its nonce and the planned amount
  for: [what, notes]
- id: claim-credit
  source: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  file: MultiPartyEscrow.sol
  lines: [927, 929]
  has: balances[msg.sender] = balances[msg.sender].add(actualAmount)
  says: the claimed amount is credited to the caller, the recipient
  for: [what, evidence-1]
- id: refund-after-expiry
  source: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  file: MultiPartyEscrow.sol
  lines: [986, 991]
  has: require(block.number >= channels[channelId].expiration, "Claim called too early.")
  says: the sender can reclaim a channel's funds only after its expiration
  for: [what, justification, notes]
- id: token
  call: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  fn: token()(address)
  is: '0x5b7533812759b45c2b44c19e320ba2cd2681b542'
  says: the escrow's token is the SingularityNET token contract
  for: [notes]
- id: token-name
  call: '0x5b7533812759b45c2b44c19e320ba2cd2681b542'
  fn: name()(string)
  is: "SingularityNET Token"
  says: the token names the team on chain
  for: [project]
- id: escrow-balance
  call: '0x5b7533812759b45c2b44c19e320ba2cd2681b542'
  fn: balanceOf(address)(uint256)
  args: ['0x5e592f9b1d303183d963635f895f0f0c48284f4e']
  is: 4245477244387
  says: the escrow holds 42,454.77244387 AGIX at the block (8 decimals)
  for: [evidence-2, notes]
- id: channel-count
  call: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  fn: nextChannelId()(uint256)
  is: 160
  says: 160 channels have been opened
  for: [evidence-2, what, notes]
- id: channel-150
  call: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  fn: channels(uint256)(uint256,address,address,address,bytes32,uint256,uint256)
  args: [150]
  is: [0, '0xedfb9c1e6c4ac9a2333552c5f52a0acaeb555ea8', '0xedfb9c1e6c4ac9a2333552c5f52a0acaeb555ea8', '0xd1c9246f6a15a86bae293a3e72f28c57da6e1dcd', '0x9d97456f2525a567ceb939f45a9242a4ab50013ad4ea0c73e969fdcc00b69a7a', 100000000, 3333333333]
  says: channel 150 is open at the block with 1 AGIX of value and an expiration far in the future
  for: [what, evidence-2, notes]
- id: claim-bad-sig
  call: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  fn: channelClaim(uint256,uint256,uint256,uint8,bytes32,bytes32,bool)
  args: [150, 1, 1, 27, '0x0000000000000000000000000000000000000000000000000000000000000001', '0x0000000000000000000000000000000000000000000000000000000000000001', false]
  from: '0xd1c9246f6a15a86bae293a3e72f28c57da6e1dcd'
  reverts_with: "Invalid signature"
  says: a claim from the recipient with a signature from another key reverts on the signature check
  for: [what, justification, action, notes]
- id: claim-not-recipient
  call: '0x5e592f9b1d303183d963635f895f0f0c48284f4e'
  fn: channelClaim(uint256,uint256,uint256,uint8,bytes32,bytes32,bool)
  args: [150, 1, 1, 27, '0x0000000000000000000000000000000000000000000000000000000000000001', '0x0000000000000000000000000000000000000000000000000000000000000001', false]
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: "Invalid recipient"
  says: an account other than the recipient cannot claim
  for: [what, notes]
- id: signer-code
  code: '0xedfb9c1e6c4ac9a2333552c5f52a0acaeb555ea8'
  is: empty
  says: the account recorded as channel 150's sender and signer is without code at the block
  for: [notes]
sources:
- who: "skylenet:T-01a29392-e610-7462-b8ab-21905d1c5bd5"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29392-e610-7462-b8ab-21905d1c5bd5, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: channelClaim (MultiPartyEscrow.sol:924-925) recovers the channel signer's or sender's signature before paying the recipient, whose only path to channel value it is; a signer or sender with code voids it"
  claims: "ce2d9fcaa2d049e6eddfaec0d3194d543b863cd59eabc3739ca8b39447df3bfd"
related: []
---

## What happens

The escrow holds deposits for payment channels. A provider delivers services off chain and holds the payer's signed claim message; the claim call recovers the channel signer's or sender's signature before paying the recipient. If that account has code, every claim reverts and the payment is lost.

## Evidence

- [The verified source](https://etherscan.io/address/0x5e592f9b1d303183d963635f895f0f0c48284f4e#code) recovers the channel signer's or sender's signature in channelClaim (lines 913-925) and pays only the recipient.
- [The escrow on Etherscan](https://etherscan.io/address/0x5e592f9b1d303183d963635f895f0f0c48284f4e) holds 42,454.77244387 AGIX at the block; 160 channels have been opened and some still hold value.

## Reviewer notes

### Mechanism

MultiPartyEscrow holds an ERC-20 for two-party payment channels. A sender opens a channel naming a recipient and a signer that may act for it; the channel records value and an expiration block. The recipient delivers services off chain and collects signed claim messages, "__MPE_claim_message" over (this, channelId, channel.nonce, plannedAmount). channelClaim (lines 913-943) is the recipient's only way to move channel value: it requires the caller to be the recipient (line 918), recovers the signature (line 924) and requires the recovered address to be the channel's signer or sender (line 925), then credits the claimed amount to the recipient's balance (line 929). If the signer's or sender's account has real code at claim time, recovery fails and the claim reverts; the value stays until expiration, when the sender alone can reclaim it (channelClaimTimeout, lines 986-993). channelExtend only moves the expiration forward, so the sender cannot take a channel's funds back before its expiration: moving the account to code adds the power to void unclaimed signed claims. The recipient has no path to channel funds without the signature: deposit, withdraw and transfer touch only a user's own balance. The claim accepts the signature of the recorded signer or of the sender, so the loss follows either account's migration. openChannelByThirdParty's recovery and the channel's opening happen in one call, so it is not this pattern.

### Checks

- Header facts: this address alone at block 26,660,000; 7,411 bytes; not a proxy and no upgrade selector; owner() and admin() give no answer; the source names no owner or admin.
- The verified source shows the recovery and its comparison to the stored signer or sender, the recipient-only call, the credit to the caller, the message format, and the sender's refund waiting for the channel's expiration.
- A claim call from the recipient with a signature from another key reverts with "Invalid signature"; from another account it reverts with "Invalid recipient".
- At the block the escrow's token is the SingularityNET token, the escrow holds 42,454.77244387 AGIX, 160 channels have been opened, and channel 150 is open with 1 AGIX of value and expiration 3333333333; its recorded sender and signer is an account without code.
- Ruled out: a proxy or upgrade path; an owner or admin in the source; a path from a channel's funds to the recipient that needs no signature.
- The balance beyond the sampled channel values sits in per-user balances, which only their owner can withdraw; how much of it is pledged to live channels was not summed.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: judged for discover task #4006 (ranks 2,001-3,900 of the #3905 worklist).

### Questions

- Does the same code run at other addresses? Copies were not swept.
- How much of the escrow's balance is pledged to live channels? Only channels 150, 155, 158 and 159 were read.
