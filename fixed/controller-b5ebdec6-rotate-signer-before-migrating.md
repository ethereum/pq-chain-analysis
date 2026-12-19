---
id: controller-b5ebdec6-rotate-signer-before-migrating
format: 2
title: Tenbin's controller drops ECDSA orders and minter approvals with real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer or minter key moves its account to real code, and the admin can replace
  either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  name: Controller
  project: tenbin
  code: verified
  code_url: https://etherscan.io/address/0xb5ebdec6da02119dd7beb4782c181261f8bfecc2#code
  copies: 9
  family: 3f066d3438ed0940ec28d59d15c77200
value:
  usd: 0
  basis: held
activity:
  txs_90d: 110
impact: liveness
action: Replace the minter key and any signer that signs orders for another payer before moving that account to
  real code.
evidence_level: source
checks:
- id: team
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  line: 32
  has: Tenbin is an asset token issuance platform
  says: the verified source names Tenbin as the platform this controller serves
  for:
  - project
  - what
- id: mint-fn
  selector: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: mint((uint8,uint256,uint256,address,address,address,uint256,address,uint256),(uint8,bytes),(bytes32,uint256,bool),(uint8,bytes))
  says: the runtime code carries the mint function
  for:
  - what
- id: redeem-fn
  selector: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: redeem((uint8,uint256,uint256,address,address,address,uint256,address,uint256),(uint8,bytes),(bytes32,uint256,bool),(uint8,bytes))
  says: the runtime code carries the redeem function
  for:
  - what
- id: asset
  call: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: asset()(address)
  is: '0x8d015afcb6f437010653352eb1e58152c4e23734'
  says: the asset token this controller mints and burns
  for:
  - what
- id: symbol
  call: '0x8d015afcb6f437010653352eb1e58152c4e23734'
  fn: symbol()(string)
  is: tMXN
  says: the asset token is tMXN
  for:
  - what
- id: asset-minter
  call: '0x8d015afcb6f437010653352eb1e58152c4e23734'
  fn: minter()(address)
  is: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  says: this controller is the token's minter
  for:
  - what
- id: token-only-minter
  source: '0x8d015afcb6f437010653352eb1e58152c4e23734'
  file: AssetToken.sol
  line: 56
  has: if (msg.sender != minter) revert OnlyMinter();
  says: only the minter can mint the token
  for:
  - what
- id: mint-order-call
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  lines:
  - 340
  - 477
  has: verifyOrder(order, signature);
  says: mint and redeem both call verifyOrder
  for:
  - what
- id: mint-context-call
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  lines:
  - 340
  - 477
  has: verifyContext(context, approval);
  says: mint and redeem both call verifyContext
  for:
  - what
- id: order-recover
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  line: 503
  has: signer = ECDSA.recover(orderHash, signature.signature_bytes);
  says: an EIP-712 order signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: order-lookup
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  lines:
  - 513
  - 517
  has: bool isSigner = signers[signer];
  says: the recovered order signer must be in the stored signer list, else InvalidSigner
  for:
  - evidence-1
  - what
- id: approval-eip712
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  line: 550
  has: if (approval.signature_type != SignatureType.EIP712) revert InvalidSignatureType();
  says: the approval has no signature type other than EIP712
  for:
  - what
- id: approval-recover
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  line: 553
  has: address approver = ECDSA.recover(contextHash, approval.signature_bytes);
  says: the approval signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: approval-role
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  line: 554
  has: if (!hasRole(MINTER_ROLE, approver)) revert InvalidApproval();
  says: the recovered approver must hold the minter role, else InvalidApproval
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty ecrecover answer is read as address(0), an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that invalid signature
  for:
  - what
- id: setter-signer
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  lines:
  - 205
  - 207
  has: function setSignerStatus(address account, bool status) external onlyRole(SIGNER_MANAGER_ROLE)
  says: the signer manager replaces a signer in the stored list
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant-role
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: a role's admin grants roles, the minter role included
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke-role
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: a role's admin revokes roles, the minter role included
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role-admin-minter
  call: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is DEFAULT_ADMIN_ROLE
  for:
  - justification
  - what
- id: role-admin-signer
  call: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f10519a2c8cd2ada62681324216fc56caa806bf194071e83db2c4bae1cd1616'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer-manager role's admin is DEFAULT_ADMIN_ROLE
  for:
  - justification
  - what
