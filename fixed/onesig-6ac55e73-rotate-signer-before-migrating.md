---
id: onesig-6ac55e73-rotate-signer-before-migrating
format: 2
title: 'OneSig: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless signers move their accounts to real code, and setSigner can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  name: OneSig
  code: verified
  code_url: https://etherscan.io/address/0x6ac55e733dff03a54251670df0667774e8f7d28f#code
  copies: 23
  family: 3b53e50841ae962320e65ef130b9d02a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  file: contracts/MultiSig.sol
  line: 180
  has: address currentSigner = ECDSA.recover(_digest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  file: contracts/MultiSig.sol
  line: 185
  has: if (!isSigner(currentSigner)) revert SignerNotFound(currentSigner);
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  file: contracts/MultiSig.sol
  line: 112
  has: function setSigner(address _signer, bool _active) external onlySelfCall {
  says: setSigner changes who may sign and only the contract itself can call it
  for:
  - action
  - evidence-2
  - justification
- id: exec
  source: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  file: contracts/OneSig.sol
  line: 204
  has: '.to.call{ value: _transaction.calls[i].value }('
  says: a signed batch makes the contract call any target, itself included
  for:
  - action
  - evidence-2
- id: verify
  source: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  file: contracts/OneSig.sol
  line: 236
  has: verifySignatures(digest, _signatures);
  says: a batch needs the threshold of signatures
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  fn: threshold()(uint256)
  args: []
  is: '3'
  says: three signatures are required
  for:
  - what
- id: total
  call: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  fn: totalSigners()(uint256)
  args: []
  is: '5'
  says: five signers are stored
  for:
  - what
- id: nonce-now
  call: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  fn: nonce()(uint64)
  args: []
  is: '3'
  says: three batches have run
  for:
  - what
- id: nonce-before
  call: '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  fn: nonce()(uint64)
  args: []
  is: '3'
  at: 25800000
  says: the count was already three at block 25,800,000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6ac55e733dff03a54251670df0667774e8f7d28f'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: signer-0-code
  code: '0x18b3bf351b161e3de0d9d47efa80d9f474bdd5d1'
  is: empty
  says: this stored signer has no code
  for:
  - what
- id: signer-1-code
  code: '0xf02cc4dc84ac59bd6089baddceb9d4ef3aefb0f0'
  is: empty
  says: this stored signer has no code
  for:
  - what
- id: signer-2-code
  code: '0x565cfd7224bbc2a81a6e2a1464892ecb27efb070'
  is: empty
  says: this stored signer has no code
  for:
  - what
- id: signer-3-code
  code: '0x79e2b9c1f6c9ed1375c93aaf139e6c4537f48523'
  is: empty
  says: this stored signer has no code
  for:
  - what
- id: signer-4-code
  code: '0x8a403992b0d9ca20f009063c7be6f20814cb8aeb'
  is: empty
  says: this stored signer has no code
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol:180/185 recovers via ECDSA and checks signerSet with no ERC-1271; setSigner (line 112) is onlySelfCall, so signers rotate by a signed batch; matches PQ-17."
  claims: "221540d26ea939a755fdcb0e6e1a3dd9359c83fd3123731b9468bffba5432d26"
related: []
---

## What happens

OneSig runs a batch when 3 of its 5 stored signers sign it with ECDSA. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working. Today all five are accounts without code. It holds no ETH, and its count has stayed at 3 since block 25,800,000.

## Evidence

- [verifyNSignatures](https://etherscan.io/address/0x6ac55e733dff03a54251670df0667774e8f7d28f#code) recovers each signature with ECDSA and accepts only an address in its signer set; it never asks that account.
- [setSigner](https://etherscan.io/address/0x6ac55e733dff03a54251670df0667774e8f7d28f#code) can be called only by the contract itself, through a batch the threshold of signers signed.

## Reviewer notes

### Mechanism

verifyNSignatures (contracts/MultiSig.sol, line 167) recovers each signer on line 180 and tests it against signerSet on line 185. executeTransaction (OneSig.sol, line 187) verifies threshold signatures over a merkle root and then calls each leaf target; setSigner (MultiSig.sol line 112) is onlySelfCall, so rotating a signer takes a signed batch that calls the contract itself. Neither isValidSignature selector is in the code, so a signer account is never asked. Under EIP-8151 an account with real code recovers no address and cannot sign; if three or more of the five did so, no batch could pass and the set could not be changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: a different code from the parent card's contract: same code hash is read in the facts; state differs (this address holds no ETH, a different signer set, nonce 3).
- Ruled out: an ERC-1271 or code-test path: neither selector is in the code.
- Ruled out: not read: who the five signers are, what the three executed batches did, and who relies on this contract; logs are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
