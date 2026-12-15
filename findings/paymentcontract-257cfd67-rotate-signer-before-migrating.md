---
id: paymentcontract-257cfd67-rotate-signer-before-migrating
format: 2
title: Payment signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the payment signer's account takes real code; the owner can replace that key before then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  name: PaymentContract
  code: verified
  code_url: https://etherscan.io/address/0x257cfd67721b5f30010f1801e169b921334c8bb0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a1d07b91ee233f9d0dd002555db6fc38ed9d50a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the payment signer with setPaySigner before that account takes real code; the owner can grant itself
  the admin role first.
evidence_level: source
checks:
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for a signer whose account has real code; a 7702 delegation still recovers
  for:
  - what
- id: recover
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  line: 252
  has: return ECDSA.recover(digest, voucher.signature);
  says: each voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compared
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  line: 217
  has: require(paySigner == signer, "Signature invalid or unauthorized");
  says: the recovered address must equal the stored payment signer
  for:
  - evidence-1
  - justification
  - what
- id: pay-voucher
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  lines:
  - 106
  - 110
  has: bytes32 messageHash = validation(voucher);
  says: payment() checks the voucher's signature through validation()
  for:
  - what
- id: buy-voucher
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  lines:
  - 126
  - 130
  has: bytes32 messageHash = validation(voucher);
  says: buyOption() checks the voucher's signature through validation()
  for:
  - what
- id: cancel-voucher
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  lines:
  - 146
  - 148
  has: bytes32 messageHash = validation(voucher);
  says: cancelPayment() checks the voucher's signature through validation()
  for:
  - what
- id: confirm-voucher
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  lines:
  - 171
  - 173
  has: bytes32 messageHash = validation(voucher);
  says: confirmPayment() checks the voucher's signature through validation()
  for:
  - what
- id: no-erc1271
  selector: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function to ask a signer whose account has code
  for:
  - what
- id: signer
  call: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  fn: paySigner()(address)
  is: '0x8604aaeb5495b80a9d248c7656db6ba0c8c64353'
  says: the stored payment signer at the block
  for:
  - evidence-2
  - what
- id: signer-plain
  code: '0x8604aaeb5495b80a9d248c7656db6ba0c8c64353'
  is: empty
  says: the signer is a plain account with no code, so it signs normally today
  for:
  - evidence-2
  - justification
- id: setter
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  lines:
  - 243
  - 247
  has: function setPaySigner(address _addr) external onlyAdmin
  says: setPaySigner replaces the stored key, for an admin only
  for:
  - action
  - justification
  - what
- id: admin-modifier
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: contracts/payment.sol
  lines:
  - 94
  - 97
  has: require(hasRole(ADMIN_ROLE, _msgSender()), 'Caller is not a admin');
  says: the setter needs the admin role
  for:
  - action
- id: owner-default-admin
  call: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7a1d07b91ee233f9d0dd002555db6fc38ed9d50a'
  is: true
  says: the owner holds the default admin role
  for:
  - action
  - justification
  - what
- id: role-admin
  call: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the admin role the setter needs
  for:
  - action
- id: grant
  source: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a holder of a role's admin role grants that role
  for:
  - action
- id: owner
  call: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  fn: owner()(address)
  is: '0x7a1d07b91ee233f9d0dd002555db6fc38ed9d50a'
  says: the owner that holds the default admin role
  for:
  - action
- id: owner-live
  nonce: '0x7a1d07b91ee233f9d0dd002555db6fc38ed9d50a'
  is: 7
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: payment-id
  call: '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  fn: paymentId()(uint256)
  is: 0
  says: no payment has been recorded through the contract
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x257cfd67721b5f30010f1801e169b921334c8bb0'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-257cfd67, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaymentContract releases payment, option-purchase, cancellation and confirmation vouchers only
    on a signature from its one stored paySigner, recovered with ECDSA and compared with the stored address, and
    setPaySigner replaces it. The study filed the row LOW; a notice that breaks only when that key holder moves
    its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part: all four voucher
    calls reach the recovery, the owner is a codeless account that can grant itself the admin role and set a new
    signer, and no counterparty holds a voucher it acted on, so this is not the rated case. No correction to the
    draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: all four voucher calls recover the signer with ECDSA and require the stored paySigner, and the owner can replace that key with setPaySigner."
  claims: "7884b789aaa40cb0c5214f28c5286cef8c3d71108ce6396d59a51f1930bfd330"
related: []
---

## What happens

Every voucher here, for a payment, an option purchase, a cancellation or a confirmation, needs a signature from one stored key, paySigner, recovered with ECDSA. If that account takes real code, its vouchers stop verifying and each voucher call reverts until the key is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x257cfd67721b5f30010f1801e169b921334c8bb0#code) recovers each voucher's signer with ECDSA and requires the stored paySigner.
- The signer is [0x8604aaeb5495b80a9d248c7656db6ba0c8c64353](https://etherscan.io/address/0x8604aaeb5495b80a9d248c7656db6ba0c8c64353), an account with no code, so its signatures recover today.
- No payment has been recorded yet: [paymentId is 0](https://etherscan.io/address/0x257cfd67721b5f30010f1801e169b921334c8bb0#readContract), and the contract holds no ETH.

## Reviewer notes

### Mechanism

validation() (payment.sol, lines 209-223) calls _verify, which builds the EIP-712 digest and returns ECDSA.recover(digest, voucher.signature) (lines 250-253); the recovered address must equal the stored paySigner (line 217). All four voucher functions call validation() before any state change: payment (106-124), buyOption (126-144), cancelPayment (146-169), confirmPayment (171-188). None has an ERC-1271 branch, and the isValidSignature selector is absent from the runtime code. setPaySigner (243-247) writes the key and is onlyAdmin (94-97). getRoleAdmin(ADMIN_ROLE) returns zero, so DEFAULT_ADMIN_ROLE administers ADMIN_ROLE, and the owner holds DEFAULT_ADMIN_ROLE: it can grant ADMIN_ROLE to itself and then call the setter. Under EIP-8151 the precompile returns empty output for an account with real code, so validation() can no longer pass and every voucher call reverts; an EIP-7702 delegation still recovers. The contract's storage matches this source: slot 0 is the owner, slot 1 pendingOwner, slot 4 paySigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: the runtime code has no isValidSignature function and the only recovery is ECDSA.recover, so a signer whose account has real code has no second way in here.
- Ruled out: no direct, unsigned path: all four voucher functions call validation() before any state change, so none of them works without the stored key's signature.
- Ruled out: no closed path: the contract has no pause function, the key is set (0x8604aaeb5495b80a9d248c7656db6ba0c8c64353, an account with no code), and the owner is a live account holding DEFAULT_ADMIN_ROLE, so setPaySigner stays callable.
- Ruled out: nothing breaks with nobody migrating: the contract forwards all gas to the precompile (Solidity's ecrecover), so it fixes no gas amount, and no real transaction of this contract exists to replay (paymentId is 0).
- Ruled out: not another address's code: this address is not a proxy (no DELEGATECALL, no upgrade selector, the EIP-1967 slots are empty) and no other address is listed as running this code, so the card is about this address alone.
- Ruled out: not a signature others already relied on, which would be a rated finding rather than a notice: the signer issues every voucher, including the one that releases a payment, so it can stop the flow by withholding a signature without migrating; migrating adds nothing here, and no payment is in flight at the block.
- Ruled out: what it holds: no ETH and no priced token at the block; the balances of unpriced tokens it may have received were not read (no log access), and nothing in this card rests on them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
