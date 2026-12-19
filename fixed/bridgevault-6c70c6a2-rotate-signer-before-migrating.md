---
id: bridgevault-6c70c6a2-rotate-signer-before-migrating
format: 2
title: BridgeVault signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the owner, a two-day timelock, can add and remove signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  name: BridgeVault
  code: verified
  code_url: https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
value:
  usd: 103774
  whose: mixed
  basis: held
activity:
  txs_90d: 79
impact: liveness
action: Replace a signer with addSigner and removeSigner through the owner timelock before that signer's account
  takes real code.
evidence_level: executed
checks:
- id: recover
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 97
  has: address recovered = ECDSA.recover(message, signatures[i]);
  says: redeem recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 99
  has: if (recovered == signers[j] && !usedSignatures[j]) {
  says: a recovery counts only when it is a stored signer not yet counted
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 117
  has: require(validSignatures >= k, 'Invalid or insufficient valid signatures');
  says: redeem requires k valid signer signatures
  for:
  - evidence-1
  - what
- id: pay
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 122
  has: IERC20(tokenContract).safeTransfer(recipient, redeemableAmount);
  says: a valid redeem pays the recipient from the vault
  for:
  - what
  - whose
- id: lock
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  line: 73
  has: IERC20(tokenContract).safeTransferFrom(msg.sender, address(this), amount);
  says: lock pulls the users' tokens into the vault
  for:
  - whose
- id: withdrawfees
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  lines:
  - 180
  - 186
  has: uint amount = fees[token];
  says: withdrawFees pays out only the accrued fees, which are the operator's
  for:
  - whose
- id: add
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  lines:
  - 199
  - 204
  has: function addSigner(address newSigner) external onlyOwner {
  says: the owner adds a signer
  for:
  - action
  - evidence-3
  - justification
- id: remove
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  lines:
  - 219
  - 233
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner removes a signer while more than k remain
  for:
  - action
  - evidence-3
  - justification
- id: setk
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: contracts/BridgeVault.sol
  lines:
  - 240
  - 244
  has: function setThreshold(uint _k) external onlyOwner {
  says: the owner sets the threshold k
  for:
  - evidence-3
- id: throw
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts on an invalid signature error
  for:
  - what
- id: zero
  source: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is an invalid signature error
  for:
  - what
- id: k
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: k()(uint256)
  args: []
  is: '3'
  says: the threshold k is three signatures
  for:
  - evidence-1
  - what
- id: signers
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: getSigners()(address[])
  args: []
  is:
  - '0x4eb0ac1de4ccc47f8fa5312a8face1f0b4154e7b'
  - '0x239cb55cabb87336c6f8e5277a1fa2cb85fc0806'
  - '0x0e7e92e2ae0e28f04b1288c2b70a52262e9b9eaf'
  - '0xc70f85ad44c092a8e300a9e4ae34628e96d5149a'
  says: the vault stores four signers
  for:
  - what
- id: s1
  code: '0x4eb0ac1de4ccc47f8fa5312a8face1f0b4154e7b'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: s2
  code: '0x239cb55cabb87336c6f8e5277a1fa2cb85fc0806'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: s3
  code: '0x0e7e92e2ae0e28f04b1288c2b70a52262e9b9eaf'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: s4
  code: '0xc70f85ad44c092a8e300a9e4ae34628e96d5149a'
  is: empty
  says: the fourth signer has no code
  for:
  - notes
- id: paused
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: owner
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: owner()(address)
  args: []
  is: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
  says: the vault's owner is 0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5
  for:
  - action
  - evidence-3
  - justification
- id: mindelay
  call: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
  fn: getMinDelay()(uint256)
  args: []
  is: '172800'
  says: the owner is a timelock with a two-day minimum delay
  for:
  - action
  - evidence-3
  - justification
- id: proposer
  call: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb'
  is: 'true'
  says: the Safe 0xdb1a35b0 holds the timelock's proposer role
  for:
  - action
  - evidence-3
- id: executor
  call: '0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb'
  is: 'true'
  says: the Safe 0xdb1a35b0 holds the timelock's executor role
  for:
  - action
  - evidence-3
- id: safe-owners
  call: '0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x675ebdc155e89c31229b0c7af38d8d355e61f50d'
  says: that Safe has a single owner
  for:
  - action
  - evidence-3
- id: safe-threshold
  call: '0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb'
  fn: getThreshold()(uint256)
  args: []
  is: '1'
  says: that Safe acts on one owner signature
  for:
  - action
  - evidence-3
- id: safe-owner-nonce
  nonce: '0x675ebdc155e89c31229b0c7af38d8d355e61f50d'
  is: 9
  says: the Safe's owner has nonce 9 at the block
  for:
  - action
- id: multisig
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: multisigAdmin()(address)
  args: []
  is: '0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb'
  says: the same Safe is the vault's multisigAdmin
  for:
  - notes
- id: fees-usdc
  call: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  fn: fees(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '520269376'
  says: accrued USDC fees are about 520 USDC
  for:
  - whose
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  is: '89868751099'
  says: the vault holds about 89,868 USDC
  for:
  - notes
- id: tx
  tx: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  to: '0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b'
  ok: true
  says: a real redeem sent to the vault succeeded
  for:
  - evidence-2
- id: r-today
  replay: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-2
- id: r-8151
  replay: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  run: eip8151
  ok: true
  says: under EIP-8151 as sent, the redeem still passes
  for:
  - evidence-2
- id: r-code
  replay: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  run: eip8151_signer_code
  ok: false
  says: with real code at a signer, the redeem reverts
  for:
  - evidence-2
  - what
- id: r-delegated
  replay: '0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, the redeem passes
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6c70c6a2-rot, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''so its pending releases need another signer'' overstates. The real redeems carry all
    four signatures (0x4eb0, 0x239c, 0x0e7e, 0xc70f in that order), and the loop stops once three count. If one
    of the first three signers migrates, a release that carries its signature among the first three reverts as sent,
    but passes resubmitted with the other three signatures already in hand. If 0xc70f migrates, redeems sent in
    this order never reach its signature. The card should say: ''A redeem fails if  (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeVault (owner a two-day timelock run by a live 1-of-1 Safe): redeem needs ECDSA signatures
    from 3 of 4 stored signers (no code), stopping once three count; no ERC-1271. A redeem that reaches a migrated
    signer''s signature before three valid ones reverts; resent without it, it passes on the other three, else another
    signer re-signs; the owner can add/remove signers. Releases carry no nonce/deadline and can be re-signed: PQ-17
    not PQ-15. Holds ~89,869 USDC, 2,386 DAI, 3.50 WETH, 0.081 WBTC (mixed: fees are the operator''s). Re-rated
    LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected to what-2 and evidence-2 overstating one signer''s effect;
    the reader reworded both and resubmitted ACCEPTED.'
related: []
---

## What happens

BridgeVault pays a redeem when three of its four stored signers sign it with ECDSA. A redeem fails if it reaches a migrated signer's signature before three valid ones; sent again without it, it passes on the other three. Delegations keep working.

## Evidence

- [redeem](https://etherscan.io/address/0x6c70c6a2b6b2b0d40e826bfde89fe2e081ca408b#code) recovers each signature with ECDSA, counts each stored signer once and requires k, which is 3.
- [A real redeem](https://etherscan.io/tx/0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9) passes under EIP-8151 as sent and reverts when its first signer, 0x4eb0, has real code.
- The [owner](https://etherscan.io/address/0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5) is a timelock with a two-day delay, run by a one-owner Safe; it can add and remove signers and set the threshold.

## Reviewer notes

### Mechanism

redeem (BridgeVault.sol 77-125) builds an eth-signed hash of the amount, recipient, burn id, token and chain id, then for each signature calls ECDSA.recover (97) and counts it when it equals a stored signer not yet used (99); it stops at k valid and requires k (117), marks the burn id executed (118) and pays the recipient less the redeem fee (122). ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol 27, 90, 141), so under EIP-8151 a signature from a signer whose account has real code reverts the whole redeem once the loop reaches it. At the block the vault has four signers, all accounts without code and with nonce 0, and k is 3. The owner, 0x99d3cf6a9ffeb0192ff2805659f6ce6539b415d5, is a timelock with a 172,800-second minimum delay whose proposer and executor role is held by the Safe 1.3.0 0xdb1a35b0c8bb727a8ce5314b4fcca874614138bb (one owner, 0x675ebdc155e89c31229b0c7af38d8d355e61f50d, no code, nonce 9); that Safe is also multisigAdmin, which can pause and withdraw fees. The owner can add a signer (199-204), remove one while more than k remain (219-233) and set k (240-244), so a replacement signer can re-sign any burn id not yet executed. The vault holds about 89,868 USDC, 2,386 DAI, 3.50 WETH and 0.081 WBTC, of which accrued fees are a small part (520 USDC); redeem is the only function that pays out locked tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: redeem calls ECDSA.recover only (line 97), and a zero recovery reverts (ECDSA.sol lines 27 and 141).
- Ruled out: a signature others relied on: the user locks or burns on the other chain, but the release is signed off chain and the live owner can install signers that re-sign any burn id not yet executed, so migrating adds nothing the signers cannot already do: a notice, not a rated finding.
- Ruled out: a break with nobody migrating: the replay of 0x96cdc7571f8b4a3d38527b744d2b11219c68e0cdf5c859744a20823a452475b9 passes under EIP-8151 as sent, and with an EIP-7702 delegation at the signer. A redeem with a tight gas limit is the separate card bridgevault-6c70c6a2-sender-gas-limits, not folded here.
- Ruled out: a dormant or paused vault: paused() is false at the block and the dossier counts 79 calling transactions in the 90 days before it.
- Ruled out: the old card's LOW rating: a signer moving its own account to real code is a migration notice, so INFORMATIONAL.
- Ruled out: copies: the dossier lists none; this is the only address of its code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
