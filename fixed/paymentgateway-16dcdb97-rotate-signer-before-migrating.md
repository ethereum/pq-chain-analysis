---
id: paymentgateway-16dcdb97-rotate-signer-before-migrating
format: 2
title: Dormant payment gateway would reject validators whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: No validator is set today; one added later works until its account takes real code, and the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  name: PaymentGateway
  code: verified
  code_url: https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add only validator keys ready to stay without real code, and replace one with updateValidators before its
  account moves.
evidence_level: source
checks:
- id: ecdsa
  source: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  file: contracts/contractsv0.8/PaymentGateway.sol
  lines:
  - 40
  - 41
  has: 'require(validators.contains(_validator), "PaymentGateway: !verify");'
  says: the signature is recovered with ECDSA and the signer must be in the validator set
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  file: contracts/contractsv0.8/PaymentGateway.sol
  lines:
  - 102
  - 124
  has: IRefundGateway(refundAddress).transfer(_token, _to, _amount);
  says: a signed withdraw calls transfer on the refund contract
  for:
  - evidence-1
  - what
- id: setter
  source: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  file: contracts/contractsv0.8/PaymentGateway.sol
  line: 164
  has: function updateValidators(address[] memory _validators, bool _action) external onlyOwner {
  says: the owner adds or removes validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: empty
  call: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  fn: validator()(address[])
  is: []
  says: the validator set is empty at the block
  for:
  - evidence-2
  - justification
  - what
- id: revert
  call: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  fn: withdraw(address,address,uint256,bytes)
  args:
  - '0xa6a1cc527d48585538b137e6abc14b2a55489d11'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - '0x8511021196a1e42c0c0f9455603bfd798c8ae814b8276c5bb404493ed6b398422e5abb619bf78319a71c3f771c754cf2806a87ba143bf25c0792b158d5ec62221b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'PaymentGateway: !verify'
  says: a signed withdrawal fails the validator check today
  for:
  - what
- id: owner
  call: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  fn: owner()(address)
  is: '0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e'
  says: the owner who can change the validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e'
  is: 49
  says: the owner has sent 49 transactions, so it is a live key
  for:
  - justification
  - what
- id: ownercode
  code: '0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: unpaused
  call: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - notes
- id: refundeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcea2bdc80decfcc5b942f31963f097b0ab077ec0'
  is: 0
  says: the refund contract holds no ETH
  for:
  - notes
- id: refundlwc
  call: '0xa6a1cc527d48585538b137e6abc14b2a55489d11'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcea2bdc80decfcc5b942f31963f097b0ab077ec0'
  is: 0
  says: the refund contract holds no LWC, the whitelisted token
  for:
  - notes
- id: refundaddr
  call: '0x16dcdb978e0c466d617af028be814be6528be4dc'
  fn: refundAddress()(address)
  is: '0xcea2bdc80decfcc5b942f31963f097b0ab077ec0'
  says: the refund contract that pays withdrawals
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
- who: r-16dcdb97, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PaymentGateway: withdrawals need a signature of a validator in the stored set (plain ecrecover, no
    ERC-1271); the set is empty at the block, so the path is dormant, and the live owner can add validators with
    updateValidators. Migration notice, PQ-17, INFORMATIONAL; holds no ETH or LWC. Refuter agreed; the 90-day activity
    line comes from the dossier and states no use claim beyond it.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSigner (PaymentGateway.sol:38-43) requires a stored validator; set empty and withdraw reverts !verify at the block; live owner can refill it via updateValidators:164, so path is dormant"
  claims: "bc1ee767775260a41905b63e5ec2c1fd1d48f1241ee99cd4c619ab83f6da52a5"
related: []
---

## What happens

PaymentGateway pays a withdrawal through its refund contract when a validator in its stored set signs it with ECDSA. The set is empty, so no withdrawal passes; the owner can add validators. A validator whose account takes real code would stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code) recovers the signature with ECDSA and requires the signer to be in the validator set.
- [updateValidators](https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code) lets the owner add or remove validators; the set is empty.

## Reviewer notes

### Mechanism

withdraw (lines 122-124) runs the checkSigner modifier (lines 38-43): it hashes the recipient, the caller, this contract, the amount and the caller's nonce, recovers the signer with OpenZeppelin ECDSA and requires validators.contains(signer). It then calls transfer on the refund contract at refundAddress (lines 102-105), which pays out. updateValidators (lines 164-166, onlyOwner) adds or removes validators. At the block the validator set is empty, so every withdrawal reverts with PaymentGateway: !verify; the owner is an account without code that has sent 49 transactions, so it can add validators and reopen the path. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: checkSigner has none (lines 38-43).
- Ruled out: a closed path: the empty validator set can be refilled by the live owner through updateValidators.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: a proxy or copies: the tool read no proxy slots and the dossier lists no copies.
- Ruled out: value: the contract holds no ETH and no priced tokens; the refund contract holds no ETH and no LWC, the whitelisted token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
