---
id: oppresale-1d2f1783-rotate-signer-before-migrating
format: 2
title: OP Pass presale stops selling if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once the signer's account takes real code; the owner, a live key, can name a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  name: OPPresale
  code: verified
  code_url: https://etherscan.io/address/0x1d2f1783d19f2c08ee308fc3b852226416b9cf85#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigner before the signer key's account takes real code.
evidence_level: source
checks:
- id: notice
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  lines:
  - 12
  - 13
  has: '@notice OP Pass presale using signature for whitelist verification'
  says: the source calls it the OP Pass presale, by op.xyz, with a signature for whitelist checks
  for:
  - what
- id: recover
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  line: 165
  has: address signer = hash.recover(signature);
  says: purchase recovers the EIP-712 purchase signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  line: 167
  has: if (signer != authorizedSigner) revert InvalidSignature();
  says: purchase reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: record
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  lines:
  - 169
  - 173
  has: purchases[buyer] += quantity;
  says: only after the signature check does purchase record the buyer's purchase and the amount sold
  for:
  - what
- id: zero
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: OpenZeppelin's tryRecover turns a zero recovery into an InvalidSignature error
  for:
  - justification
  - what
- id: throw
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error
  for:
  - justification
  - what
- id: setter
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  lines:
  - 236
  - 240
  has: function setAuthorizedSigner(address _authorizedSigner) external onlyOwner {
  says: setAuthorizedSigner stores any non-zero new signer, owner only
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 63
  - 67
  has: if (owner() != _msgSender()) {
  says: owner-only functions revert for any caller but the owner
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  fn: owner()(address)
  is: '0xcBBcF3E52F6E80a4C1E7ce280191ba1bb0c6B036'
  says: the owner is 0xcbbcf3e5
  for:
  - action
  - justification
- id: owner-code
  code: '0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036'
  is: empty
  says: 'the owner account has no code: a plain key'
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036'
  is: 51
  says: the owner has sent 51 transactions by block 26,438,999
  for:
  - justification
- id: owner-nonce-deploy
  nonce: '0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036'
  is: 12
  at: 23437029
  says: the owner had sent 12 at the deployment block, so 39 since
  for:
  - notes
- id: signer
  call: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  fn: authorizedSigner()(address)
  is: '0xBE1BCca8f56d019fC3EF6c4e7cCcfAdD41fa493f'
  says: the stored signer is 0xbe1bcca8
  for:
  - action
  - what
- id: signer-slot
  storage: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  slot: '0xb'
  is: '0x000000000000000000000000be1bcca8f56d019fc3ef6c4e7cccfadd41fa493f'
  says: storage slot 11 holds the signer
  for:
  - notes
- id: signer-code
  code: '0xbe1bcca8f56d019fc3ef6c4e7cccfadd41fa493f'
  is: empty
  says: the signer account has no code today
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  fn: paused()(bool)
  is: 'false'
  says: the presale is not paused
  for:
  - what
- id: whennotpaused
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  line: 129
  has: ) external payable nonReentrant whenNotPaused {
  says: purchase runs only while not paused
  for:
  - what
- id: sold
  call: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  fn: totalSold()(uint256)
  is: '0'
  says: no unit has been sold
  for:
  - what
- id: sold-only
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  line: 171
  has: totalSold += quantity;
  says: the amount sold grows with every purchase
  for:
  - what
- id: nonzero
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  line: 133
  has: if (quantity == 0) revert ZeroQuantity();
  says: a purchase of zero units reverts, so any purchase would raise the amount sold
  for:
  - what
- id: before
  code: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  is: empty
  at: 23437028
  says: no code at block 23,437,028
  for:
  - what
- id: deployed
  code: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  is: contract
  at: 23437029
  says: the contract exists from block 23,437,029
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: withdraw
  source: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  file: src/OPPresale.sol
  lines:
  - 292
  - 300
  has: '(bool success, ) = payable(owner()).call{value: balance}("");'
  says: payments the contract holds go to the owner
  for:
  - notes
- id: sim-ok
  call: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  data: '0xda8071a800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000414c1ffd376479378da22840ca02702d97eaa9340cc285daee79b94ce7d1181dda0f29beb832e7b31aec701a36413efa639d54013103f7606481be6e2e8f2be50b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with a test key installed as signer and the price set to zero, a purchase it signed goes through
  for:
  - what
- id: sim-code-today
  call: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  data: '0xda8071a800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000414c1ffd376479378da22840ca02702d97eaa9340cc285daee79b94ce7d1181dda0f29beb832e7b31aec701a36413efa639d54013103f7606481be6e2e8f2be50b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x00'
  is: 0x
  says: today the same purchase still goes through when the test signer's account has code
  for:
  - notes
- id: sim-wrong
  call: '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85'
  data: '0xda8071a800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000414c1ffd376479378da22840ca02702d97eaa9340cc285daee79b94ce7d1181dda0f29beb832e7b31aec701a36413efa639d54013103f7606481be6e2e8f2be50b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0x1d2f1783d19f2c08ee308fc3b852226416b9cf85':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: with the real signer kept, the test key's signature reverts with InvalidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1d2f1783, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OPPresale 0x1d2f1783 (op.xyz OP Pass presale, deployed block 23,437,029). purchase recovers an
    EIP-712 Purchase(quantity,recipient,nonce) signature with OZ 5.1 ECDSA.recover and reverts unless it equals
    authorizedSigner 0xbe1bcca8 (no code). A zero recovery reverts with ECDSAInvalidSignature, so the presale stops
    if the signer''s account takes real code; there is no ERC-1271 path. Owner 0xcbbcf3e5, an EOA with 51 sent transactions
    (12 at the deployment block), can replace the signer with setAuthorizedSigner. At block 26,438,999 it is not
    paused, totalSold is 0 and it holds no ETH. Live. INFORMATIONAL migration notice, PQ-17 rotate-signer-before-migrating,
    impact liveness, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified purchase guards and ECDSA checks, pinned-block reads and simulations support the open presale and owner-controlled signer rotation; no alternate purchase path or duplicate was found."
  claims: "7dc0db391953badc604204a684b26acaa7d669f2cb6ca57b45f47d997c644851"
related: []
---

## What happens

This OP Pass presale records a purchase only with a signature from one stored signer, checked by ECDSA. It is open, with no sale since its deployment in block 23,437,029. If the signer's account takes real code, every purchase reverts; an EIP-7702 delegation keeps working.

## Evidence

- [purchase](https://etherscan.io/address/0x1d2f1783d19f2c08ee308fc3b852226416b9cf85#code) reverts unless ECDSA recovers the stored signer; the owner can replace it with setAuthorizedSigner.

## Reviewer notes

### Mechanism

purchase (lines 124-174) checks the recipient, a non-zero quantity, an unused nonce, the buyer's cap and the exact payment, then hashes Purchase(quantity, recipient, nonce) under EIP-712 and recovers it with OpenZeppelin 5.1 ECDSA.recover (line 165). It reverts with InvalidSignature unless the result equals authorizedSigner (line 167); only then does it mark the nonce, add to purchases and totalSold and emit PresalePurchase. Under EIP-8151, ecrecover returns zero for a signer whose account has real code; tryRecover maps a zero result to InvalidSignature (ECDSA lines 148-151) and recover reverts (lines 169-173), so no purchase passes. setAuthorizedSigner (lines 236-240), owner only, stores a new non-zero signer. At block 26,438,999 the owner 0xcbbcf3e5 and the signer 0xbe1bcca8 have no code; the owner has sent 39 transactions since the deployment block. The presale is not paused, totalSold is 0 and the contract holds no ETH. Simulated at the block with a test key written to slot 11 and the price slot zeroed: its signed purchase passes, also with code at the test key (no EIP-8151 today); with the real signer kept, the test signature reverts with InvalidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: purchase compares the ECDSA result with the stored signer and never calls the signer (lines 164-167).
- Ruled out: a direct path for the same act: no other function records a purchase; the owner functions set the cap, price, signer, custom caps and the pause (lines 210-287).
- Ruled out: an unset or already-migrated key: the signer is 0xbe1bcca8, an account with no code (signer, signer-code).
- Ruled out: a dead owner: the owner has no code and has sent transactions since the deployment block (owner-code, owner-nonce, owner-nonce-deploy).
- Ruled out: a closed sale: the presale is not paused and has no end time or supply cap in the code (paused, lines 15-34).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
