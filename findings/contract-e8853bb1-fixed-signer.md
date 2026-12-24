---
id: contract-e8853bb1-fixed-signer
format: 2
title: Signed payments stop for good if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose the signed mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8853bb194c766075d6e4ad2ead655528413d081'
  code: bytecode
  code_url: https://etherscan.io/address/0xe8853bb194c766075d6e4ad2ead655528413d081#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9854cec92898fc11c9723642213daf230b5972d9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer.
evidence_level: bytecode
checks:
- id: fn
  selector: '0xe8853bb194c766075d6e4ad2ead655528413d081'
  fn: signedMint(address,bytes32,bytes32,uint256,uint256,bytes)
  says: the contract has the signed mint function
  for:
  - what
- id: signer-const
  bytecode: '0xe8853bb194c766075d6e4ad2ead655528413d081'
  has: 16732c1c452924c085566d764e3186a886a7eaa2322903
  says: the recovered address is masked and compared with the constant 0x2c1c452924c085566d764e3186a886a7eaa23229
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xe8853bb194c766075d6e4ad2ead655528413d081'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - justification
  - what
- id: bad-sig
  bytecode: '0xe8853bb194c766075d6e4ad2ead655528413d081'
  has: 7f5cd5d233
  says: a mismatch reverts with BadSignature()
  for:
  - evidence-1
- id: live
  call: '0xe8853bb194c766075d6e4ad2ead655528413d081'
  data: '0xd33ad432000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: 'with a future deadline and a matching payment, a call reaches signature recovery: no pause stops the path'
  for:
  - justification
  - notes
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8853bb194c766075d6e4ad2ead655528413d081'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: signer-code
  code: '0x2c1c452924c085566d764e3186a886a7eaa23229'
  is: empty
  says: the signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x2c1c452924c085566d764e3186a886a7eaa23229'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: withdraw
  selector: '0xe8853bb194c766075d6e4ad2ead655528413d081'
  fn: withdraw(address)
  says: the contract has a withdraw function
  for:
  - what
- id: "who-sends"
  call: "0xe8853bb194c766075d6e4ad2ead655528413d081"
  data: "0xd33ad432000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "ECDSA: invalid signature"
  says: "any account can send signedMint: a stranger's call reaches the signature check"
  from: "0x00000000000000000000000000000000000000aa"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e8853bb1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-1: signedMint mints and records nothing; after the signer check it returns empty.
    The card should say it accepts a signer-approved payment of the stated price, which only the owner can withdraw.;
    wrong-code: the card describes a mint that this code does not perform; action: left empty. It should say the
    team keeps 0x2c1c…3229 an EOA or EIP-7702 account, or deploys a new contract with another signer. (the card
    was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract whose signedMint takes a payment (msg.value) only with an EIP-712 voucher
    whose ecrecover result (all gas forwarded) equals a PUSH20 constant 0x2c1c…3229; on a match it only keeps the
    ETH, which the owner can withdraw; no setter, no proxy, no ERC-1271. Re-rated MEDIUM -> INFORMATIONAL PQ-17
    (migration notice: the signer must move its account to code; holds nothing). Candidate: who holds the signer
    key and whether anyone still pays. Reader corrections from the refuter: title and what-1 now describe a signed
    payment, not a mint (withdraw selector check added); action added (keep the signer''s account plain or redeploy
    with a new signer).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the recovered address with constant 0x2c1c\u20263229, no selector writes a signer, not upgradeable; live call reaches recovery; signer has no code, nonce 0"
  claims: "021b10498933ef489ecc51fa9f71b945fba4fb1a8de48f73cf00ce0dec0d390b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payers hold the key's signature and lose the signed mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "66cb32661cab3fa8477523e08645a663f689b854ec0bc5c04cb2b5f46a08e629"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: the buyer sends the signed mint, the signer is fixed and no direct call replaces it, so the refused buyer can't make the key vouch: third-party. The who-sends check passes."
  claims: "cef0a959eef1cd9b100acc572eec530c68ebab51f4818527ae143601235985c8"
related: []
---

## What happens

signedMint takes a payment only with a voucher signed by one address fixed in the code; the owner can withdraw it. If that signer's account takes real code, every voucher is refused. Payers cannot make it vouch. It holds no ETH; the signer has no code and sent no transaction.

## Evidence

- The [runtime code](https://etherscan.io/address/0xe8853bb194c766075d6e4ad2ead655528413d081#code) compares the recovered address with the constant 0x2c1c…3229 and reverts otherwise.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. signedMint(address,bytes32,bytes32,uint256,uint256,bytes) (0xd33ad432) checks the payment (msg.value must equal the fifth argument, else InvalidPayment), the deadline (fourth argument, else SignatureExpired), builds an EIP-712 digest, recovers the signer through the precompile with all gas (PUSH1 1, GAS, STATICCALL), and at 0x251 compares it with the constant 0x2c1c452924c085566d764e3186a886a7eaa23229, reverting BadSignature on a mismatch. On a match it returns; the path has no SSTORE and no LOG, so it only keeps the ETH paid. The dispatcher has seven selectors (SIGNED_ACTION_TYPEHASH, actionDigest, signedMint, withdraw, owner, renounceOwnership, transferOwnership); none writes a signer. The only storage writes set the owner. withdraw passes the owner check at 0x515 and sends the whole balance. No DELEGATECALL, no proxy slots: the signer can only change by deploying new code. Amended text: payers send the key's signature and lose the signed mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas to the precompile: the STATICCALL forwards GAS, so the higher recovery cost does not break it.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the code.
- Ruled out: a setter for the signer: none of the seven selectors writes one; the signer is a PUSH20 constant.

### Questions

- Who holds the key of 0x2c1c452924c085566d764e3186a886a7eaa23229, and does anyone still pay through signedMint? Its nonce is 0 and the contract holds no ETH; who called the contract needs transaction history.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: a `who-sends` check added, as the reader of #4932 asked (#4903).