- id: admin-role
  call: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x698c6d3726846c4ad4dc9331862b92cd80d2fb99'
  is: true
  says: 0x698c6d37… holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-code
  code: '0x698c6d3726846c4ad4dc9331862b92cd80d2fb99'
  is: contract
  bytes: 171
  says: the admin is a 171-byte contract, not a dead address
  for:
  - evidence-3
  - justification
  - what
- id: signer-key
  call: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: signers(address)(bool)
  args:
  - '0x85f89a16bd5eb4bafb57d8c01d7981eaf2ba7004'
  is: true
  says: 0x85f89a16… is in the stored signer list
  for:
  - evidence-2
- id: signer-code
  code: '0x85f89a16bd5eb4bafb57d8c01d7981eaf2ba7004'
  is: empty
  bytes: 0
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: minter-key
  call: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1b24074ceb5d4a911e9eff77c90601c12b98a8be'
  is: true
  says: 0x1b24074c… holds the minter role
  for:
  - evidence-2
- id: minter-code
  code: '0x1b24074ceb5d4a911e9eff77c90601c12b98a8be'
  is: empty
  bytes: 0
  says: the minter account has no code at the block
  for:
  - evidence-2
- id: mint-tx
  tx: '0x86c99f6b01cc6fb687639e011376b8e4d222b8128743cddcc690122b479be71d'
  to: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  ok: true
  says: a real mint to this controller succeeded
  for:
  - evidence-2
- id: mint-log
  logs: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  topic: '0xce4078f599d6964bbf6f97edcd16dbea433c1cc34d2f09505569f9b636f0945b'
  topics:
  - '0x00000000000000000000000085f89a16bd5eb4bafb57d8c01d7981eaf2ba7004'
  from: 26343626
  to: 26343626
  count: 1
  says: one Mint event in that block names 0x85f89a16… as its signer
  for:
  - evidence-2
- id: paused
  call: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  fn: pauseStatus()(uint8)
  is: 0
  says: the controller is not paused at the block
  for:
  - notes
- id: safe-threshold
  call: '0x698c6d3726846c4ad4dc9331862b92cd80d2fb99'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 of its owners to act
  for:
  - evidence-3
- id: safe-owners
  call: '0x698c6d3726846c4ad4dc9331862b92cd80d2fb99'
  fn: getOwners()(address[])
  is:
  - '0x4f9476459ef8cd306169c334cad181553160442a'
  - '0x31af09cb34dc7ff6391cd6640653fb99dd50a812'
  - '0xe73548a19dda7faf8c89cdae4e6f2ff0494fc442'
  - '0x90c9b9860083cbfb9d6ab2d2c6eaecaf4d79963e'
  - '0x6e5abe15ed9c910f0bbbfeb44a74ebf201a2cb68'
  says: the admin Safe has five owners
  for:
  - evidence-3
