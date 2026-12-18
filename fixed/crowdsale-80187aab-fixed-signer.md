---
id: crowdsale-80187aab-fixed-signer
format: 2
title: Stoploss claims end for good if the insurance keeper moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the keeper's account takes real code; the contract has no way to replace the
  keeper.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  name: Crowdsale
  code: verified
  code_url: https://etherscan.io/address/0x80187aab7db153e4e8658ebcb90056c539c8b1e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd5f3681e63b691efce14988c051b0e94460b36c'
value:
  usd: 350
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the keeper's account free of real code while claims are owed; the team's multisig can move the DAI
  out with rescueERC20.
evidence_level: source
checks:
- id: recover
  source: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  file: contracts/Crowdsale.sol
  lines:
  - 511
  - 515
  has: address signer = ECDSA.recover(signedMessageHash, signature);
  says: the proof's signer is recovered with ECDSA and must equal the target address
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  file: contracts/Crowdsale.sol
  line: 1079
  has: _verifyHash(stoplossMessageHash, stoplossProof, insuranceKeeperAddress);
  says: claimStoploss checks the proof against the insurance keeper's address
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  file: contracts/Crowdsale.sol
  line: 1084
  has: IERC20(daiAddress).safeTransfer(targetAddress, daiAmountToClaim);
  says: after the check, the claimant is paid in DAI
  for:
  - evidence-1
  - what
- id: keeperset
  source: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  file: contracts/Crowdsale.sol
  line: 292
  has: insuranceKeeperAddress = params.insuranceKeeperAddress;
  says: the keeper is assigned in the constructor, its only assignment in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keeper
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: insuranceKeeperAddress()(address)
  is: '0xcd5f3681e63b691efce14988c051b0e94460b36c'
  says: the insurance keeper at the block
  for:
  - action
  - evidence-2
  - what
- id: keepercode
  code: '0xcd5f3681e63b691efce14988c051b0e94460b36c'
  is: empty
  says: the keeper's account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: proofs
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: totalProofsCount()(uint256)
  is: '0'
  says: no stoploss proof has been committed
  for:
  - evidence-2
  - what
- id: noproof
  source: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  file: contracts/Crowdsale.sol
  line: 1071
  has: require(stoplossProof.length > 0, 'invalid stoploss proof');
  says: a claim needs a committed proof
  for:
  - what
