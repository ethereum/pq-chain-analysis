---
id: router-a0429501-rotate-signer-before-migrating
format: 2
title: Router refuses deposits and claims if its MPC key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the MPC key's account takes real code; that key can hand its role to a new key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  name: Router
  code: verified
  code_url: https://etherscan.io/address/0xa04295018eb7353a9755a2b227c9203fed3d9b7c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand the MPC role to a new key with updateMPC, two days ahead, before moving the MPC account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  file: contracts/access/MPCSignable.sol
  line: 31
  has: return ECDSA.recover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  file: contracts/access/MPCSignable.sol
  line: 21
  has: 'require(signer == mpc(), "MPCSignable: Must be MPC");'
  says: the recovered address must equal the stored MPC key
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  file: contracts/Router.sol
  line: 24
  has: public whenNotPaused onlyMPCSignable(_getCreateHash(tariff), signature)
  says: create needs the MPC's signature over the tariff
  for:
  - what
- id: claim
  source: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  file: contracts/Router.sol
  line: 115
  has: onlyMPCSignable(_getClaimHash(user, outputToken, outputAmount, txHash), signature)
  says: claim needs the MPC's signature over the payout
  for:
  - what
- id: update
  source: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  file: contracts/access/MPCManageable.sol
  line: 30
  has: function updateMPC(address newMPC) public onlyMPC {
  says: the current MPC can install a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checkmpc
  source: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  file: contracts/access/MPCManageable.sol
  line: 45
  has: 'require(msg.sender == mpc(), "MPCManageable: Non MPC");'
  says: onlyMPC is a plain caller check, no signature
  for:
  - action
  - justification
- id: delay
  call: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  fn: DELAY()(uint256)
  is: 172800
  says: a new MPC key takes effect after 172,800 seconds, 2 days
  for:
  - action
  - evidence-2
- id: mpc
  call: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  fn: mpc()(address)
  is: '0x25876aca214a892ba46b3341547cce58fbcd5661'
  says: the MPC key at the block
  for:
  - action
  - evidence-2
- id: mpc-eoa
  code: '0x25876aca214a892ba46b3341547cce58fbcd5661'
  is: empty
  says: the MPC key's account has no code
  for:
  - evidence-2
- id: mpc-nonce
  nonce: '0x25876aca214a892ba46b3341547cce58fbcd5661'
  is: 83
  says: the MPC key has sent 83 transactions
  for:
  - evidence-2
- id: paused
  call: '0xa04295018eb7353a9755a2b227c9203fed3d9b7c'
  fn: paused()(bool)
  is: false
  says: the router is not paused
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a0429501, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Router whose create and claim accept only an ECDSA signature from its stored MPC key (MPCSignable.sol:21).
    The MPC key, a live account, can hand its role to a new key with updateMPC (plain caller check, 2-day delay)
    and can already void claim signatures without migrating (cancel, updateMPC), so the amended text covers it:
    PQ-17 INFORMATIONAL with no unfixed; the row''s old ''not covered (third-party)'' reading does not hold. The
    router is in use (its vault lists it as an operator). Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create/claim require ECDSA.recover == mpc() (MPCSignable.sol:21,31); updateMPC is a plain msg.sender==mpc() setter (MPCManageable.sol:30,45); node reads of mpc, DELAY, paused all match."
  claims: "9686d8756863fd4f53e0df68cf0e62cf2474713f11069c09f351b193fdbad0f5"
related: []
---

## What happens

This router opens deposits into its vault and pays out claims only with an ECDSA signature from its stored MPC key. If that key's account takes real code, every such signature fails until the MPC hands its role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://repo.sourcify.dev/contracts/full_match/1/0xa04295018eb7353a9755a2b227c9203fed3d9b7c/) recovers the signature with ECDSA and requires it to equal mpc().
- The current [MPC key](https://etherscan.io/address/0x25876aCa214a892BA46b3341547ccE58FbCd5661) is a plain account and can replace itself with updateMPC after a 2-day delay.

## Reviewer notes

### Mechanism

create, createWithPermit and createETH (Router.sol lines 24, 53, 80) and claim (line 115) run onlyMPCSignable: _checkMPCSignable (MPCSignable.sol lines 15-22) prefixes the hash with the Ethereum signed-message header, recovers it with OpenZeppelin ECDSA.recover and requires the result to equal mpc(). mpc() (MPCManageable.sol lines 22-28) returns the stored new key once its effective time has passed, else the old one. updateMPC (line 30) is onlyMPC, a plain msg.sender == mpc() check (line 45), and schedules the new key 2 days ahead. claim lets the user or the MPC itself send it (line 116) and withdraws from the vault; cancel, updateVault, pause and unpause are onlyMPC direct calls with no signature. At block 26,438,999 the router is not paused, mpc() is 0x25876aca...5661, an account with no code and nonce 83, and the vault is 0xde6b...e29c.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an MPC with code: MPCSignable has none (lines 15-31), the recovered address must equal mpc().
- Ruled out: a fixed gas amount: recovery goes through OpenZeppelin ECDSA.recover, which calls the precompile with all gas.
- Ruled out: a signature rechecked after others relied on it: the create signature is checked in the same call that uses it; a claim signature can be voided by the MPC without migrating, by cancel (onlyMPC, line 133) on the same txHash, so migrating adds nothing.
- Ruled out: unfixed third-party: the key is replaced by a direct call of the MPC itself (updateMPC behind msg.sender == mpc()), not by signatures, so a migrated MPC can still rotate; it can also send claim itself when user equals receiver (line 116) and vouch in its own transaction. Users who hold an old claim signature lose time until the MPC re-signs or cancels, not funds.
- Ruled out: a pending rotation: storage slots 0-2 hold old key 0x0c76...afba, new key 0x2587...5661 and effective time 0x66f08fff (September 2024), long past, so mpc() is the new key.
- Ruled out: holdings: the scaffold read $0 at the router itself; the vault it pays from holds about 690,711 USDT units and 316,198 USDC units (under one dollar each) and 130 gwei of ETH; other tokens were not listed.
- Ruled out: use: no study data on this router's calls; the vault's operators(router) returns a nonzero value (0x64b7e36b), whose meaning is not read from verified source.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