- id: src-1271
  source: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  file: Controller.sol
  lines:
  - 504
  - 506
  has: IERC1271(order.payer).isValidSignature(orderHash, signature.signature_bytes) == MAGICVALUE
  says: an order may instead be authorized by the payer itself through ERC-1271, and a listed signer that is the
    payer passes that way
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5ebdec6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: a signer whose account has code is not always refused - verifyOrder''s ERC-1271 branch
    asks order.payer (Controller.sol 504-506) and the listed signer 0x800e38, a contract, authorized the mint in
    0x160dea7e; only a signer that signs for another payer, and the minter key, must be rotated.; title: ''refuses
    signer ... keys that take real code'' is false for a payer-signer with code (0x800e38 was accepted through ERC-1271);
    say it refuses ECDSA order signatures and minter approvals from keys w (the card was edited after this answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tenbin''s Controller, verified, 18,222 bytes, not a proxy, holds nothing. mint and redeem require
    verifyOrder (ECDSA.recover at Controller.sol 503, signers[signer] at 513) and verifyContext (ECDSA.recover at
    553, hasRole(MINTER_ROLE) at 554). A listed signer whose account takes real code recovers as nothing, so its
    EIP-712 orders revert; a minter key likewise. Both are replaceable: setSignerStatus under SIGNER_MANAGER_ROLE,
    grantRole and revokeRole under DEFAULT_ADMIN_ROLE, held by a live 3-of-5 Safe at 0x698c6d37. PQ-17, INFORMATIONAL,
    liveness: nothing breaks until a key holder moves its own account to code, and the admin can rotate the key
    first. project tenbin from Controller.sol line 32. Correction after the refuter: the card first said any signer
    with real code is refused; verifyOrder''s ERC-1271 branch (lines 504-506) asks order.payer, and the listed signer
    0x800e38, a 21,625-byte contract, authorized mint 0x160dea7e as its own payer (signature type 1), which I re-decoded
    and confirmed succeeded. The title, what-3, the action and evidence-1 now say only the minter key and the signers
    that sign orders for another payer must rotate. Evidence stays source: the study''s replay 0x9b656b9f ran against
    0x0ef47cc8, another address running this code, so it is not cited.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder's ERC-1271 branch (Controller.sol 504-506) asks the payer, and the card limits the loss to ECDSA signers that are not the payer and to minter approvals; setSignerStatus and the live 3-of-5 Safe back the rotation."
  claims: "c3fed23994ec97d621b63c131ba5f739fd20db657488181c14a2cba82e5ee142"
related: []
---

## What happens

Tenbin's controller mints and redeems tMXN, and is its only minter. Orders need a listed signer's ECDSA signature, or ERC-1271 from a listed payer-signer; approvals need a minter key. A key whose account takes real code loses the ECDSA path; its approvals and orders for other payers revert.

## Evidence

- The [verified source](https://etherscan.io/address/0xb5ebdec6da02119dd7beb4782c181261f8bfecc2#code) recovers an order with ECDSA and accepts only a listed signer, or asks the payer itself through ERC-1271; the approval must recover to a minter role holder.
- [This mint](https://etherscan.io/tx/0x86c99f6b01cc6fb687639e011376b8e4d222b8128743cddcc690122b479be71d) went through; a Mint event in its block names 0x85f89a16… as signer, a listed signer with no code, and 0x1b24074c… holds the minter role with no code.
- setSignerStatus replaces a signer and grantRole or revokeRole replace a minter in the [verified source](https://etherscan.io/address/0xb5ebdec6da02119dd7beb4782c181261f8bfecc2#code); the default admin role is held by a 3-of-5 multisig.

## Reviewer notes

### Mechanism

mint (Controller.sol line 340) and redeem (line 413) call verifyOrder and verifyContext. verifyOrder (line 494) hashes the order; for SignatureType.EIP712 it recovers the signer with ECDSA.recover (line 503) and requires signers[signer] (line 513, revert at 517). Its ERC1271 branch asks order.payer itself and takes the payer as the signer (line 505), so only a payer that is itself a listed signer passes there. verifyContext (line 549) accepts only EIP712 (line 550), recovers the approver (line 553) and requires hasRole(MINTER_ROLE, approver) (line 554). OpenZeppelin's recover reads an empty precompile answer as address(0) (ECDSA.sol line 149) and reverts (line 173). setSignerStatus (line 205) writes signers[] under SIGNER_MANAGER_ROLE; grantRole and revokeRole (AccessControl.sol lines 120, 135) write roles under getRoleAdmin(role), which is DEFAULT_ADMIN_ROLE for both roles at the block. DEFAULT_ADMIN_ROLE is held by 0x698c6d3726846C4AD4Dc9331862b92Cd80D2fb99, a 171-byte Safe proxy (VERSION 1.4.1, threshold 3 of 5 owners), so it can grant the signer-manager role and grant or revoke the minter role. An EIP-7702 delegation at a key still recovers; the study's replay with a delegation at the signer succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for a signer that is not the payer: the ERC1271 branch asks order.payer (line 505), not the signer.
- Ruled out: an ERC-1271 path for the approval: verifyContext refuses every type but EIP712 (line 550).
- Ruled out: the keys being unset or already contracts: signers(0x85f89a16…) and hasRole(MINTER_ROLE, 0x1b24074c…) are true at the block, and both accounts have no code.
- Ruled out: something failing with nobody migrating: the study's replay of a mint under EIP-8151 alone succeeds and the scan finds no fixed gas amount.
- Ruled out: the contract being paused or unused: pauseStatus is 0 (None), and a mint ran at block 26343626.
- Ruled out: the admin being unable to act: 0x698c6d37… holds DEFAULT_ADMIN_ROLE and is a contract, and both roles' admin is DEFAULT_ADMIN_ROLE.
- Ruled out: who holds SIGNER_MANAGER_ROLE at the block: not readable without logs; the admin can grant it, so a rotation path exists.
- Ruled out: the study's replay of a mint with code at the signer (tx 0x9b656b9f…) reverts while its EIP-8151 and delegated runs succeed, but it was sent to 0x0ef47cc8…, another address running this code, so it is not cited here.
- Ruled out: a signature another party already relied on: the order is checked in the same call that executes the mint or redemption, not in a later step.
- Ruled out: the other addresses that run this code (9 in the family): this card is this address's own; their keys and state were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
