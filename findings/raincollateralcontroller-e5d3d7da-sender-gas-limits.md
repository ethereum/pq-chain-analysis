---
id: raincollateralcontroller-e5d3d7da-sender-gas-limits
format: 2
title: Withdrawals sent with tight gas limits revert once signature checks cost more
status: candidate
severity: LOW
justification: A real withdrawal reverts under the change at the gas limit its sender set; the sender sets that
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  name: RainCollateralController
  code: verified
  code_url: https://etherscan.io/address/0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2749
impact: liveness
action: Re-estimate the gas limit of withdrawAsset and makePayment transactions under EIP-8151 before the fork.
evidence_level: executed
checks:
- id: recover
  source: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  file: contracts/RainCollateralController.sol
  lines:
  - 302
  - 305
  has: digest.recover(_signature) == controllerAdmin,
  says: the recovered address must equal the stored controllerAdmin
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  file: contracts/RainCollateralController.sol
  lines:
  - 199
  - 201
  has: _verifySignature(_collateralProxy, messageHash, _salt, _signature); IRainCollateral(_collateralProxy).withdrawAsset(
  says: withdrawAsset checks the signature, then withdraws from the collateral contract
  for:
  - action
  - evidence-1
  - what
- id: coladmin
  source: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  file: contracts/RainCollateralController.sol
  lines:
  - 132
  - 137
  has: IRainCollateral(_collateralProxy).isAdmin(address(msg.sender)),
  says: the caller must be an admin of the collateral contract
  for:
  - what
- id: pay
  source: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  file: contracts/RainCollateralController.sol
  line: 244
  has: _verifySignature(_collateralProxy, messageHash, _salt, _signature);
  says: makePayment runs the same signature check
  for:
  - action
- id: ecr
  source: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, with no fixed gas amount
  for:
  - notes
- id: admin
  call: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  fn: controllerAdmin()(address)
  is: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  says: the controller admin whose signature is checked
  for:
  - what
- id: signercode
  code: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  is: empty
  says: the controller admin is an account with no code
  for:
  - what
- id: isadm
  call: '0xab2ebed2be0ab2c4491e9be07f348e1d2160d3a0'
  fn: isAdmin(address)(bool)
  args:
  - '0x64b1dfde766cd7c36ea45543a875f5433c0c7526'
  is: true
  says: the sender of the replayed withdrawal is an admin of the collateral contract it withdrew from
  for:
  - notes
- id: txok
  tx: '0xe6eddd1d5fc5fc296c550f7d1ae2a971f988f37bf88a4efbfd624985494e2bb4'
  to: '0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd'
  ok: true
  says: the withdrawal called this contract and succeeded
  for:
  - evidence-2
  - justification
  - what
- id: rtoday
  replay: '0xe6eddd1d5fc5fc296c550f7d1ae2a971f988f37bf88a4efbfd624985494e2bb4'
  run: today
  ok: true
  says: the replay under today's rules succeeds as the receipt did
  for:
  - evidence-2
  - justification
  - what
- id: r8151
  replay: '0xe6eddd1d5fc5fc296c550f7d1ae2a971f988f37bf88a4efbfd624985494e2bb4'
  run: eip8151
  ok: false
  says: under EIP-8151, with the gas limit as sent, it reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rdeleg
  replay: '0xe6eddd1d5fc5fc296c550f7d1ae2a971f988f37bf88a4efbfd624985494e2bb4'
  run: eip8151_signer_delegated
  ok: false
  says: it also reverts with the signer given only an EIP-7702 delegation, so the signer is not the cause
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-e5d3d7da, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Rain collateral controller: under EIP-8151 a real withdrawAsset (tx 0xe6eddd1d) reverts at the gas
    limit its sender set (119,057 limit, 118,006 used today), while the recovered controllerAdmin is an account
    with no code. PQ-18, LOW kept: the sender''s gas limit fixes it, assuming the recovery gets all remaining gas
    (no fixed gas amount in the code; no replay with more gas exists, so the card stays a candidate). whose left
    empty. The owner, contract 0x6d1e1634, can replace controllerAdmin with updateControllerAdmin. Refuter agrees;
    no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified source recovers with ECDSA.recover; replay results in the dossier show today ok and EIP-8151 revert at the sender limit; other checks ok"
  claims: "0198e6d61f053839ecb5bdc7c46e6b1afab352b1ef1cc95af4d04c621a666a9d"
related: []
---

## What happens

This controller lets a collateral contract's admin withdraw its tokens when the controller admin's ECDSA signature checks out. A real withdrawal that succeeds today reverts under the change with its sender's gas limit, although its signer is an ordinary account.

## Evidence

- [withdrawAsset](https://etherscan.io/address/0xe5d3d7da4b24bc9d2fda0e206680cd8a00c0febd#code) recovers the controller admin's signature, then moves tokens out of the collateral contract.
- [This withdrawal](https://etherscan.io/tx/0xe6eddd1d5fc5fc296c550f7d1ae2a971f988f37bf88a4efbfd624985494e2bb4) succeeds today and reverts in a replay under the change, also with its signer's account unchanged.

## Reviewer notes

### Mechanism

withdrawAsset (lines 179-208) requires the caller to be an admin of the collateral contract named in the call (isCollateralAdmin, lines 132-137), hashes the request, and calls _verifySignature, which recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and requires it to equal the stored controllerAdmin (lines 302-305), then calls withdrawAsset on the collateral contract. makePayment (line 244) uses the same check. ECDSA.tryRecover calls Solidity's ecrecover (ECDSA.sol line 152), which passes no fixed gas amount. Transaction 0xe6eddd1d (block 26,341,610) had a gas limit of 119,057 and used 118,006, a margin of 1,051 gas, below the 3,100 more a recovery costs under EIP-8151. Its replay under EIP-8151 reverts after 117,730 gas, and the run with the signer given an EIP-7702 delegation reverts at the same gas, so the failure is the gas limit, not the signer. The sender is an admin of the collateral contract it withdrew from.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: the recovery is Solidity's ecrecover in OpenZeppelin ECDSA (line 152), no constant gas.
- Ruled out: a signer cause: the controller admin 0xb92949bd has no code at the block, and the replay with the signer delegated reverts at the same gas as the plain EIP-8151 run.
- Ruled out: an unused address: the dossier counts 2,749 calls in the 90 days to the block, and the address is not a proxy.
- Ruled out: a separate notice on this contract: the replay with the signer given real code reverts earlier (68,603 gas); controllerAdmin is a stored key the owner (a contract at 0x6d1e1634) can replace with updateControllerAdmin (lines 407-413). That is a migration notice for the reader to link, not folded in here.

### Questions

- The dossier lists no eip8151_more_gas replay of 0xe6eddd1d5fc5fc296c550f7d1ae2a971f988f37bf88a4efbfd624985494e2bb4: does it succeed under EIP-8151 with a higher gas limit? That a higher limit fixes it rests on the code forwarding all gas to the recovery (Solidity ecrecover, ECDSA.sol line 152); no measured extra gas figure is given for the same reason.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
