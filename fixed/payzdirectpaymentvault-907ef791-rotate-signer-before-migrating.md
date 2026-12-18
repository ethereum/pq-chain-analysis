---
id: payzdirectpaymentvault-907ef791-rotate-signer-before-migrating
format: 2
title: Signed payment orders stop if the owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the owner's account takes real code; the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  name: PayzDirectPaymentVault
  project: payz
  code: verified
  code_url: https://etherscan.io/address/0x907ef79185117737f33ab88071994ee0b5d8a3bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x18f4939f0e7b8a39faa0afdb205ceb21fa7060c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Move the signing key to a fresh account with transferOwnership before that account takes real code; a 7702
  delegation can stay.
evidence_level: source
checks:
- id: gateway-code
  code: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  is: contract
  bytes: 3715
  says: 'the address runs 3,715 bytes of its own code: no delegation and no proxy'
  for:
  - notes
- id: contract-line
  source: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  file: PayzDirectPaymentVault.sol
  line: 12
  has: contract PayzDirectPaymentVault is Ownable, Pausable, ReentrancyGuard {
  says: the verified source names the contract PayzDirectPaymentVault
  for:
  - name
- id: domain-name
  source: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  file: PayzDirectPaymentVault.sol
  line: 63
  has: keccak256("payz Direct Payments"), keccak256("1"), block.chainid, address(this)
  says: 'the signing domain names the team: payz Direct Payments'
  for:
  - project
- id: order-hash
  source: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  file: PayzDirectPaymentVault.sol
  lines:
  - 44
  - 46
  has: bytes32 structHash = keccak256(abi.encode( PAYMENT_TYPEHASH, paymentId, msg.sender, token, minimumAmount,
    deadline ));
  says: the signed message binds the order id, the paying caller, the token, the minimum amount and the deadline
  for:
  - evidence-1
- id: pay-compares
  source: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  file: PayzDirectPaymentVault.sol
  line: 48
  has: if (ECDSA.recover(digest, authorization) != owner()) revert InvalidPayment();
  says: the recovered address must equal the stored owner or the payment reverts
  for:
  - evidence-1
  - what
- id: pay-moves
  source: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  file: PayzDirectPaymentVault.sol
  line: 51
  has: asset.safeTransferFrom(msg.sender, address(this), amount);
  says: the payer's tokens move to this contract inside the same call that checks the signature
  for:
  - what
- id: rotate
  source: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  file: Ownable.sol
  line: 84
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner installs a new key with transferOwnership, a call open only to the owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  fn: owner()(address)
  is: '0x18f4939f0e7b8a39faa0afdb205ceb21fa7060c5'
  says: the key the code compares signatures with is the stored owner 0x18f4939f...60c5
  for:
  - what
- id: running
  call: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - notes
- id: paid-tx
  tx: '0x123eef81b20d16159a548577b5ed26c0ffd3ce541a5c3f4e3de9f6ec40ba1bb9'
  to: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  ok: true
  says: a real signed payment order was submitted to the contract and succeeded
  for:
  - evidence-2
  - what
- id: paid-record
  call: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  fn: payments(bytes32)(address,address,uint256)
  args:
  - '0x4f684ea5551cc91b1a92ff766c10e7d51b2068f117c3a142b3fd1cf6c02f064d'
  is:
  - '0x4e67db19044549ff420860834c91b45bad298722'
  - '0xefd38b7c028a9a2df35cee9ac1630972db825955'
  - 1855000000000000000000
  says: the paid order is recorded with its token, the paying caller and the amount
  for:
  - evidence-2
  - what
- id: sig-ok
  call: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  data: '0x91de966a4f684ea5551cc91b1a92ff766c10e7d51b2068f117c3a142b3fd1cf6c02f064d0000000000000000000000004e67db19044549ff420860834c91b45bad2987220000000000000000000000000000000000000000000000648f4bdfc9ed9c00000000000000000000000000000000000000000000000000648f4bdfc9ed9c0000000000000000000000000000000000000000000000000000000000006aca985b00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000414463f5e3724c6ae52983c9e1d1005753146980a4c1fa875bf2146970c7d84dfd3ac209d1437b44fe18ac801b91190bd5093a7b9a9e84ccaf3a93bb9ff51849e01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xefd38b7c028a9a2df35cee9ac1630972db825955'
  at: 26157076
  is: 0x
  says: one block before the real transaction, the same order with the owner's signature passes every check
  for:
  - notes
- id: sig-gate
  call: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  data: '0x91de966a4f684ea5551cc91b1a92ff766c10e7d51b2068f117c3a142b3fd1cf6c02f064d0000000000000000000000004e67db19044549ff420860834c91b45bad2987220000000000000000000000000000000000000000000000648f4bdfc9ed9c00000000000000000000000000000000000000000000000000648f4bdfc9ed9c0000000000000000000000000000000000000000000000000000000000006aca985b00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000414563f5e3724c6ae52983c9e1d1005753146980a4c1fa875bf2146970c7d84dfd3ac209d1437b44fe18ac801b91190bd5093a7b9a9e84ccaf3a93bb9ff51849e01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xefd38b7c028a9a2df35cee9ac1630972db825955'
  at: 26157076
  reverts_with: '0x3c6b4b28'
  says: 'the same order with one signature byte changed reverts InvalidPayment: the gate is on the signature'
  for:
  - what
- id: owner-compared
  call: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  data: '0x91de966a4f684ea5551cc91b1a92ff766c10e7d51b2068f117c3a142b3fd1cf6c02f064d0000000000000000000000004e67db19044549ff420860834c91b45bad2987220000000000000000000000000000000000000000000000648f4bdfc9ed9c00000000000000000000000000000000000000000000000000648f4bdfc9ed9c0000000000000000000000000000000000000000000000000000000000006aca985b00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000414463f5e3724c6ae52983c9e1d1005753146980a4c1fa875bf2146970c7d84dfd3ac209d1437b44fe18ac801b91190bd5093a7b9a9e84ccaf3a93bb9ff51849e01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xefd38b7c028a9a2df35cee9ac1630972db825955'
  at: 26157076
  override:
    '0x907ef79185117737f33ab88071994ee0b5d8a3bb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x3c6b4b28'
  says: 'with the stored owner replaced, the unchanged signed order reverts InvalidPayment: the signature must recover
    slot 0'
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: one precompile recovery in the code, called with all remaining gas and no fixed gas amount
  for:
  - notes
- id: no-1271
  bytecode: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 signature-acceptance selector anywhere in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  has: '0x20c13b0b'
  absent: true
  says: the legacy contract-signature selector is absent too
  for:
  - notes
- id: owner-delegated
  code: '0x18f4939f0e7b8a39faa0afdb205ceb21fa7060c5'
  is: delegation
  target: '0x69007702764179f14f51cdce752f4f775d74e139'
  says: the owner's account holds an EIP-7702 delegation today, which the change still recovers
  for:
  - action
  - what
- id: withdraw-tx
  tx: '0xd0e413776a0febb26afe77343d8afd860887c18fedfe4b02e9167bf55fb7dc95'
  to: '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  ok: true
  says: the owner moved tokens out by direct call, without any signature
  for:
  - evidence-3
- id: emptied
  call: '0x4e67db19044549ff420860834c91b45bad298722'
  fn: balanceOf(address)(uint256)
  args:
  - '0x907ef79185117737f33ab88071994ee0b5d8a3bb'
  is: 0
  says: 'the paid token''s balance at the gateway is zero at the block: the withdrawal took it'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-907ef791, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PayzDirectPaymentVault (verified source, now matching on Sourcify where the dossier cached unverified):
    ERC-20 payments enter only through pay(), whose EIP-712 order must recover to the stored owner key (line 48,
    ECDSA.recover vs owner()), pinned by on-chain simulations — the real signed order succeeded on 2026-10-09 and
    one flipped signature byte reverts InvalidPayment, while an owner-slot override rules out any fixed comparison
    value. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — every payment reverts once the owner''s account
    takes real code, until the holder rotates via transferOwnership; an EIP-7702 delegation (which the owner currently
    holds, 23 bytes) keeps working, and renounceOwnership would close the path for good. The direct owner withdraw
    path is unaffected. The project name payz comes from the contract''s own domain string (line 63). /bin/bash
    held at the block (the owner withdrew the paid token); no replay for this family in the dossier, so the card
    rests on code and simulations. Author and refuter agree; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: pay reverts unless ECDSA.recover equals the stored slot-0 owner (line 48); no 1271 or direct pay-in path; owner can rotate via transferOwnership; payment tx and record confirmed."
  claims: "fc137f9cc5a2d0aacd91f2182b7f817784e8744e3a4da7eb9069b9fadcc8e40c"
related: []
---

## What happens

The owner signs payment orders and a payer submits one, paying tokens to this contract in that call. Each signature must recover the stored owner, which transferOwnership can replace. If that account takes real code, signatures stop recovering and orders stop until the key is replaced.

## Evidence

- The [verified code](https://etherscan.io/address/0x907ef79185117737f33ab88071994ee0b5d8a3bb#code) recovers each payment signature and takes the answer only when it is the stored owner.
- A [payer](https://etherscan.io/tx/0x123eef81b20d16159a548577b5ed26c0ffd3ce541a5c3f4e3de9f6ec40ba1bb9) executed a signed order on 2026-10-09; the order id now records its token, payer and amount.
- The [owner](https://etherscan.io/tx/0xd0e413776a0febb26afe77343d8afd860887c18fedfe4b02e9167bf55fb7dc95) withdrew the paid tokens by direct call, without a signature.

## Reviewer notes

### Mechanism

pay (PayzDirectPaymentVault.sol lines 37-56) rejects a recorded order id (AlreadyPaid, line 41) and an empty order, an unaccepted token, an amount under the minimum, or a past deadline (lines 42-43). It hashes abi.encode(PAYMENT_TYPEHASH, paymentId, msg.sender, token, minimumAmount, deadline) (lines 44-46) inside the standard EIP-712 domain (lines 60-65: name "payz Direct Payments", version "1", the chain id, this address) and calls ECDSA.recover(digest, authorization); the answer must equal owner() (line 48) or the call reverts InvalidPayment. The 65-byte recover path has no contract-signature (ERC-1271) branch. The caller's tokens then move in with safeTransferFrom (line 51), the received balance must cover the minimum (line 53), and the payment is recorded with the amount actually received (lines 54-55). withdraw (lines 69-73) moves tokens out and needs only the owner as msg.sender. The owner sits in slot 0 (packed with the paused flag) and is replaced by Ownable's transferOwnership (Ownable.sol line 84) or renounceOwnership (line 76), both onlyOwner; after renouncing, no one can set a new owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed recovery gas amount: the precompile call behind ECDSA.recover forwards all remaining gas and no gas constant sits beside it, so the price change alone fails nothing.
- Ruled out: An ERC-1271 path for signers with code: the 65-byte recover has no contract-signature branch, and neither the final nor the legacy signature-acceptance selector appears in the code.
- Ruled out: A direct way for the owner to take a payment without signing: the contract exposes only pay and withdraw for tokens, and withdraw moves tokens out, not in.
- Ruled out: A replay of this code's transactions under the change: the dossier lists no replay for this family, so the notice rests on the code and the simulations.
- Ruled out: A dormant or proxied contract: the address runs its own 3,715 bytes of code, was called 5 times in the 90 days to the block, and a payment went through on 2026-10-09.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
