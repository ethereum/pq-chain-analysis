---
id: deusdminting-6c5ffeb3-rotate-signer-before-migrating
format: 2
title: Mint and redeem orders stop counting for signers that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a benefactor or its delegate moves to real code; the benefactor can then appoint another
  delegate.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab'
  name: deUSDMinting
  code: verified
  code_url: https://etherscan.io/address/0xec2ef4a7c174a511e337e6dca07e110d92689b9d#code
  proxy_of: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  copies: 2
  family: 1ec18297923979a9015d4dddef4b48e5
  upgradeable: 'yes'
  admin: '0x00000000f51340906f767c6999fe512b1275955c'
value:
  usd: 515
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell benefactors whose accounts take real code to sign through a key account they appoint with setDelegatedSigner.
evidence_level: source
checks:
- id: recover
  source: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  file: src/deUSDMinting.sol
  line: 395
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: verifyOrder recovers the order's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  file: src/deUSDMinting.sol
  line: 397
  has: '!(signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED)'
  says: the signer must be the benefactor or a delegate it appointed and that accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-delegate
  source: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  file: src/deUSDMinting.sol
  lines:
  - 278
  - 280
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: a benefactor appoints a delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: confirm-delegate
  source: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  file: src/deUSDMinting.sol
  lines:
  - 284
  - 289
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the delegate confirms its appointment
  for:
  - action
  - evidence-2
  - justification
- id: mint-role
  source: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  file: src/deUSDMinting.sol
  lines:
  - 179
  - 186
  has: onlyRole(MINTER_ROLE)
  says: mint is submitted by the minter role and checks the order's signature
  for:
  - what
- id: redeem-role
  source: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  file: src/deUSDMinting.sol
  lines:
  - 238
  - 245
  has: onlyRole(REDEEMER_ROLE)
  says: redeem is submitted by the redeemer role and checks the order's signature
  for:
  - what
- id: redeem-pays
  source: '0xec2ef4a7c174a511e337e6dca07e110d92689b9d'
  file: src/deUSDMinting.sol
  lines:
  - 249
  - 250
  has: deusd.burnFrom(order.benefactor, order.deUSD_amount);
  says: redeem burns the benefactor's deUSD and pays collateral to the beneficiary
  for:
  - what
- id: tx
  tx: '0xe3322e05773861b26d9d45427136d40b6c07bfa0e7d9d4f5e95edfb91921dda9'
  to: '0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab'
  ok: true
  says: a redeem order with benefactor 0x1ed9…cd1f succeeded at block 20,243,878
  for:
  - evidence-3
- id: minter
  call: '0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x78a2eec2fd075974f608540115fbcb50c3aa21a0'
  is: true
  says: the operator account still holds the minter role
  for:
  - notes
- id: redeemer
  call: '0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  - '0x78a2eec2fd075974f608540115fbcb50c3aa21a0'
  is: true
  says: the operator account still holds the redeemer role
  for:
  - notes
- id: max-mint
  call: '0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab'
  fn: maxMintPerBlock()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: minting is not disabled
  for:
  - notes
- id: max-redeem
  call: '0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab'
  fn: maxRedeemPerBlock()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: redeeming is not disabled
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c5ffeb3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: deUSDMinting proxy: mint and redeem run on orders whose ECDSA signer is the benefactor or a delegate
    it appointed (setDelegatedSigner, no role needed); no ERC-1271. A migrating signer stops counting and the benefactor
    appoints another. PQ-17, INFORMATIONAL (re-rated from LOW). The old claim''s grantRole/removeMinterRole check
    callers, not signatures. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder (deUSDMinting.sol:395-397) accepts only ECDSA from the benefactor or an ACCEPTED delegate; setDelegatedSigner/confirm/remove (278-296) are direct calls; roles and caps open at the block"
  claims: "7312ea05ebb53aeb2ab59d2eaaf3d0188ed86a3cfe6480fd9769bf783aca1681"
related: []
---

## What happens

This contract mints and redeems a deUSD token on orders its minter and redeemer roles submit. An order counts only if ECDSA recovers its benefactor or a delegate the benefactor appointed. A benefactor or delegate whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab#code) recovers the order's signer with ECDSA and accepts only the benefactor or its accepted delegate.
- A benefactor appoints a delegate with [setDelegatedSigner](https://etherscan.io/address/0x6c5ffeb3507055afc2461394c1ae8c1fe2d870ab#code), which the delegate confirms.
- A [redeem order](https://etherscan.io/tx/0xe3322e05773861b26d9d45427136d40b6c07bfa0e7d9d4f5e95edfb91921dda9) signed by its benefactor went through this contract.

## Reviewer notes

### Mechanism

mint, mintWETH and redeem (deUSDMinting.sol lines 179-259) are restricted to MINTER_ROLE or REDEEMER_ROLE and call verifyOrder (lines 389-405), which recovers the EIP-712 order hash with OpenZeppelin ECDSA.recover (line 395) and requires the signer to be order.benefactor or a delegate whose delegatedSigner status for that benefactor is ACCEPTED (line 397). There is no ERC-1271 path. A benefactor sets a delegate with setDelegatedSigner (line 278, a direct call from the benefactor), the delegate confirms with confirmDelegatedSigner (line 284), and the benefactor revokes it with removeDelegatedSigner (line 293). So a benefactor whose account takes real code can still act through a key-account delegate, and a delegate that takes real code can be replaced by its benefactor. At the block the minter 0x78a2…21a0 holds both MINTER_ROLE and REDEEMER_ROLE, and maxMintPerBlock and maxRedeemPerBlock are both the maximum uint256, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path: users cannot call mint or redeem themselves; both need an operator role (lines 182, 241).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all available gas (ECDSA.sol line 142).
- Ruled out: a rechecked signature: the order is checked in the same call that settles it, so no other party holds it beforehand.
- Ruled out: the other address with this code is the implementation 0xec2e…9b9d, whose constructor disables initializers (line 117); this proxy is the address in use.
- Ruled out: the earlier note's role setters (grantRole, removeMinterRole, removeCollateralManagerRole) gate callers by msg.sender, not signatures; they are not what this notice is about.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
