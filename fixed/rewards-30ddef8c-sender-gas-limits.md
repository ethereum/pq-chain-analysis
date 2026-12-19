---
id: rewards-30ddef8c-sender-gas-limits
format: 2
title: AUTO reward claims sent with a tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: The claim's limit, 856 above what it used, cannot cover the higher recovery cost under EIP-8151;
  the sender resends.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  name: Rewards
  label: 'deployed by AUTO: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x30ddef8cedee40df8cab52813fc929da2bcc070c#code
  copies: 2
  family: 7a460506d811c2e665888d0eb10c98c9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 320
impact: liveness
action: Re-estimate each claim's gas limit after EIP-8151 activates (the claimant's wallet sets it) and resend any
  claim that ran out.
evidence_level: executed
checks:
- id: claim
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  lines:
  - 66
  - 77
  has: if (recipient.wallet != msg.sender) {
  says: claim lets only the wallet named in the claim claim, so that wallet sends the transaction and sets its gas
    limit
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  line: 145
  has: address signatureSigner = genHash(recipient).recover(v, r, s);
  says: the claim recovers a signer from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  line: 147
  has: if (signatureSigner != rewardsSigner) {
  says: the recovered address must equal the stored rewards signer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the builtin ecrecover, with no gas amount set in the code
  for:
  - evidence-1
  - justification
- id: transfer
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  line: 170
  has: rewardToken.safeTransfer(sendTo, claimableAmount);
  says: the claimed tokens go to the wallet that claims
  for:
  - evidence-1
  - whose
- id: signer
  call: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  fn: rewardsSigner()(address)
  is: '0x923720b4aa90cdec2c241682f89e6bf02febd509'
  says: the rewards signer at the block is 0x923720b4aA90CdEc2c241682F89e6bF02FeBD509
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x923720b4aa90cdec2c241682f89e6bf02febd509'
  is: empty
  at: 26387157
  says: the recovered account has no code at the replayed block, so its signature still recovers under EIP-8151
  for:
  - evidence-3
- id: sender-code
  code: '0xb39d722da991c60c44c33d3b6180c362e7ddaeea'
  is: empty
  at: 26387157
  says: the claim's sender is an account without code, which sets its own gas limit
  for:
  - action
  - what
- id: sender-nonce
  nonce: '0xb39d722da991c60c44c33d3b6180c362e7ddaeea'
  is: 145
  says: the sender is a live account at the block
  for:
  - notes
- id: tx
  tx: '0xb6aa859906c2fb76ed65985f25b578823f879727563dc698a78fe1d0ef220797'
  to: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  ok: true
  says: a real claim to this address succeeded today
  for:
  - evidence-2
  - what
- id: claimed
  logs: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  topic: '0x4ec90e965519d92681267467f775ada5bd214aa92c0dc93d90a5e880ce9ed026'
  from: 26387157
  to: 26387157
  count: 1
  has: 000000000000000000000000b39d722da991c60c44c33d3b6180c362e7ddaeea
  says: the transaction's receipt carries this contract's Claimed event for wallet 0xb39d722Da991c60c44C33D3b6180c362e7DdaEeA
  for:
  - evidence-2
  - what
- id: tx-old
  tx: '0x6f84d792831b7c9804f9136a6574a19f8116ad473d938aefb0673ca6912737e7'
  to: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  ok: true
  says: the same sender's earlier claim to this address also succeeded, with 924 gas of margin
  for:
  - notes
- id: r-today
  replay: '0xb6aa859906c2fb76ed65985f25b578823f879727563dc698a78fe1d0ef220797'
  run: today
  ok: true
  says: replayed today it reproduces its receipt, 68,744 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xb6aa859906c2fb76ed65985f25b578823f879727563dc698a78fe1d0ef220797'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at the limit it was sent with
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token
  call: '0x1ec8eaa3f68261e793c48486b12092336a03c479'
  fn: symbol()(string)
  is: AUTO
  says: the reward token is AUTO
  for:
  - what
- id: held
  call: '0x1ec8eaa3f68261e793c48486b12092336a03c479'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  is: '1766661350803656853558190'
  says: the contract holds the AUTO it pays out
  for:
  - whose
- id: no-1271
  selector: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for a signer with code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30ddef8c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Rewards (Tokemak AUTO), verified. A real claim transaction 0xb6aa8599 (block 26,387,157) was sent
    with a 69,600 gas limit and used 68,744; the dossier''s replay fails with OutOfGas under EIP-8151 alone (a cold
    recovery adds 3,100), so the claimant''s own limit is what fails and the code fixes no gas amount. The rewards
    signer 0x923720b4 is code-less, so its migration is a separate notice named in ruled out. PQ-18, LOW, liveness;
    project left empty (only a Tokemak copyright header), value 0 because AUTO is unpriced. Candidate: no eip8151_more_gas
    run. Refuter re-read the source, the tx and the replay and agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified Rewards: a real claim with a 69,600 gas limit used 68,744 and fails under EIP-8151 alone in the study's replay; the claimant sets the limit and the code fixes no gas amount. LOW PQ-18, candidate; the rewards signer is code-less."
  claims: "7275e86ee2c12a4212396b39fa295e0957775637e5e62fa38ef82fa1ff943a02"
related: []
---

## What happens

The rewards contract pays AUTO to a wallet that sends a claim carrying its rewards signer's signature. A real claim used 68,744 of the 69,600 gas its sender allowed and runs out of gas replayed under EIP-8151. The sender has no code, so it sets that limit itself.

## Evidence

- [claim](https://etherscan.io/address/0x30ddef8cedee40df8cab52813fc929da2bcc070c#code) recovers the rewards signer with ecrecover, sets no gas for it, and pays the wallet that sends the claim.
- [A real claim](https://etherscan.io/tx/0xb6aa859906c2fb76ed65985f25b578823f879727563dc698a78fe1d0ef220797) succeeds today and runs out of gas replayed under EIP-8151 at the limit its sender set.
- [The rewards signer](https://etherscan.io/address/0x923720b4aA90CdEc2c241682F89e6bF02FeBD509) has no code, so the claim's signature still recovers under EIP-8151 and only its cost changes.

## Reviewer notes

### Mechanism

claim (Rewards.sol 66-77) requires recipient.wallet == msg.sender, so the claimant's own account sends the transaction and sets its gas limit; _claim (138-173) recovers the signer from genHash(recipient).recover(v, r, s) (145), which is OpenZeppelin's ECDSA.recover (ECDSA.sol 164-173) and the builtin ecrecover (ECDSA.sol 152) with no gas amount set, and requires the result to equal the stored rewardsSigner (147). That signer, rewardsSigner() at the block, is 0x923720b4aA90CdEc2c241682F89e6bF02FeBD509: an account with no code, so under EIP-8151 the recovery still returns it and only its price rises. Transaction 0xb6aa859906c2fb76ed65985f25b578823f879727563dc698a78fe1d0ef220797 (block 26,387,157) is such a claim, sent by 0xB39d722Da991c60c44C33D3b6180c362e7DdaEeA (no code, nonce 145 at the block) for its own wallet: gas limit 69,600, receipt 68,744. The study's replay reproduces the receipt today and runs out of gas under EIP-8151 at that limit. The same sender's earlier claim 0x6f84d792831b7c9804f9136a6574a19f8116ad473d938aefb0673ca6912737e7 (block 26,371,444) used 85,868 of an 86,792 limit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is the builtin ecrecover (ECDSA.sol 152), which forwards all gas, and the study's scan found no gas constant at this site.
- Ruled out: a signer with code asked another way: the recovered account 0x923720b4aA90CdEc2c241682F89e6bF02FeBD509 has no code at the replay's block, and the contract has no ERC-1271 path (selector 0x1626ba7e absent).
- Ruled out: a bundled step that checks the same signature: the transaction calls this address only, and its receipt carries this contract's Claimed event and the token's transfer to the claimant.
- Ruled out: a lasting stop: nothing in the contract pauses claims or caps them, the contract holds the AUTO it pays, and the sender sets the limit and can resend.
- Ruled out: the other address that runs this code: this card's facts and reads are this address's own (the row stands for two addresses).
- Ruled out: the rewards signer's own migration, which would make every claim fail once that account takes real code, is a separate notice and is not folded into this card.
- Ruled out: the old card's claim that the transaction passes with more gas: the dossier lists no more-gas run, so this card does not say it; the transaction that old card cited is not in the replay record.

### Questions

- Replay 0xb6aa859906c2fb76ed65985f25b578823f879727563dc698a78fe1d0ef220797 with run eip8151_more_gas: the dossier lists no more-gas run, so the extra gas this claim needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
