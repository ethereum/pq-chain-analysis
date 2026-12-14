---
id: deusdminting-69088d25-rotate-signer-before-migrating
format: 2
title: deUSD mint and redeem orders stop counting for signers with real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an order's signer moves to real code; the benefactor can then appoint another delegate
  itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  name: deUSDMinting
  code: verified
  code_url: https://etherscan.io/address/0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e#code
  proxy_of: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  copies: 2
  family: b8047750f6984c16e6f713e369f56eaa
  upgradeable: 'yes'
  admin: '0xd7cdbde6c9da34fcb2917390b491193b54c24f24'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell benefactors to appoint a delegate key with setDelegatedSigner before their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  file: src/deUSDMinting.sol
  line: 407
  has: address signer = ECDSA.recover(taker_order_hash, signature.signature_bytes);
  says: verifyOrder recovers the order's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  file: src/deUSDMinting.sol
  line: 409
  has: '!(signer == order.benefactor || delegatedSigner[signer][order.benefactor] == DelegatedSignerStatus.ACCEPTED)'
  says: the signer must be the benefactor or a delegate it appointed that accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-delegate
  source: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  file: src/deUSDMinting.sol
  lines:
  - 290
  - 292
  has: delegatedSigner[_delegateTo][msg.sender] = DelegatedSignerStatus.PENDING;
  says: setDelegatedSigner, with no role check, records a pending delegate for the caller
  for:
  - action
  - evidence-2
  - justification
- id: confirm-delegate
  source: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  file: src/deUSDMinting.sol
  lines:
  - 296
  - 301
  has: delegatedSigner[msg.sender][_delegatedBy] = DelegatedSignerStatus.ACCEPTED;
  says: the delegate confirms a pending appointment
  for:
  - action
  - evidence-2
- id: set-delegate-runs
  call: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  data: '0x538636130000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1bb3c7f27a9170194dcc6b143c0fbc4ad162f123'
  is: ''
  says: a call to setDelegatedSigner from a benefactor account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: mint-role
  source: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  file: src/deUSDMinting.sol
  lines:
  - 183
  - 190
  has: onlyRole(MINTER_ROLE)
  says: mint is limited to the minter role and calls verifyOrder
  for:
  - what
- id: redeem-role
  source: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  file: src/deUSDMinting.sol
  lines:
  - 250
  - 257
  has: onlyRole(REDEEMER_ROLE)
  says: redeem is limited to the redeemer role and calls verifyOrder
  for:
  - what
- id: deusd-minter
  call: '0x15700b564ca08d9439c58ca5053166e8317aa138'
  fn: minter()(address)
  is: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  says: deUSD's minter() returns this address
  for:
  - what
- id: no-1271
  selector: '0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's runtime code has no isValidSignature selector
  for:
  - what
- id: minter
  call: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x8331b88d0e81bba825b24a94083dc54dbffddb35'
  is: true
  says: 0x8331b88d0e81bba825b24a94083dc54dbffddb35 holds MINTER_ROLE
  for:
  - what
- id: redeemer
  call: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  - '0x8331b88d0e81bba825b24a94083dc54dbffddb35'
  is: true
  says: 0x8331b88d0e81bba825b24a94083dc54dbffddb35 holds REDEEMER_ROLE
  for:
  - notes
- id: max-mint
  call: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  fn: maxMintPerBlock()(uint256)
  is: '5000000000000000000000000'
  says: maxMintPerBlock is 5,000,000 deUSD, not 0
  for:
  - what
- id: max-redeem
  call: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  fn: maxRedeemPerBlock()(uint256)
  is: '520000000000000000000000'
  says: maxRedeemPerBlock is 520,000 deUSD, not 0
  for:
  - what
- id: last-tx
  tx: '0xfafcf5afe2098decf53d868aa60b0c308bffc70fa8e65088c4ca9ad53f974874'
  to: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  ok: true
  says: this transaction to the address succeeded
  for:
  - evidence-3
- id: last-mint
  logs: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  topic: '0xf114ca9eb82947af39f957fa726280fd3d5d81c3d7635a4aeb5c302962856eba'
  from: 23749110
  to: 23751109
  count: 1
  has: 0000000000000000000000001bb3c7f27a9170194dcc6b143c0fbc4ad162f123
  says: one Mint event, for benefactor 0x1bb3c7f27a9170194dcc6b143c0fbc4ad162f123, at block 23,751,109 (2025-11-08)
  for:
  - evidence-3
