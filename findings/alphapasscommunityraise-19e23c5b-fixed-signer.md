---
id: alphapasscommunityraise-19e23c5b-fixed-signer
format: 2
title: Investors cannot invest once the ticket authority's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Investors send tickets signed by a key fixed at deployment and cannot make it vouch; the owner still
  withdraws the ETH.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  name: AlphaPassCommunityRaise
  project: elympics
  code: verified
  code_url: https://etherscan.io/address/0x19e23c5b0e94191e7d0777421f836fa61d119abe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92088882c62ae7af73993b7b1cdcd6986ae84478'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new raise with a replaceable ticket authority before that authority's account takes real code.
evidence_level: source
checks:
- id: invest
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/AlphaPassCommunityRaise.sol
  lines:
  - 60
  - 61
  has: requireInvestmentPossible(ticket, signature);
  says: invest first runs requireInvestmentPossible on the ticket and its signature
  for:
  - evidence-1
  - what
- id: verify
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/AlphaPassCommunityRaise.sol
  line: 104
  has: require(verify(ticket, signature, ticketAuthority), InvalidSignature());
  says: the ticket must verify against ticketAuthority, else invest reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/signature/AlphaPassInvestmentTicketSignatureVerification.sol
  line: 33
  has: return _hashTypedDataV4(keccak256(encode(ticket))).recover(signature);
  says: the ticket signer is recovered with ECDSA over the EIP-712 hash
  for:
  - what
- id: zero
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and treats an empty answer as an invalid signature
  for:
  - what
- id: immutable
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/AlphaPassCommunityRaise.sol
  line: 23
  has: address public immutable ticketAuthority;
  says: 'ticketAuthority is an immutable: no function can change it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/AlphaPassCommunityRaise.sol
  line: 46
  has: ticketAuthority = _ticketAuthority;
  says: ticketAuthority is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/AlphaPassCommunityRaise.sol
  line: 105
  has: require(ticket.user == msg.sender, InvalidTicket());
  says: the investor named in the ticket sends the transaction
  for:
  - justification
  - what
- id: withdraw
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/AlphaPassCommunityRaise.sol
  lines:
  - 52
  - 55
  has: function withdraw() external onlyOwner {
  says: the owner withdraws the whole balance without any signature
  for:
  - justification
- id: authority
  call: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  fn: ticketAuthority()(address)
  is: '0x4a940c2a9bf5f6638726ed3a940bb20a972bc6d1'
  says: the ticket authority at the block
  for:
  - action
  - what
- id: owner
  call: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  fn: owner()(address)
  is: '0x92088882c62ae7af73993b7b1cdcd6986ae84478'
  says: the owner who can withdraw
  for:
  - notes
- id: start
  call: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  fn: startTimestamp()(uint256)
  is: '1751378400'
  says: the raise opened on 2025-07-01
  for:
  - notes
- id: team
  source: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  file: contracts/signature/AlphaPassInvestmentTicketSignatureVerification.sol
  line: 17
  has: EIP712("ElympicsAlphaPassInvestmentTicket", "1")
  says: the tickets' signing domain names Elympics
  for:
  - project
- id: authority-eoa
  code: '0x4a940c2a9bf5f6638726ed3a940bb20a972bc6d1'
  is: empty
  says: the ticket authority's account has no code at the block, so its tickets verify today
  for:
  - what
- id: total
  call: '0x19e23c5b0e94191e7d0777421f836fa61d119abe'
  fn: totalInvestmentsInUsd()(uint256)
  is: '31727683586118'
  says: investments total 317,276.84 USD (8 decimals), so the raise has been used
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19e23c5b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AlphaPassCommunityRaise: invest accepts only tickets signed by ticketAuthority, an immutable set
    in the constructor; ECDSA only, no ERC-1271. If that key''s account takes real code, nobody can invest; the
    investors who send the tickets lose and cannot make it vouch (unfixed: third-party). The owner withdraws without
    a signature, so nothing locks. PQ-17, INFORMATIONAL, liveness. Open at the block (no end time). Refuter agreed;
    no corrections.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ticketAuthority is immutable (lines 23, 46); invest requires ticket.user == msg.sender (105), so investors send and cannot make it vouch; start passed and no end closes it"
  claims: "33af8329ee4d239bf4f365f611961e1c200967a4b2c8d3ff71ad86fe385a689e"
related: []
---

## What happens

This raise takes ETH only with an investment ticket signed by a ticket authority fixed at deployment. If that account takes real code, every ticket fails and nobody can invest; investors send the tickets and cannot make it vouch. Investors have put in about $317,000 so far.

## Evidence

- [invest](https://etherscan.io/address/0x19e23c5b0e94191e7d0777421f836fa61d119abe#code) requires the recovered ticket signer to equal ticketAuthority, an immutable set in the constructor.

## Reviewer notes

### Mechanism

invest (AlphaPassCommunityRaise.sol lines 60-87) first calls requireInvestmentPossible (lines 100-115), whose first require (line 104) calls verify(ticket, signature, ticketAuthority). verify (signature file line 24) compares recoverSignerOfInvestmentTicket (line 33: OpenZeppelin ECDSA.recover over the EIP-712 hash) with that address. ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 148) and reverts on a zero result (lines 149-150), so under EIP-8151 a ticket of an authority with real code reverts. ticketAuthority is an immutable written only in the constructor (lines 23, 46), and the contract is not a proxy, so only a new deployment replaces it. The ticket must name the sender as user (line 105): the investor sends the transaction and pays, so the authority's own account never runs in it unless the investor calls it, and the investor cannot make it vouch. withdraw (lines 52-58) is owner-only and sends the whole balance with a plain call carrying all gas, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: verify uses ECDSA.recover only (signature file lines 24, 33).
- Ruled out: a setter or upgrade for ticketAuthority: it is immutable (line 23), written in the constructor (line 46), and the contract has no delegatecall or upgrade function (dossier facts).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 148).
- Ruled out: funds locked: withdraw (lines 52-58) needs no signature and sends with all gas.
- Ruled out: the key already unusable: the authority's account has no code at the block (nonce 0: it signs off chain only).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
