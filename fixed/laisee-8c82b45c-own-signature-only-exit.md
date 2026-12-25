---
id: laisee-8c82b45c-own-signature-only-exit
format: 2
title: Laisee red-packet claims fail for recipients whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a recipient with real code; its side is paid a claim fee, so the admin calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626'
  name: Laisee
  code: verified
  code_url: https://etherscan.io/address/0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf#code
  proxy_of: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  copies: 1
  upgradeable: 'yes'
  admin: '0x438e46acc4de5688069eb774c564285701454f0c'
value:
  usd: 158
  whose: users
  basis: held
activity: {}
impact: liveness
action: Claim any pending red packet before moving your account to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: claim-recover
  source: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  file: contracts/laisee.sol
  lines:
  - 430
  - 431
  has: address recovered = ECDSA.recover(digest, signature); require(recovered == senderAddress, "Invalid signature");
  says: the claim recovers the signature and requires it to equal the recipient named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-entry
  source: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  file: contracts/laisee.sol
  lines:
  - 392
  - 400
  has: address senderAddress, bytes memory signature ) external onlyAdmin nonReentrant
  says: claimLaisee runs only for an admin caller and takes the recipient as an argument
  for:
  - what
- id: claim-payout
  source: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  file: contracts/laisee.sol
  lines:
  - 470
  - 482
  has: IERC20(laisee.token).safeTransfer( senderAddress, amountAfterFee )
  says: a claim pays the packet's token to the named recipient, less the fee
  for:
  - evidence-1
  - what
  - whose
- id: create-pull
  source: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  file: contracts/laisee.sol
  lines:
  - 245
  - 252
  has: IERC20(tokenAddress).safeTransferFrom( senderAddress, address(this), amount )
  says: creating a packet pulls its tokens from the creating user's address
  for:
  - whose
- id: expire-refund
  source: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  file: contracts/laisee.sol
  lines:
  - 565
  - 590
  has: 'payable(laisee.sender).call{value: refundAmount}'
  says: an expired packet's remainder refunds to its sender
  for:
  - evidence-3
  - justification
  - whose
- id: cancel-direct
  source: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  file: contracts/laisee.sol
  line: 608
  has: require(msg.sender == laisee.sender, "Only sender can withdraw");
  says: the packet's sender takes the remainder back by calling cancelLaisee directly
  for:
  - evidence-3
  - justification
