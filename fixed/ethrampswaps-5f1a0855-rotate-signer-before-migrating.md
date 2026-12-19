---
id: ethrampswaps-5f1a0855-rotate-signer-before-migrating
format: 2
title: Ramp swap oracles must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: New swaps stop only if an oracle moves to real code; the owner can approve another oracle.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  name: EthRampSwaps
  project: ramp-network
  code: verified
  code_url: https://etherscan.io/address/0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf58672187e2ec6aa2f19477a22cfe4a093eea7a8'
value:
  usd: 908
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new oracle key with approveOracle before moving an oracle's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  line: 372
  has: require(ecrecover(swapHash, v, r, s) == _oracle, "invalid swap oracle signature");
  says: create recovers the swap signature and requires it to be the named oracle
  for:
  - evidence-1
  - justification
  - what
- id: isoracle
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  lines:
  - 244
  - 246
  has: require(oracles[_oracle], "invalid oracle address");
  says: the named oracle must be approved
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  lines:
  - 236
  - 242
  has: function approveOracle(address _oracle) external onlyOwner {
  says: the owner approves and revokes oracles
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  fn: owner()(address)
  is: '0xf58672187e2ec6aa2f19477a22cfe4a093eea7a8'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownerlive
  nonce: '0xf58672187e2ec6aa2f19477a22cfe4a093eea7a8'
  min: 41
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: status
  call: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  fn: status()(uint8)
  is: '3'
  says: the contract is ACTIVE, so create runs
  for:
  - what
- id: team
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  line: 5
  has: Ramp Network sp. z o.o.
  says: the verified source is Ramp Network's
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f1a0855, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''The contract is active'' hides that it is dormant (0 calls in 90 days, last recovery
    at block 9,430,571 in early 2020); it should say status is ACTIVE but nothing has used it since 2020, and the
    owner could restart it; missing card: claim requires the buyer''s own signature (line 416) with no direct path
    (release needs a claimed swap); file it as PQ-21 (entry), not PQ-16. PQ-17 for the oracle is right as filed
    (the card was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ramp Network EthRampSwaps (verified): create opens a swap only with an ECDSA signature from an
    oracle the owner approved (line 372, no ERC-1271); the owner (live) approves replacements with approveOracle.
    Status ACTIVE. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter agreed on the card; its dormancy point
    is shown by the card''s activity (0 transactions in 90 days), and no check can back a last-use date; its second
    point, claim needing the receiver''s own signature (line 416) with no direct path, is added as its own row (entry-by-own-signature-only).'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source confirms that create requires the ecrecover of the swap hash to equal an approved oracle in the onlyOwner-managed oracles mapping, and the owner is live. That makes this a stored, replaceable signer key, so PQ-17 migration-notice at INFORMATIONAL with liveness impact and a rotate-first action follows the rules."
  claims: "dd8d37e09af112f56cd9ecbdaea8cabe85d502489ae259aae31ac4feebf98381"
related: []
---

## What happens

Ramp's ether swap escrow opens a new swap only with an ECDSA signature of the swap by an oracle the owner approved. The contract is active, and an oracle that moves its account to real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [create](https://etherscan.io/address/0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af#code) requires the recovered signer to be the named, approved oracle; approveOracle lets the owner add one.

## Reviewer notes

### Mechanism

create (lines 352-384) takes an oracle address that must be in the oracles mapping (isOracle, line 245) and requires ecrecover of the swap hash to equal it (line 372). approveOracle and revokeOracle (lines 236-242) are onlyOwner. The owner is an EOA with transactions sent. status() is 3 (ACTIVE).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: create has none (line 372).
- Ruled out: a fixed gas for the recovery: Solidity ecrecover forwards all gas.
- Ruled out: claim (line 416) also recovers the buyer's own signature, submitted by the oracle, with no direct claim by the buyer; that is a separate issue for its own row, not folded here.
- Ruled out: release and returnFunds pay with a 2,300-gas transfer (line 139); not part of this notice.

### Questions

- Which addresses are approved oracles at the block? The deployer and owner is not (oracles slot reads 0); approveOracle emits no event.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