- id: no-recent
  logs: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  topic: '0xf114ca9eb82947af39f957fa726280fd3d5d81c3d7635a4aeb5c302962856eba'
  from: 26436999
  to: 26438999
  count: 0
  says: no Mint event in the 2,000 blocks to the pinned block
  for:
  - notes
- id: no-recent-redeem
  logs: '0x69088d25a635d22dcbe7c4a5c7707b9cc64bd114'
  topic: '0x18fd144d7dbcbaa6f00fd47a84adc7dc3cc64a326ffa2dc7691a25e3837dba03'
  from: 26436999
  to: 26438999
  count: 0
  says: no Redeem event in the 2,000 blocks to the pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69088d25, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4: ''no call in 90 days'' and ''last mint Nov 2025'' rest on 2,000-block windows; the minter
    sent a transaction after the Nov 2025 mint (nonce 7030 then 7032 at the block); drop or back the dormancy and
    the ''last'' claim; evidence-3: nothing shows the Nov 2025 mint order was the last; say only that it succeeded
    on 2025-11-08 unless a read covers the later blocks (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): deUSD minting orders need the benefactor''s or its delegate''s ECDSA key;
    the benefactor can replace the delegate with setDelegatedSigner. Refuter''s objections (dormancy and last-use
    wording) were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4fdc571ada4430fc4cd59c17fdbea19eb855af373e234152ac83451a9713a021"
related: []
---

## What happens

deUSD's minter mints and redeems on orders its operators submit. Each order needs one ECDSA key: its benefactor or a delegate it appointed. That key stops counting once its account has real code; a 7702 delegation still works. Open, but its activity count shows 0 calls in the 90 days to the block.

## Evidence

- [verifyOrder](https://etherscan.io/address/0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e#code) recovers the order's signer with ECDSA and accepts only the benefactor or its accepted delegate.
- A benefactor appoints a delegate by a direct call to [setDelegatedSigner](https://etherscan.io/address/0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e#code); the delegate confirms it.
- A [mint order](https://etherscan.io/tx/0xfafcf5afe2098decf53d868aa60b0c308bffc70fa8e65088c4ca9ad53f974874) went through on 2025-11-08.

## Reviewer notes

### Mechanism

mint, mintWETH and redeem (deUSDMinting.sol lines 183-271) are restricted to MINTER_ROLE or REDEEMER_ROLE and call verifyOrder (lines 401-417), which recovers the EIP-712 order hash with OpenZeppelin ECDSA.recover (line 407) and requires the signer to be order.benefactor or an address whose delegatedSigner status for that benefactor is ACCEPTED (line 409). So each order rests on one key. There is no ERC-1271 path: the implementation 0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e has no isValidSignature selector, so no contract can rely on such an answer from here. A benefactor appoints a delegate with setDelegatedSigner (line 290, a direct call with no role), the delegate confirms with confirmDelegatedSigner (lines 296-301), and the benefactor revokes with removeDelegatedSigner (line 305). A benefactor whose account takes real code keeps acting through a delegate key, and replaces a delegate that takes real code. At the block the minter 0x8331b88d0e81bba825b24a94083dc54dbffddb35 (an account without code) holds MINTER_ROLE and REDEEMER_ROLE, maxMintPerBlock is 5,000,000 deUSD and maxRedeemPerBlock 520,000 deUSD, and deUSD 0x15700b564ca08d9439c58ca5053166e8317aa138 names this proxy its minter. The last Mint event is at block 23,751,109 (2025-11-08); none in the 2,000 blocks to the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path: users cannot call mint or redeem themselves; both need an operator role (lines 186, 253).
- Ruled out: a rechecked signature: the order is checked in the same call that settles it, so no other party holds and acts on it beforehand.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover through Solidity's built-in, forwarding all gas.
- Ruled out: an unset key: the signer is named per order (the benefactor); an invalid signature makes ECDSA.recover revert instead of returning the zero address.
- Ruled out: an unused address: the other address with this code is the implementation 0xd8a61ab0667fe768d7154ffc8c53a47a933c4f1e, whose constructor disables initializers (line 121); this proxy is the deUSD minter in use.
- Ruled out: the earlier note's role functions (grantRole, removeMinterRole, removeCollateralManagerRole) gate callers by msg.sender, not signatures; the admin 0xd7cdbde6c9da34fcb2917390b491193b54c24f24 grants them, and they are not what this notice is about.
- Ruled out: a closed path: the gatekeeper's disableMintRedeem would set both caps to 0, but both are non-zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
