---
id: raidenmicrotransferchannels-1440317c-signature-rechecked
format: 2
title: Channel receivers lose paid tokens if the sender's account takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: a sender that takes real code closes on a low balance, and the receiver's signed proof fails."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  name: "RaidenMicroTransferChannels"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1440317cb15499083dee3ddf49c2bd51d0d92e33#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc5075799c8d1e286bc7dc0f285668499ddb5286d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Receivers should close open channels with the sender's latest balance proof now; open no new channels here.
evidence_level: source
checks:
- id: ecverify
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  line: 30
  has: signature_address = ecrecover(hash, v, r, s);
  says: the ECVerify library recovers a signer with ecrecover only
  for:
  - what
  - evidence-1
  - justification
- id: proof-signer
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  line: 602
  has: address signer = ECVerify.ecverify(message_hash, _balance_msg_sig);
  says: the signer of a balance proof is whatever ecverify recovers
  for:
  - what
  - evidence-1
- id: close-unsigned
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  lines: [473, 482]
  has: 'bytes32 key = getKey(msg.sender, _receiver_address, _open_block_number); require(channels[key].open_block_number > 0); require(closing_requests[key].settle_block_number == 0); require(_balance <= channels[key].deposit); // Mark channel as closed closing_requests[key].settle_block_number = uint32(block.number) + challenge_period; require(closing_requests[key].settle_block_number > block.number); closing_requests[key].closing_balance = _balance;'
  says: the sender closes in its own call with any balance it names, and a challenge period starts
  for:
  - what
  - evidence-1
  - justification
- id: coop-close
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  lines: [441, 458]
  has: 'address sender = extractBalanceProofSignature('
  says: closing on the receiver's terms needs a balance proof the sender signed
  for:
  - what
  - evidence-1
  - action
- id: withdraw-not-closing
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  line: 410
  has: require(closing_requests[key].settle_block_number == 0);
  says: a receiver cannot withdraw on a sender-signed proof once the sender has started closing
  for:
  - notes
- id: settle-wait
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  lines: [496, 502]
  has: 'require(closing_requests[key].settle_block_number > 0); // Make sure the challenge_period has ended require(block.number > closing_requests[key].settle_block_number); settleChannel(msg.sender, _receiver_address, _open_block_number, closing_requests[key].closing_balance'
  says: after the challenge period the sender settles on the balance it named
  for:
  - what
  - justification
- id: settle-pay
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  lines: [753, 757]
  has: 'uint192 receiver_remaining_tokens = _balance - withdrawn_balances[key]; require(token.transfer(_receiver_address, receiver_remaining_tokens)); // Send deposit - balance back to sender require(token.transfer(_sender_address, channel.deposit - _balance));'
  says: settling pays the receiver the closing balance and the rest of the deposit back to the sender
  for:
  - what
  - whose
- id: owner-role
  source: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  file: RaidenMicroTransferChannels.sol
  line: 124
  has: // The only role of the owner_address is to add or remove trusted contracts
  says: the owner only adds or removes trusted contracts, which open and top up channels for senders
  for:
  - admin
  - upgradeable
  - justification
- id: owner
  call: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  fn: owner_address()(address)
  is: "0xc5075799C8d1e286bc7dC0f285668499DDB5286d"
  says: the owner address
  for:
  - admin
- id: no-upgrade
  selector: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
  - justification
- id: period
  call: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  fn: challenge_period()(uint32)
  is: "8640"
  says: the receiver has 8,640 blocks to answer a sender's close
  for:
  - notes
- id: held
  call: "0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6"
  fn: balanceOf(address)(uint256)
  args:
  - "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  is: "0"
  says: the contract holds no RDN today
  for:
  - evidence-2
- id: token
  call: "0x1440317cb15499083dee3ddf49c2bd51d0d92e33"
  fn: token()(address)
  is: "0x255Aa6DF07540Cb5d3d297f0D0D4D84cb52bc8e6"
  says: the channels hold the RDN token
  for:
  - evidence-2
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "T-01a28fa9-c366-7151-88c9-12538bdf8587, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The sender's unsigned close starts the challenge, while the receiver's only answer, cooperativeClose, recovers the sender's signature; the owner only manages trusted contracts."
  claims: "0ec9d6df0429ee2dc8da8b411c909196f250ea564e795a4abec2b158f72a35a8"
related: []
---

## What happens

A sender signs rising balances for a receiver, who serves against them. The sender can start closing with any low balance it names; the receiver's only answer is a close on a balance the sender signed. If the sender takes real code, that answer fails and the sender settles on its own figure.

## Evidence

- [uncooperativeClose](https://etherscan.io/address/0x1440317cb15499083dee3ddf49c2bd51d0d92e33#code) takes the sender's balance unsigned; cooperativeClose needs the sender's signature, recovered with ecrecover.
- [The contract](https://etherscan.io/address/0x1440317cb15499083dee3ddf49c2bd51d0d92e33) holds no RDN today; its owner only manages trusted contracts and cannot change the check.

## Reviewer notes

### Mechanism

uncooperativeClose (lines 467-484) lets the sender name any balance up to the deposit and starts a challenge of challenge_period blocks (8,640). During it the receiver cannot withdraw (line 410); its answer is cooperativeClose (lines 432-459), which recovers the sender from the balance proof with ECVerify's ecrecover (lines 30, 602) and the receiver from its closing signature. Otherwise the sender settles after the period on its own balance (lines 492-504), and settleChannel pays the receiver that balance and returns the rest (lines 753-757). Under EIP-8151 a sender with real code voids every balance proof it signed: the receiver, who sends the answer, cannot vouch for it, and the sender gains by refusing.

### Checks

- Header facts: this address alone, at block 26,660,000. Version 0.2.0 of uRaiden; version 0.1.0 is a separate entry.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: it only adds or removes trusted contracts (lines 540-559), which open and top up channels; no upgrade function, and the ECVerify library is internal.
- Not part of this card: the contract holds no RDN today, so no channel has a deposit at stake now.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3739.
