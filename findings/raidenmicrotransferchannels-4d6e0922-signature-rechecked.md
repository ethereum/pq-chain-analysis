---
id: raidenmicrotransferchannels-4d6e0922-signature-rechecked
format: 2
title: Channel receivers lose paid tokens if the sender's account takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: a sender that takes real code closes on a low balance, and the receiver's newer proof fails."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  name: "RaidenMicroTransferChannels"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d6e0922e6b703f0fdf92745343a9b83eb656402#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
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
  source: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  file: RaidenMicroTransferChannels.sol
  line: 30
  has: signature_address = ecrecover(hash, v, r, s);
  says: the ECVerify library recovers a signer with ecrecover only
  for:
  - what
  - evidence-1
  - justification
- id: proof-signer
  source: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  file: RaidenMicroTransferChannels.sol
  line: 250
  has: address signer = ECVerify.ecverify(message_hash, _balance_msg_sig);
  says: the signer of a balance proof is whatever ecverify recovers
  for:
  - what
  - evidence-1
- id: close-branches
  source: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  file: RaidenMicroTransferChannels.sol
  lines: [341, 347]
  has: 'address sender = verifyBalanceProof(_receiver_address, _open_block_number, _balance, _balance_msg_sig); if(msg.sender == _receiver_address) { settleChannel(sender, _receiver_address, _open_block_number, _balance); } else { require(msg.sender == sender); initChallengePeriod(_receiver_address, _open_block_number, _balance);'
  says: the sender starts a challenge on its own signed proof; the receiver closes at once only with a sender-signed proof
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: settle-wait
  source: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  file: RaidenMicroTransferChannels.sol
  lines: [412, 418]
  has: 'require(closing_requests[key].settle_block_number > 0); // Make sure the challenge_period has ended require(block.number > closing_requests[key].settle_block_number); settleChannel(msg.sender, _receiver_address, _open_block_number, closing_requests[key].closing_balance'
  says: after the challenge period the sender settles on the balance it closed with
  for:
  - what
  - justification
- id: settle-pay
  source: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  file: RaidenMicroTransferChannels.sol
  lines: [525, 528]
  has: 'require(token.transfer(_receiver_address, _balance)); // Send deposit - balance back to sender require(token.transfer(_sender_address, channel.deposit - _balance));'
  says: settling pays the receiver the closing balance and the rest of the deposit back to the sender
  for:
  - what
  - whose
- id: period
  call: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  fn: challenge_period()(uint32)
  is: "8640"
  says: the receiver has 8,640 blocks to answer a sender's close
  for:
  - notes
- id: held
  call: "0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6"
  fn: balanceOf(address)(uint256)
  args:
  - "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  is: "200000000000000"
  says: the contract holds 0.0002 RDN of channel deposits
  for:
  - evidence-2
  - whose
- id: token
  call: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  fn: token()(address)
  is: "0x255Aa6DF07540Cb5d3d297f0D0D4D84cb52bc8e6"
  says: the channels hold the RDN token
  for:
  - evidence-2
- id: no-owner
  selector: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  fn: owner_address()
  absent: true
  says: this version has no owner
  for:
  - admin
  - justification
- id: no-upgrade
  selector: "0x4d6e0922e6b703f0fdf92745343a9b83eb656402"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: uncooperativeClose opens the challenge on the sender's own proof, and the receiver's answering proof must recover to that sender; no owner or upgrade can change it."
  claims: "b3387409c4901ffebc24e6b19261fc8aeb32534d5d9872cab185938a9234b381"
related: []
---

## What happens

A sender signs rising balances for a receiver, who serves against them. The sender can close with a low balance it signs in its own call; the receiver's answer, a newer balance, needs the sender's signature. If the sender takes real code, that answer fails and the sender settles on the low balance.

## Evidence

- [uncooperativeClose](https://etherscan.io/address/0x4d6e0922e6b703f0fdf92745343a9b83eb656402#code) starts a challenge on the sender's own proof; the receiver answers only with a proof the sender signed, recovered with ecrecover.
- [The contract](https://etherscan.io/address/0x4d6e0922e6b703f0fdf92745343a9b83eb656402) holds 0.0002 RDN of channel deposits; it has no owner and no upgrade.

## Reviewer notes

### Mechanism

uncooperativeClose (lines 334-349) recovers the balance proof's signer with verifyBalanceProof, which ends in ECVerify's ecrecover (lines 30, 250). Called by the sender, it starts a challenge of challenge_period blocks (8,640) on that balance. Called by the receiver with a proof the sender signed, it settles at once on that balance. After the challenge period the sender settles on its own closing balance (lines 408-420), and settleChannel pays the receiver that balance and returns the rest to the sender (lines 525-528). A sender whose account has real code can still close in its own call if its code vouches for its signature, but the receiver's newer proof carries the sender's signature and the sender's code gains by refusing to vouch, so it fails under EIP-8151 and the receiver loses what it was paid off chain.

### Checks

- Header facts: this address alone, at block 26,660,000. Version 0.1.0 of uRaiden; version 0.2.0 is a separate entry.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by an owner: this version has no owner or upgrade function, and the ECVerify library is internal (no DELEGATECALL).
- Ruled out: the sender taking deposits back without migrating: a close opens the challenge window in which the receiver's proof settles first.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3739.
