---
id: companywallet-920bf810-rotate-signer-before-migrating
format: 2
title: Obscurity DAO founders must swap their addresses before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a founder's account takes real code; a swap proposal can replace that founder's address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x920bf81087c296d57b4f7f5fcfd96ca71582f066'
  name: companyWallet
  code: verified
  code_url: https://etherscan.io/address/0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0#code
  proxy_of: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  copies: 4
  family: 08e10c23910910a4b8c61f5bdd799fe3
  upgradeable: 'yes'
value:
  usd: 830
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap a founder's address through an address-swap proposal before that founder's account takes real code.
evidence_level: source
checks:
- id: fundvote
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/companyWallet.sol
  lines:
  - 151
  - 157
  has: require(verify(founderOne.founderAddress, to, amount, message, nonce, signature) == true, "O");
  says: a founder's funds vote counts only when verify recovers that founder's address
  for:
  - evidence-1
  - justification
  - what
- id: addrvote
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/companyWallet.sol
  lines:
  - 202
  - 208
  has: f1VoteOnSwapProposal(vote, proposalID);
  says: a founder's address-swap vote also needs verify
  for:
  - what
- id: verify
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/companyWallet.sol
  line: 238
  has: bool temp = recoverSigner(messageHash, signature) == _signer;
  says: the recovered address must equal the founder's stored address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/companyWallet.sol
  line: 248
  has: address tempAddr = ECDSAUpgradeable.recover(_temp, _signature);
  says: the signature is recovered with ECDSA only
  for:
  - what
- id: final
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/founders.sol
  line: 338
  has: require(p.f1Vote + p.f2Vote == 2, "N");
  says: a funds proposal needs both founders' yes votes
  for:
  - what
- id: swapcreate
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/companyWallet.sol
  lines:
  - 162
  - 177
  has: _createAddressSwapProposal(oldAddr, newAddr, desc);
  says: a pauser-role holder creates and completes address-swap proposals
  for:
  - action
- id: swapexec
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/founders.sol
  lines:
  - 200
  - 204
  has: founderOne.founderAddress = p.swapNew;
  says: a succeeded swap replaces the founder's address
  for:
  - action
  - justification
- id: swap30
  source: '0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0'
  file: contracts/founders.sol
  lines:
  - 232
  - 240
  has: if (block.timestamp < p.createdTime + 30 days) {
  says: a swap succeeds with both votes, or without votes after 30 days
  for:
  - justification
- id: pauser1
  call: '0x920bf81087c296d57b4f7f5fcfd96ca71582f066'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x113bac760dd15bcd3c0bf58729b918d82272f5e85555a9483adfb8bf971ea560'
  - '0x60A7A4Ce65e314642991C46Bed7C1845588F6cD0'
  is: 'true'
  says: the first founder address holds the pauser role at the block
  for:
  - notes
- id: pauser2
  call: '0x920bf81087c296d57b4f7f5fcfd96ca71582f066'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x113bac760dd15bcd3c0bf58729b918d82272f5e85555a9483adfb8bf971ea560'
  - '0x6188b15bAE64416d779560D302546e5dE15E5d1E'
  is: 'true'
  says: the second founder address holds the pauser role at the block
  for:
  - notes
- id: eoa1
  code: '0x60a7a4ce65e314642991c46bed7c1845588f6cd0'
  is: empty
  says: the first founder address has no code
  for:
  - notes
- id: eoa2
  code: '0x6188b15bae64416d779560d302546e5de15e5d1e'
  is: empty
  says: the second founder address has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-920bf810, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Obscurity DAO companyWallet proxy (implementation 0x9ce4bf81, verified): each founder vote needs
    the founder to send the call and pass an ECDSA signature check (no unsigned path), so PQ-17, not PQ-19; both
    founders (slots 0xd1 and 0xd3) are key accounts holding the proposer role, and a swap passes without votes after
    30 days, so the other founder can replace one who migrated. Holds 0.46 ETH of its own treasury. Re-rated from
    LOW to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing source and node checks: founder votes require tx.origin plus an ECDSA-only recovery of the stored founder address, and a pauser-role swap proposal can replace a founder's address (with both votes or after 30 days). PQ-17 as an INFORMATIONAL migration notice with liveness impact and a rotate-first action follows the rules."
  claims: "d1e93f139d5fae358f4cd1ef6a6e98bb92861ed65af62a4cf2aa2a6aba30c4ff"
related: []
---

## What happens

This company wallet moves funds and swaps founder addresses only after both stored founders vote, each vote carrying the founder's ECDSA signature. A founder whose account takes real code can no longer vote; an EIP-7702 delegation keeps working.

## Evidence

- [founderFundVote](https://etherscan.io/address/0x9ce4bf81e28092e2a9c64dd26d38eb321a43dac0#code) requires verify() to recover the founder's address from the signature before counting the vote.

## Reviewer notes

### Mechanism

founderFundVote and founderAddrVote (companyWallet.sol 140-210) require tx.origin to be a stored founder address and verify() to recover that same address from an ECDSA signature (lines 224-250, OpenZeppelin ECDSA.recover, no ERC-1271 path). A funds proposal executes only when both founders voted yes (founders.sol 331-341). An address-swap proposal, created and completed by a holder of the pauser role, replaces a founder's address and moves the pauser role (founders.sol 191-222); it succeeds with both votes, or without votes once 30 days have passed since its creation (lines 224-241). Both pauser-role holders at the block are EOAs.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 fallback: recoverSigner uses ECDSAUpgradeable.recover only (lines 244-250).
- Ruled out: a direct vote without signature: both vote functions call verify (lines 152, 156, 203, 207).
- Ruled out: a fixed gas amount: the recovery is the library's plain ecrecover call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
