---
id: tokenrampswaps-a64ad1e3-rotate-signer-before-migrating
format: 2
title: Ramp token swap oracles must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an oracle moves its account to real code; the owner can approve a replacement key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  name: TokenRampSwaps
  project: ramp-network
  code: verified
  code_url: https://etherscan.io/address/0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf58672187e2ec6aa2f19477a22cfe4a093eea7a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new oracle with approveOracle and revoke the old one before the oracle moves its account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  file: TokenRampSwaps.sol
  line: 424
  has: require(ecrecover(swapHash, v, r, s) == _oracle, "invalid swap oracle signature");
  says: create recovers the swap signature with ECDSA and requires it to be the named oracle
  for:
  - evidence-1
  - justification
  - what
- id: isoracle
  source: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  file: TokenRampSwaps.sol
  lines:
  - 296
  - 299
  has: require(oracles[_oracle], "invalid oracle address");
  says: the named oracle must be in the oracles mapping
  for:
  - evidence-1
  - what
- id: approve
  source: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  file: TokenRampSwaps.sol
  line: 288
  has: function approveOracle(address _oracle) external onlyOwner {
  says: the owner adds an oracle with approveOracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  file: TokenRampSwaps.sol
  line: 292
  has: function revokeOracle(address _oracle) external onlyOwner {
  says: the owner removes an oracle with revokeOracle
  for:
  - action
  - evidence-2
- id: owner
  call: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  fn: owner()(address)
  is: '0xf58672187e2ec6aa2f19477a22cfe4a093eea7a8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0xf58672187e2ec6aa2f19477a22cfe4a093eea7a8'
  min: 41
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: status
  call: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  fn: status()(uint8)
  is: 3
  says: the contract is ACTIVE, so create runs
  for:
  - what
- id: team
  source: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  file: TokenRampSwaps.sol
  line: 5
  has: Ramp Network sp. z o.o.
  says: the verified source is Ramp Network's
  for:
  - project
  - what
- id: no1271
  selector: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the compiled code
  for:
  - notes
- id: no1271legacy
  selector: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the compiled code
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner-not-oracle
  storage: '0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc'
  slot: '0x0d160257d08883e4443f0f0766e470f6b44fd1b635b61a32dcd690da186d0beb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner is not an approved oracle at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a64ad1e3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): TokenRampSwaps create requires ecrecover of
    the swap hash to equal an address in the owner-managed oracles mapping; approveOracle and revokeOracle are onlyOwner
    and the owner is a live EOA (nonce 41). At block 26,438,999 status is ACTIVE, the contract holds 0 ETH, and
    no ERC-1271 selector is in the code; release/returnFunds authorize by caller with no signature. A signer account
    taking real code stops recovering until replaced, a 7702 delegation keeps working. Which addresses are approved
    oracles is unreadable (no getter or event), kept as an open question so the card stays candidate. Refuter agreed;
    no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate card: create checks ecrecover against an oracle in the owner-managed mapping, approveOracle/revokeOracle are onlyOwner with a live owner, status ACTIVE, no ERC-1271; oracle membership left as a declared open question."
  claims: "570121abd5b1f11bb531f86bbe8710c4c0815a1b81f4c5ad98c23a268a5aae04"
related: []
---

## What happens

Ramp's token swap escrow opens a new swap after checking an ECDSA signature of its details by an oracle the owner approved. The contract is active, and the owner can approve another oracle. An oracle whose account takes real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [create](https://etherscan.io/address/0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc#code) recovers the swap signature with ECDSA and requires it to be the named oracle, which must be approved.
- [approveOracle](https://etherscan.io/address/0xa64ad1e33ab07a2dcbeb0e599027d00e1d28e9cc#code) and revokeOracle, both owner-only, add and remove oracles; the owner has sent transactions.

## Reviewer notes

### Mechanism

create (lines 404-436) takes an oracle address, requires it in the oracles mapping (isOracle, lines 296-299) and requires ecrecover(swapHash, v, r, s) == _oracle (line 424). approveOracle and revokeOracle (lines 288-294) are onlyOwner; Ownable has no transfer function, so the owner is the deployer, an EOA with 41 transactions sent. status() is 3 (ACTIVE), so create runs. claim (line 468) also recovers the receiver's own signature, submitted by the oracle, with no direct claim; that is a separate issue for its own row.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with real code: the compiled code has neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a fixed gas amount for the recovery: the source calls Solidity's built-in ecrecover (line 424) with no assembly or gas cap.
- Ruled out: a second signer path: release and returnFunds act for the oracle or the sender by msg.sender with no signature (lines 509, 540); claim (line 468) is the receiver's own signature and belongs to a separate row.
- Ruled out: a replay: the dossier has no scan, use, signers or replay leads for this row, and the header activity is 0 transactions in the 90 days before the block; no real call is cited.
- Ruled out: dormancy: status is ACTIVE and the owner is a live EOA that can approve an oracle, so the signed path is open; the header shows 0 transactions in 90 days.
- Ruled out: value: the contract holds 0 ETH (Multicall3 getEthBalance) and the dossier reads no priced tokens; value is $0.

### Questions

- Which addresses are approved oracles at the block? The oracles mapping has no getter and approveOracle emits no event; the owner's entry in it is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
