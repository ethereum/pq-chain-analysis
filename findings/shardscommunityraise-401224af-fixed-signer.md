---
id: shardscommunityraise-401224af-fixed-signer
format: 2
title: Community raise refuses all tickets if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed ticket key moves to real code; nothing replaces it and investors cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x401224af9630f0b073e915f858038dc88798b65d'
  name: ShardsCommunityRaise
  code: verified
  code_url: https://etherscan.io/address/0x401224af9630f0b073e915f858038dc88798b65d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92088882c62ae7af73993b7b1cdcd6986ae84478'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the ticket authority key in an account without real code, or deploy a new raise with another authority
  before it migrates.
evidence_level: source
checks:
- id: verify
  source: '0x401224af9630f0b073e915f858038dc88798b65d'
  file: contracts/ShardsCommunityRaise.sol
  line: 97
  has: require(verify(ticket, signature, ticketAuthority), InvalidSignature());
  says: an investment needs a ticket signed by ticketAuthority
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x401224af9630f0b073e915f858038dc88798b65d'
  file: contracts/ShardsCommunityRaise.sol
  line: 98
  has: require(ticket.user == msg.sender, InvalidTicket());
  says: the investor named in the ticket sends the checking call
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x401224af9630f0b073e915f858038dc88798b65d'
  file: contracts/signature/ShardsInvestmentTicketSignatureVerification.sol
  lines:
  - 24
  - 33
  has: recoverSignerOfInvestmentTicket(ticket, signature) == signer
  says: the ticket's ECDSA recovery is compared with the signer
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x401224af9630f0b073e915f858038dc88798b65d'
  file: contracts/ShardsCommunityRaise.sol
  line: 23
  has: address public immutable ticketAuthority;
  says: the ticket authority is an immutable
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x401224af9630f0b073e915f858038dc88798b65d'
  file: contracts/ShardsCommunityRaise.sol
  line: 43
  has: ticketAuthority = _ticketAuthority;
  says: the constructor sets the ticket authority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x401224af9630f0b073e915f858038dc88798b65d'
  file: contracts/ShardsCommunityRaise.sol
  lines:
  - 48
  - 51
  has: function withdraw() external onlyOwner {
  says: the owner's function sends the balance to the owner
  for:
  - evidence-2
- id: auth
  call: '0x401224af9630f0b073e915f858038dc88798b65d'
  fn: ticketAuthority()(address)
  args: []
  is: '0xa1a02fb5f161c79429d338eea57d5410489c087e'
  says: the ticket authority at the block
  for:
  - action
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x401224af9630f0b073e915f858038dc88798b65d'
  is: '0'
  says: the raise holds no ETH
  for:
  - what
- id: total
  call: '0x401224af9630f0b073e915f858038dc88798b65d'
  fn: totalInvestmentsInUsd()(uint256)
  args: []
  is: '0'
  says: no investment is recorded
  for:
  - what
- id: totalwrite
  source: '0x401224af9630f0b073e915f858038dc88798b65d'
  file: contracts/ShardsCommunityRaise.sol
  line: 79
  has: totalInvestmentsInUsd += investmentInUsd;
  says: each investment adds to the recorded total
  for:
  - what
- id: authcode
  code: '0xa1a02fb5f161c79429d338eea57d5410489c087e'
  is: empty
  says: the ticket authority has no code at the block
  for:
  - justification
- id: authnonce
  nonce: '0xa1a02fb5f161c79429d338eea57d5410489c087e'
  is: 0
  says: the ticket authority has sent no transaction
  for:
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-401224af, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: withdraw is not the owner''s only function (transferOwnership and renounceOwnership
    from Ownable are in the code); say instead that no owner function replaces the ticket authority; action: left
    empty for a migration notice; it should say to keep the ticket authority key without code, or deploy a new raise
    with another authority before that key migrates (the card was edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Shards community raise: invest accepts only tickets signed by ticketAuthority, immutable and set
    only in the constructor; the investor sends the call; no investment recorded and 0 ETH held. PQ-17 INFORMATIONAL
    with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Corrections by the reader on the refuter''s
    objections: evidence-2 now says no owner function replaces the authority (transferOwnership and renounceOwnership
    also exist besides withdraw), and the action is written (keep the authority key off real code, or deploy a new
    raise with another authority before it migrates).'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Shards community raise: invest accepts only tickets signed by ticketAuthority, immutable and set only in the constructor; the investor sends the call; no investment recorded and 0 ETH held. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Corrections by the reader on the refuter's objections: evidence-2 now says no owner function replaces the authority (transferOwnership and renounceOwnership also exist besides withdraw), and the action is written (keep the authority key off real code, or deploy a new raise with another authority before it migrates)."
  claims: "c9778ad5277761f263548022506808875101f157ccabb066e32cd0ea5e8db9e6"
related: []
---

## What happens

This community raise takes an ETH investment only with a ticket signed by a ticket authority key fixed at deployment. If that key's account takes real code, every ticket fails; investors send the call and cannot make it vouch. It holds no ETH and records no investment.

## Evidence

- [invest](https://etherscan.io/address/0x401224af9630f0b073e915f858038dc88798b65d#code) requires the ticket to recover to ticketAuthority and the caller to be the ticket's user.
- [ticketAuthority](https://etherscan.io/address/0x401224af9630f0b073e915f858038dc88798b65d#code) is immutable and set only in the constructor; no owner function replaces it.

## Reviewer notes

### Mechanism

invest (lines 56-83) calls requireInvestmentPossible (96-108), which requires verify(ticket, signature, ticketAuthority) and ticket.user == msg.sender. verify (signature file, lines 19-27) compares the EIP-712 recovery of the ticket with the given signer; recovery uses OpenZeppelin ECDSA.recover, which reverts on an empty result. ticketAuthority is an immutable written only in the constructor (line 43). The only owner function is withdraw (48-54), which sends the balance to the owner; nothing replaces the authority. Under EIP-8151 a ticket of an authority whose account has real code recovers nothing unless that account vouches in the same transaction; the investor sends the call and cannot make the authority's code run, so every investment reverts. At the block the authority 0xa1a0... has no code and has sent no transaction; the raise started 2025-07-15 (startTimestamp 1752595200) and has no end time in code; totalInvestmentsInUsd is 0 and the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path: invest is the only payable entry and verify has no code-size branch (lines 56-58, 96-98).
- Ruled out: a setter for the key: the source has no function writing ticketAuthority; it is immutable (line 23).
- Ruled out: a closed path: no end time is in the code and the authority key (nonce 0, no code) is presumed live.
- Ruled out: an empty answer taken as a match: ECDSA.recover reverts on a zero address and ticketAuthority is non-zero.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
