---
id: claimdroptoken-c3dfc65a-rotate-signer-before-migrating
format: 2
title: Token claims stop if the signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  name: ClaimDropToken
  code: verified
  code_url: https://etherscan.io/address/0xc3dfc65a849728384baff203a69b0c38a0dd709c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcba02aca04665ec4593857eee5a29b8b9967e835'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the signer and treasury account 0x91ea…0d08 moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  file: contracts/ClaimDropToken.sol
  line: 58
  has: address recovered = ECDSA.recover(digest, signature);
  says: claim recovers the signer of the EIP-712 claim with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  file: contracts/ClaimDropToken.sol
  line: 59
  has: require(recovered == signer, "bad signature");
  says: the recovered address must equal the one stored signer
  for:
  - evidence-1
  - what
- id: caller
  source: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  file: contracts/ClaimDropToken.sol
  line: 49
  has: require(to == msg.sender, "to must be caller");
  says: the claimant must send the claim itself
  for:
  - what
- id: pull
  source: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  file: contracts/ClaimDropToken.sol
  line: 62
  has: require(token.transferFrom(treasury, to, amount), "transferFrom failed");
  says: an accepted claim pulls the tokens from the treasury to the claimant
  for:
  - evidence-1
  - what
  - whose
- id: setter
  source: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  file: contracts/ClaimDropToken.sol
  lines:
  - 36
  - 39
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: libzero
  source: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: the library treats a recovery of zero as an invalid signature
  for:
  - justification
  - what
- id: librevert
  source: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover then reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: signer
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  fn: signer()(address)
  is: '0x91ea16f82b21529bcb3067664602330d3c7b0d08'
  says: the stored signer is 0x91ea...0d08
  for:
  - action
  - what
  - whose
- id: treasury
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  fn: treasury()(address)
  is: '0x91ea16f82b21529bcb3067664602330d3c7b0d08'
  says: the treasury is the same account 0x91ea...0d08
  for:
  - action
  - what
  - whose
- id: signercode
  code: '0x91ea16f82b21529bcb3067664602330d3c7b0d08'
  is: empty
  says: the signer and treasury account has no code
  for:
  - notes
- id: token
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  fn: token()(address)
  is: '0xefb56d9dc996032b9cd4951319004f36a65f23c5'
  says: the token paid out is 0xefb5...23c5
  for:
  - notes
- id: tokname
  call: '0xefb56d9dc996032b9cd4951319004f36a65f23c5'
  fn: name()(string)
  is: NovaDox Presale Stage 2
  says: the token is named NovaDox Presale Stage 2
  for:
  - what
- id: tbal
  call: '0xefb56d9dc996032b9cd4951319004f36a65f23c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91ea16f82b21529bcb3067664602330d3c7b0d08'
  is: '180080000000000000000'
  says: the treasury holds 180.08 NDPRESALE2
  for:
  - what
  - whose
- id: supply
  call: '0xefb56d9dc996032b9cd4951319004f36a65f23c5'
  fn: totalSupply()(uint256)
  is: '98000000000000000000000'
  says: the token's supply is 98,000 NDPRESALE2
  for:
  - notes
- id: allow
  call: '0xefb56d9dc996032b9cd4951319004f36a65f23c5'
  fn: allowance(address,address)(uint256)
  args:
  - '0x91ea16f82b21529bcb3067664602330d3c7b0d08'
  - '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the treasury has approved this contract for the maximum amount
  for:
  - what
- id: cbal
  call: '0xefb56d9dc996032b9cd4951319004f36a65f23c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  is: 0
  says: the contract itself holds 0 NDPRESALE2
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  is: 0
  says: the contract holds 0 ETH
  for:
  - notes
- id: owner
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  fn: owner()(address)
  is: '0xcba02aca04665ec4593857eee5a29b8b9967e835'
  says: the owner is 0xcba0...e835
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xcba02aca04665ec4593857eee5a29b8b9967e835'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xcba02aca04665ec4593857eee5a29b8b9967e835'
  is: 112
  says: the owner has sent 112 transactions
  for:
  - notes
- id: ownerbefore
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  fn: owner()(address)
  is: '0x91ea16f82b21529bcb3067664602330d3c7b0d08'
  at: 23543066
  says: at block 23,543,066 the owner was still the signer account 0x91ea...0d08
  for:
  - notes
- id: ownerat
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  fn: owner()(address)
  is: '0xcba02aca04665ec4593857eee5a29b8b9967e835'
  at: 23543067
  says: from block 23,543,067 the owner is 0xcba0...e835
  for:
  - notes