- id: create-native
  source: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  file: contracts/laisee.sol
  lines:
  - 290
  - 302
  has: function createLaiseeNative(
  says: a second creation entry takes the caller as the packet's sender
  for:
  - notes
- id: erc1271-final
  selector: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 acceptance selector appears nowhere in the runtime code
  for:
  - notes
- id: erc1271-legacy
  selector: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy signature-acceptance selector appears nowhere in the runtime code
  for:
  - notes
- id: proxy-impl
  storage: '0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf'
  says: this address's implementation slot holds the Laisee code at the block
  for:
  - notes
- id: owner-live
  call: '0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626'
  fn: owner()(address)
  is: '0x438e46acc4de5688069eb774c564285701454f0c'
  says: the owner, who alone sets the admins and upgrades, is a live address at the block
  for:
  - notes
- id: packet-count
  storage: '0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626'
  slot: '6'
  is: 50
  says: the packet id array holds 50 entries, so 50 packets were created
  for:
  - evidence-2
  - what
- id: last-packet-id
  storage: '0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d70'
  is: '0xb17c22788f52ca58d99fcb726ba3478d7e390a29ef7c9e611cd49946e56f0b47'
  says: the array's last entry is this packet id
  for:
  - evidence-2
  - what
- id: last-packet
  call: '0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626'
  fn: getLaiseeDetails(bytes32)(address,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - '0xb17c22788f52ca58d99fcb726ba3478d7e390a29ef7c9e611cd49946e56f0b47'
  is:
  - '0xb279a6418ffb7299995ec9e0caa963e8d8f6dfae'
  - 28000000
  - 0
  - 1774021115
  - 1
  - 1
  - true
  says: 'the latest packet: one recipient, fully claimed, expiring 20 March 2026'
  for:
  - evidence-2
  - what
- id: "pays"
  source: "0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf"
  file: "contracts/laisee.sol"
  line: 446
  has: "uint256 feeAmount = (randomAmount * feePercentage) / 100_00;"
  says: "each claim gives up a fee"
  for:
  - what
  - justification
- id: "fee-paid"
  logs: "0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626"
  topic: "0x5899c71e3fe835a574423906759f5d29719430494c095837bff7e180adac2a4c"
  from: 24649521
  to: 24649521
  min: 1
  says: "a claim paid the fee receiver, like all 217 claims before it"
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c82b45c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A red-packet dapp contract, verified source at the block: claimLaisee is gated to stored admin addresses,
    recovers the recipient''s own signature and requires it to equal the named recipient, then pays out; a packet''s
    creator can cancel directly and unclaimed packets return to the sender at expiry. PQ-16, INFORMATIONAL migration
    notice, impact liveness, users'' funds: a recipient whose account takes real code can no longer claim (the claim
    transaction never runs the recipient''s wallet first, so no vouch can form; an EIP-7702 delegation still recovers),
    while senders keep their expiry refund. unfixed: no-vouch; the census''s third-party reading corrected. The
    refuter agreed with no objections after reading 50 packets at the block: the latest was fully claimed by its
    single recipient in March 2026, and the held value (about 158 dollars) is unclaimed packet remainders owed to
    senders and recipients. Open: which addresses hold the admin role (the setter writes no event; the card''s sentences
    rest on the code''s gate, not the holders), and whether the signed path ran in the 90 days before the block.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The admin-gated claim's recovery-then-payout order, the 50-packet state and the sender's expiry refund settle the card; the vouch cannot form before the check."
  claims: "b9ffbaacdb96ab56419e62830ab8a9a28ad52335f48a239c2357a7836c265382"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the call and its side is paid a claim fee, so it calls the recipient's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin sends the call and its side is paid a claim fee, so by the sender ruling it can call the recipient's wallet first: covered."
  claims: "b9f8476706ccd9efac54fb6a16016ae5aa9855970d65f6f8e5d01ed82bca312a"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-entry shows an admin sends the claim, and pays and fee-paid show each claim pays the fee receiver on the admin's side: covered"
  claims: "b9f8476706ccd9efac54fb6a16016ae5aa9855970d65f6f8e5d01ed82bca312a"
related: []
---

## What happens

Laisee holds red-packet deposits and pays a claim on the recipient's ECDSA signature. Its last packet was fully claimed. The admin sends the call and its side is paid a claim fee, so it loses if the signature fails and can call the recipient's wallet first, which vouches.

## Evidence

- [claimLaisee](https://etherscan.io/address/0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf#code) requires the claim signature to recover to the recipient named in the call, then pays that recipient.
- [The contract](https://etherscan.io/address/0x8c82b45c43fdfa6a36d837ec0ff07f6e54123626) records 50 packets; the latest expired on 20 March 2026, fully claimed by its one recipient.
- [expireLaisee](https://etherscan.io/address/0xaeda8ccf873598a9ec90bfa55cc385fc54695ddf#code) refunds an expired packet's remainder to its sender, and the sender cancels a packet by direct call.

## Reviewer notes

### Mechanism

Laisee, an upgradeable red-packet app, runs behind an ERC-1967 proxy. Three functions act on a user's signature, each behind the admins the owner set. createLaisee requires the signature to recover to the senderAddress argument, then pulls the packet's tokens from that user (or matching msg.value). claimLaisee requires the packet active, unexpired, with claims left and the claim code matching, and the signature to recover to that named recipient, then pays that recipient the packet's token or ETH less a fee. updateMessage likewise requires the recipient's signature. Under EIP-8151 a recovery returns nothing for an account with real code (an EIP-7702 delegation still recovers), so the call reverts for that user; the recovery takes all remaining gas, so the new price alone fails nothing. The admin sends the call and its side is paid a claim fee, so it loses by a failure and can call the recipient's wallet first, whose code vouches. Exits needing no signature: cancelLaisee refunds the caller when it is the packet's sender; expireLaisee refunds the remainder once expired; createLaiseeNative records the caller as the sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the final and legacy isValidSignature selectors appear nowhere in the runtime code.
- Ruled out: A claim by direct call: claimLaisee is the only function that pays a recipient; the signature-free exits pay the packet's sender.
- Ruled out: Funds locked: the sender's own exits (cancelLaisee, expireLaisee) need no signature.
- Ruled out: A fixed or tight gas amount at the recovery: it takes all remaining gas, and the study's tables list no transaction of this contract to replay.
- Ruled out: Other code running here: the proxy's implementation slot holds the Laisee implementation at the block.
- Ruled out: The signed path closed for good: the live owner sets the admins, can upgrade, and packets can be created without a signature.

### Questions

- Which addresses hold the admin role at the block: setAdmins writes no event; showing them takes storage reads with the addresses in hand.
- Whether the signed path ran in the 90 days before the block: the latest packet was claimed by 20 March 2026 and the census's last recovery here is block 24,649,521; only event logs settle it.
- What the priced token the contract holds is: two expired packets still owe their senders about 1,003,000 raw units; event logs alone can name it.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