- id: rescue
  source: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  file: contracts/Crowdsale.sol
  lines:
  - 815
  - 821
  has: external onlyMultisig { uint256 balanceToRescue = IERC20(asset).balanceOf(address(this)); IERC20(asset).safeTransfer(recipient,
    balanceToRescue);
  says: the multisig can move any token balance out
  for:
  - action
  - whose
- id: owner
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: owner()(address)
  is: '0xcd5f3681e63b691efce14988c051b0e94460b36c'
  says: the owner is the same key as the keeper
  for:
  - notes
- id: asales
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: totalTokenASalesCount()(uint256)
  is: '2'
  says: 'the counter starts at 1: one token A sale ever'
  for:
  - notes
- id: bsales
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: totalTokenBSalesCount()(uint256)
  is: '2'
  says: 'the counter starts at 1: one stoploss sale ever'
  for:
  - what
- id: bsale1
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: tokenBSales(uint256)(uint256,address)
  args:
  - 1
  is:
  - '1'
  - '0xcd5f3681e63b691efce14988c051b0e94460b36c'
  says: the one stoploss sale belongs to the keeper
  for:
  - what
  - whose
- id: asale-keeper
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: tokenASales(address)(uint256,address)
  args:
  - '0xcd5f3681e63b691efce14988c051b0e94460b36c'
  is:
  - '1'
  - '0xcd5f3681e63b691efce14988c051b0e94460b36c'
  says: the one token A sale is the keeper's
  for:
  - what
  - whose
- id: multisig
  call: '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  fn: multisigAddress()(address)
  is: '0x21af258f7c2e96514b3e766ee6bd9bf1e133936a'
  says: the rescue multisig
  for:
  - action
  - whose
- id: safe-owners
  call: '0x21af258f7c2e96514b3e766ee6bd9bf1e133936a'
  fn: getOwners()(address[])
  is:
  - '0xcd5f3681e63b691efce14988c051b0e94460b36c'
  - '0xb7d3a2f590454250cc9410e2b50f588a4dadc951'
  - '0x228b167a1dfa1a044bfa5dad089f7cfc10df6000'
  - '0x9d00ed269de48760d6ea1718c9f1e85b1090bcdc'
  - '0xfcbd54fb425d8e13ca4808490c7e2a2efc5b45af'
  says: the keeper is one of the Safe's five owners
  for:
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80187aab7db153e4e8658ebcb90056c539c8b1e3'
  is: '350000000000000000000'
  says: the contract holds 350 DAI
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80187aab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: ''buyers of stoploss insurance'' — the only token A and stoploss sale ever made
    is the keeper''s own; the card should say the only claim at stake is the keeper''s.; whose: should be operator,
    not ''not established'' — the sole buyer is the keeper and the team''s 3-of-5 Safe can move all DAI with rescueERC20.;
    action (follow-up): mention that the multisig can move the DAI out through rescueERC20 if claims stop. (the
    card was edited after this answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A Crowdsale whose stoploss claims pay DAI only on a proof signed by the insurance keeper, set in
    the constructor and replaced by nothing: moved to fixed-signer, INFORMATIONAL under PQ-17 (was LOW). Corrections
    after the refuter: the one stoploss sale is the keeper''s own, so whose is operator; the action names the multisig''s
    rescueERC20.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimStoploss requires a proof recovered to insuranceKeeperAddress (Crowdsale.sol:1071-1079, 511-515), set only at line 292; node reads match (keeper EOA, 0 proofs, 1 B sale)"
  claims: "463d9b5979f4dc0f62a65b3c801ff051e83a77f26a18c3d34158cffbc51404c6"
related: []
---

## What happens

Stoploss claims pay DAI only on a proof the insurance keeper signs with ECDSA, a key set at deployment that nothing replaces; the one stoploss sale is the keeper's. No proof is committed yet; if the keeper's account takes real code, claims fail for good, though an EIP-7702 delegation keeps working.

## Evidence

- [claimStoploss](https://etherscan.io/address/0x80187aab7db153e4e8658ebcb90056c539c8b1e3#code) pays DAI only if the latest committed proof recovers to the insurance keeper's address.
- [insuranceKeeperAddress](https://etherscan.io/address/0x80187aab7db153e4e8658ebcb90056c539c8b1e3#code) is written only in the constructor; it holds an account with no code, and no proof is committed.

## Reviewer notes

### Mechanism

claimStoploss (lines 1035-1094) takes the latest proof in stoplossProofs, requires it to be non-empty (line 1071), hashes (insuranceKeeperAddress, insuranceRecoveryFee, nonce) and calls _verifyHash (line 1079), which recovers the signer with ECDSA over the eth-signed hash (line 511) and requires it to equal insuranceKeeperAddress (lines 512-515). Only then does it pay DAI (line 1084). Proofs are committed by commitProof (line 1022), callable only by the keeper. insuranceKeeperAddress is assigned only in the constructor (line 292); no function writes it, and the contract is not a proxy. At the block the keeper (also the owner) is an account without code with nonce 25, no proof has been committed (totalProofsCount 0), and one insurance sale exists (totalTokenBSalesCount 2, counter starts at 1). claimStartTimestamp has passed, so claims open as soon as the keeper commits a proof. If the keeper's account takes real code, every committed proof fails the comparison, and closeLoanWithPermit, which needs a claimed stoploss (line 1115), also cannot run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the keeper: _verifyHash (lines 503-516) compares the ECDSA result only.
- Ruled out: a setter for the keeper: insuranceKeeperAddress is written only at line 292, in the constructor; the earlier placement named the owner as the signer, which is wrong, though the owner and the keeper are the same address at the block.
- Ruled out: funds locked: the multisig (0x21af258f7c2e96514b3e766ee6bd9bf1e133936a, a contract) can move any token out with rescueERC20 (lines 815-821), so the 350 DAI held is not locked.
- Ruled out: a rechecked signature (signature-rechecked): no proof has been committed, and the keeper can already void claims without migrating by committing a new proof, which replaces the latest one.
- Ruled out: the DAI and token permits in the buy, insurance, emergency withdrawal and loan paths are recovered by the token contracts, not by this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
