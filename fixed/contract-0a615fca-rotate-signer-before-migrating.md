---
id: contract-0a615fca-rotate-signer-before-migrating
format: 2
title: Escrow backend signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a615fca29792affea7984d88f43ec8005f6591a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43b37f26f7acd01dd6e7477bdf7d57e5276e4117'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the backend signer with setBackendSigner, and move ownership with transferOwnership, before that
  account takes real code.
evidence_level: bytecode
checks:
- id: claim-sel
  selector: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)
  says: the contract has a claimEscrow function with this selector
  for:
  - what
- id: ecrec
  bytecode: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) and forwards all its gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  has: 6005546001600160a01b03908116911603
  says: the code compares an address with storage slot 5, the stored backend signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code, so no signer is asked through it
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code either
  for:
  - evidence-1
  - what
- id: signer
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: backendSigner()(address)
  says: the stored backend signer is 0x43b3...4117
  is: '0x43b37f26f7acd01dd6e7477bdf7d57e5276e4117'
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: owner()(address)
  says: the contract's owner is the same account
  is: '0x43b37f26f7acd01dd6e7477bdf7d57e5276e4117'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x43b37f26f7acd01dd6e7477bdf7d57e5276e4117'
  says: the signer's account holds no code at the block
  is: empty
  for:
  - evidence-2
  - what
- id: eoa-nonce
  nonce: '0x43b37f26f7acd01dd6e7477bdf7d57e5276e4117'
  says: the account has sent 7 transactions, so its key has been used
  is: 7
  for:
  - notes
- id: set-sel
  selector: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: setBackendSigner(address)
  says: setBackendSigner exists
  for:
  - action
- id: set-owner
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: setBackendSigner(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x43b37f26f7acd01dd6e7477bdf7d57e5276e4117'
  says: the owner's call to setBackendSigner does not revert
  is: 0x
  for:
  - action
  - justification
- id: set-other
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: setBackendSigner(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa7'
  from: '0x0000000000000000000000000000000000001234'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - justification
- id: xfer-sel
  selector: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: transferOwnership(address)
  says: transferOwnership exists
  for:
  - action
- id: paused
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: paused()(bool)
  says: the contract is not paused at the block
  is: false
  for:
  - notes
- id: exp1
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)()
  args:
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  - 4000000000
  - 0x
  reverts_with: '0x3c4fac2d'
  says: claiming escrow 1 fails with EscrowExpired
  for:
  - what
- id: exp2
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)()
  args:
  - 2
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  - 4000000000
  - 0x
  reverts_with: '0x3c4fac2d'
  says: claiming escrow 2 fails with EscrowExpired
  for:
  - what
- id: exp6
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)()
  args:
  - 6
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  - 4000000000
  - 0x
  reverts_with: '0x3c4fac2d'
  says: claiming escrow 6 fails with EscrowExpired
  for:
  - what
- id: gone3
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)()
  args:
  - 3
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  - 4000000000
  - 0x
  reverts_with: '0xf1d80ab1'
  says: escrow 3 no longer exists (EscrowNotFound)
  for:
  - what
- id: gone4
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)()
  args:
  - 4
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  - 4000000000
  - 0x
  reverts_with: '0xf1d80ab1'
  says: escrow 4 no longer exists (EscrowNotFound)
  for:
  - what
- id: gone5
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)()
  args:
  - 5
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  - 4000000000
  - 0x
  reverts_with: '0xf1d80ab1'
  says: escrow 5 no longer exists (EscrowNotFound)
  for:
  - what
- id: gone7
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: claimEscrow(uint256,bytes32,address,uint256,bytes)()
  args:
  - 7
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  - 4000000000
  - 0x
  reverts_with: '0xf1d80ab1'
  says: escrow 7 no longer exists (EscrowNotFound)
  for:
  - what
- id: refund2
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: refundEscrow(uint256)()
  args:
  - 2
  from: '0x1c3d6939e95b765913a0d830d875994cd254d752'
  says: escrow 2's depositor, a third account, can take its deposit back now, with no signature
  is: 0x
  for:
  - notes
- id: refund-other
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: refundEscrow(uint256)()
  args:
  - 2
  reverts_with: '0x82b42900'
  from: '0x0000000000000000000000000000000000001234'
  says: another caller cannot refund escrow 2
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a615fca29792affea7984d88f43ec8005f6591a'
  says: the contract holds about 0.00049 ETH
  is: 487736388170164
  for:
  - notes
- id: tot
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: totalEscrowedETH()(uint256)
  says: all but about 0.0000003 ETH of that is escrowed deposits
  is: 487398904844063
  for:
  - notes
- id: fees
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: accumulatedFees()(uint256)
  says: the rest is protocol fees
  is: 337483326101
  for:
  - notes
- id: feer
  call: '0x0a615fca29792affea7984d88f43ec8005f6591a'
  fn: feeRecipient()(address)
  says: the fees go to the same account
  is: '0x43b37f26f7acd01dd6e7477bdf7d57e5276e4117'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0a615fca, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4: sentence is true but its checks cover escrow ids 1-7 only; ids run 0-6 and escrow 0 (depositor
    = the signer, expired) is unchecked: add a claimEscrow(0,...) EscrowExpired check (the card was edited after
    this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Escrow backend signer must rotate its key before its account takes real code. A claim on an escrow
    needs the backend signer''s ECDSA signature. That signer is one stored key, an ordinary account that also owns
    the contract. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. All
    open escrows are past expiry. Replace the backend signer with setBackendSigner, and move ownership with transferOwnership,
    before that INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the
    reader''s notes, none a failing part: what-4: sentence is true but its checks cover escrow ids 1-7 only; ids
    run 0-6 and escrow 0 (depositor = the signer, expired) is unchecked: add a claimEscrow(0,...) EscrowExpired
    check. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

A claim on an escrow needs the backend signer's ECDSA signature. That signer is one stored key, an ordinary account that also owns the contract. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. All open escrows are past expiry.

## Evidence

- [The contract's code](https://etherscan.io/address/0x0a615fca29792affea7984d88f43ec8005f6591a#code) recovers the signature with ECDSA, and has no ERC-1271 path.
- [backendSigner()](https://etherscan.io/address/0x0a615fca29792affea7984d88f43ec8005f6591a#readContract) returns an account with no code that also owns the contract.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode (disassembly, and a decompiler as a lead). claimEscrow(id, secret, recipient, deadline, signature) checks the escrow exists, is not claimed or refunded and has not expired, then the secret's hash and the deadline, then recovers an address from the signature with the ecrecover precompile (all gas forwarded) and reverts InvalidBackendSignature unless it equals storage slot 5 (backendSigner). setBackendSigner is owner-only (Ownable). refundEscrow needs the depositor and no signature, after expiry. Owner, signer and fee recipient are one account without code (7 transactions sent).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code.
- Ruled out: Fixed gas: the ecrecover call forwards all gas, so nothing fails with nobody migrating.
- Ruled out: A second signature path: no delegatecall; the only other staticcall in the code is balanceOf.
- Ruled out: Funds stuck: a depositor refunds after expiry with no signature (escrow 2 shown); the owner's rescue(address,uint256,address) was not read in full.
- Ruled out: Copies: none in the dossier.

### Questions

- The code is unverified. Confirm by a replay with a signature from the stored key that a recovered address equal to backendSigner is what lets claimEscrow pay; the signed typed-data layout is not known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
