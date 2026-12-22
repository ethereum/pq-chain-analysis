---
id: transactaiescrowv5-fddecff1-rotate-signer-before-migrating
format: 2
title: Escrow proof submissions stop if the fee-saver key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the fee-saver key's account moves to real code, and the owner can set a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  name: TransactAIEscrowV5
  code: verified
  code_url: https://etherscan.io/address/0xfddecff1d4fb07978efe8155d366a6c473faa7f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22ed3bf4aaff4453c7f174487e3fa803374057f1'
value:
  usd: 6
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new fee-saver key with setFeeSaverSigner before the current key's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  line: 53
  has: contract TransactAIEscrowV5 is ReentrancyGuard, Pausable, Ownable {
  says: the verified source declares TransactAIEscrowV5
  for:
  - name
- id: deposit
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  lines:
  - 1003
  - 1011
  has: 'depositAmount: uint128(msg.value),'
  says: a job records the ETH its requester deposits
  for:
  - evidence-3
- id: deposited
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  fn: totalDeposited()(uint256)
  is: 3500000000000000
  says: 0.0035 ETH deposited in all jobs to the block
  for:
  - whose
- id: settled
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  fn: totalSettled()(uint256)
  is: 3500000000000000
  says: all 0.0035 ETH settled, so no requester deposit is open
  for:
  - whose
- id: pending
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  fn: totalPendingWithdrawals()(uint256)
  is: 2633869611618384
  says: 0.002634 ETH of executor payouts wait to be withdrawn
  for:
  - whose
- id: fees
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  fn: accruedProtocolFees()(uint256)
  is: 866130388381616
  says: 0.000866 ETH of protocol fees are owed to the treasury
  for:
  - whose
- id: executor
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  line: 1081
  has: if (msg.sender != core.executor) revert OnlyExecutorCanSubmit();
  says: only the job's executor submits a proof
  for:
  - what
- id: batch
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  line: 1062
  has: _doSubmitProof(p.jobId, p.txHash, p.gasSaved, p.feeSaved, p.proofHash, p.kmsSignature);
  says: the batch entry runs the same proof check for each item
  for:
  - what
- id: isset
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  lines:
  - 1141
  - 1142
  has: if (signer != address(0)) {
  says: the signature check runs while feeSaverSigner is non-zero
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  lines:
  - 1167
  - 1168
  has: if (recovered != signer) revert InvalidKmsSignature();
  says: the ECDSA-recovered address must equal feeSaverSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  lines:
  - 595
  - 598
  has: feeSaverSigner = newSigner;
  says: the owner sets a new non-zero fee-saver key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disable
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  lines:
  - 627
  - 637
  has: feeSaverSigner = address(0);
  says: executeDisableFeeSaverSigner clears the key after a proposal
  for:
  - evidence-2
  - what
- id: timelock
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  line: 240
  has: uint256 public constant FEE_SAVER_DISABLE_DELAY = 7 days;
  says: clearing the key waits 7 days after the proposal
  for:
  - evidence-2
  - what
- id: refund
  source: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  file: contracts/TransactAIEscrowV5.sol
  lines:
  - 1300
  - 1312
  has: '(bool sent, ) = payable(core.requester).call{value: refundAmount}("");'
  says: after the deadline the requester gets an unexecuted job's deposit back
  for:
  - evidence-3
- id: signer
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  fn: feeSaverSigner()(address)
  is: '0x3c7837cffe625b8f7b3b2121e16ff7036666e4b5'
  says: the stored fee-saver key at the block
  for:
  - evidence-1
- id: signereoa
  code: '0x3c7837cffe625b8f7b3b2121e16ff7036666e4b5'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: notpaused
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  fn: paused()(bool)
  is: false
  says: the escrow is not paused at the block
  for:
  - notes
- id: owner
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  fn: owner()(address)
  is: '0x22ed3bf4aaff4453c7f174487e3fa803374057f1'
  says: the owner at the block
  for:
  - evidence-2
- id: ownerok
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  data: '0x60c1c2df000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x22ed3bf4aaff4453c7f174487e3fa803374057f1'
  is: 0x
  says: the owner can set a new fee-saver key at the block
  for:
  - action
  - evidence-2
  - justification
- id: notowner
  call: '0xfddecff1d4fb07978efe8155d366a6c473faa7f3'
  data: '0x60c1c2df000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3c7837cffe625b8f7b3b2121e16ff7036666e4b5'
  reverts_with: '0x118cdaa7'
  says: another account cannot set the key (OwnableUnauthorizedAccount)
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fddecff1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: TransactAIEscrowV5 accepts proof submissions only on the fee-saver
    key''s ECDSA signature while one is set, and the live owner can set a new key or disable the check after 7 days.
    verify_card first rejected the card for calling verified code unverified, then the refuter corrected whose to
    mixed; the final card has a refuter''s agreement and verify_card''s acceptance.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proofs need ECDSA.recover == feeSaverSigner (lines 1141-1168), only path to EXECUTED; owner EOA can call setFeeSaverSigner at the block; whose mixed matches the four balance reads"
  claims: "25e0a5c60e432741c524fc0b1092c4c831accf9d2b5901c6c0e43c2b6739ef83"
related: []
---

## What happens

This job escrow accepts an executor's proof of work only with a signature from the stored fee-saver key, while one is set. If that key's account moves to real code, proofs fail until the owner sets a new key or disables the check; an EIP-7702 delegation keeps working.

## Evidence

- [_doSubmitProof](https://etherscan.io/address/0xfddecff1d4fb07978efe8155d366a6c473faa7f3#code) recovers the proof's signature with ECDSA and reverts unless it equals feeSaverSigner.
- [setFeeSaverSigner](https://etherscan.io/address/0xfddecff1d4fb07978efe8155d366a6c473faa7f3#code) lets the owner swap the key; clearing it takes a 7-day timelock.
- [claimRefund](https://etherscan.io/address/0xfddecff1d4fb07978efe8155d366a6c473faa7f3#code) will return a requester's deposit for a future job after its deadline if no proof was accepted.

## Reviewer notes

### Mechanism

Requesters deposit ETH with createJob (lines 982-1024). submitProof (lines 1030-1039) and submitProofBatch (lines 1051-1065) run _doSubmitProof (lines 1069-1188): the caller must be the job's executor (line 1081), the deadline must not have passed, and the proof hash must match. While feeSaverSigner is non-zero (lines 1141-1142) it hashes the job fields with the Ethereum signed message prefix, recovers the signature with OpenZeppelin ECDSA and reverts with InvalidKmsSignature unless the recovered address equals feeSaverSigner (lines 1167-1168); then the job becomes EXECUTED. setFeeSaverSigner (lines 595-608) is onlyOwner and refuses the zero address. The only way to clear the key is proposeDisableFeeSaverSigner (lines 616-620) followed, after FEE_SAVER_DISABLE_DELAY of 7 days (line 240), by executeDisableFeeSaverSigner (lines 627-637), which sets it to zero and turns the check off. If no proof is accepted, the requester takes the deposit back with claimRefund after the deadline (lines 1300-1316). The source comments say the key is a KMS-held key of the team's daemon.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _doSubmitProof calls ECDSA.recover and compares the address, nothing else (lines 1141-1169).
- Ruled out: an unset key: feeSaverSigner is 0x3c7837cffe625b8f7b3b2121e16ff7036666e4b5 at the block, an account with no code; the contract is not paused.
- Ruled out: a dead owner: the owner 0x22ed3bf4aaff4453c7f174487e3fa803374057f1 has no code and a call of setFeeSaverSigner from it succeeds at the block.
- Ruled out: locked deposits: no requester deposit is open at the block (totalDeposited equals totalSettled, 0.0035 ETH); the balance is 0.002634 ETH of executor payouts awaiting withdrawal and 0.000866 ETH of protocol fees for the treasury. For future jobs, claimRefund pays the requester after the deadline whatever the signer does (lines 1300-1316), so the impact is liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