- id: handover
  tx: '0x8e836c1cc6c1cd8a19736e9af9fe76fdddbf45a759cdf92136cc2e43cbbd707d'
  to: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  ok: true
  says: the signer account called transferOwnership to 0xcba0...e835 at block 23,543,067
  for:
  - notes
- id: claimtx
  tx: '0xe5c5ab3e451b7435f3098b8fd76698c6cada9b01d42ee03c8effbf7f18512f56'
  to: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  ok: true
  says: a claim to this contract succeeded at block 23,542,947
  for:
  - evidence-3
- id: simzero
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  data: '0xcf503460000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xf645eedf'
  says: a claim whose signature recovers zero, as EIP-8151 returns for a signer with real code, reverts with ECDSAInvalidSignature
  for:
  - what
- id: simlive
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  data: '0xcf50346000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000418e99e755599f0122d3752e0ee8140ae4517e449f5a0fe4fa1d03290319966ad6103080bdbe145aa7b3bcadf8d9c29ed36042328f3c0e4fda1a0f1109b7c8ffa51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0xc3dfc65a849728384baff203a69b0c38a0dd709c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: 'with a test key stored as signer, a claim it signs for 1 token succeeds at the block: the treasury pays
    it'
  for:
  - what
- id: simset
  call: '0xc3dfc65a849728384baff203a69b0c38a0dd709c'
  data: '0x6c19e7830000000000000000000000002222222222222222222222222222222222222222'
  from: '0xcba02aca04665ec4593857eee5a29b8b9967e835'
  is: 0x
  says: the owner's setSigner call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c3dfc65a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClaimDropToken (NovaDox Presale Stage 2): claims pay from a treasury only with an ECDSA signature
    from the one stored signer, which is the treasury account itself; a zero recovery reverts ECDSAInvalidSignature.
    Open: the treasury holds 180.08 tokens with a max approval. The owner (7702-delegated, 112 txs) can setSigner;
    the signer-treasury can already cancel claims without migrating (claims have deadlines; it can revoke the approval):
    PQ-17, not PQ-15. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ClaimDropToken.sol:48\u201362 and pinned checks establish live ECDSA-only claims; zero recovery reverts, and the live owner can rotate the signer with setSigner. No duplicate is listed."
  claims: "ddc7735493c68d60f2edf91c93139db3f171c389408b4110fedde4e3ab6d48fd"
related: []
---

## What happens

This contract pays NovaDox Presale Stage 2 tokens from a treasury to callers with a claim the stored signer signed with ECDSA; the signer is the treasury. Claims are open. If that account moves to real code, claims revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xc3dfc65a849728384baff203a69b0c38a0dd709c#code) recovers the signature with ECDSA, requires the stored signer and pulls the tokens from the treasury.
- The [owner](https://etherscan.io/address/0xcba02aca04665ec4593857eee5a29b8b9967e835), an account with an EIP-7702 delegation, can replace the key with setSigner.
- [A claim](https://etherscan.io/tx/0xe5c5ab3e451b7435f3098b8fd76698c6cada9b01d42ee03c8effbf7f18512f56) succeeded at block 23,542,947.

## Reviewer notes

### Mechanism

claim checks the deadline, that the claimant sends the call itself and a non-zero amount, marks the EIP-712 digest used, recovers the signer with OpenZeppelin ECDSA and requires it to equal the stored signer, then pulls the amount from the treasury with transferFrom. The stored signer and the treasury are the same account, 0x91ea...0d08, an account with no code; it deployed the contract and handed ownership to 0xcba0...e835 at block 23,543,067. At the block the treasury holds 180.08 NDPRESALE2 of a 98,000 supply and has approved this contract for the maximum, so a claim signed by a stored key pays out (simulated with a test key in the signer slot). Under EIP-8151 a signer with real code recovers zero, and the library reverts with ECDSAInvalidSignature (simulated). The owner, an account with an EIP-7702 delegation that has sent 112 transactions, can call setSigner (simulated) to install a new key. The contract holds no ETH and none of the token; claims pay from the treasury's own balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim calls only ECDSA.recover and compares with the stored signer (lines 58-59).
- Ruled out: a fixed gas amount: the library calls ecrecover with all remaining gas (ECDSA.sol line 148).
- Ruled out: a closed path: the signer is set, the treasury holds 180.08 NDPRESALE2 with a maximum allowance, and a claim signed by a stored test key succeeds in simulation; the contract has no pause.
- Ruled out: a dead owner: the owner is an account with an EIP-7702 delegation that has sent 112 transactions, and its setSigner call succeeds in simulation.
- Ruled out: a proxy or upgrade path: the scaffold found no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
