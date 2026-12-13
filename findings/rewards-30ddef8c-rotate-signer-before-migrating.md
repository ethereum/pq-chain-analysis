---
id: rewards-30ddef8c-rotate-signer-before-migrating
format: 2
title: Reward claims fail if the rewards signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the access controller's owners can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  name: Rewards
  label: 'deployed by AUTO: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x30ddef8cedee40df8cab52813fc929da2bcc070c#code
  copies: 2
  family: 7a460506d811c2e665888d0eb10c98c9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 320
impact: liveness
action: Rotate the rewards signer with setSigner to an account without real code before the signing account takes
  code.
evidence_level: source
checks:
- id: recover
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  line: 145
  has: address signatureSigner = genHash(recipient).recover(v, r, s);
  says: each claim's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  line: 147
  has: if (signatureSigner != rewardsSigner) {
  says: the recovered address must equal the stored rewardsSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  lines:
  - 94
  - 96
  has: external override onlyOwner
  says: setSigner replaces the signer and only the access controller's owner may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: writes
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  lines:
  - 94
  - 103
  has: rewardsSigner = newSigner;
  says: setSigner writes the new key into rewardsSigner
  for:
  - action
  - evidence-2
  - what
- id: onlyowner
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/security/SecurityBase.sol
  lines:
  - 21
  - 24
  has: accessController.verifyOwner(msg.sender);
  says: the owner check asks the access controller whether the caller is an owner
  for:
  - action
  - what
- id: owner-call
  call: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6c4D843D9d075c4f8971E64DeA16181b2CFa38F8'
  is: 0x
  says: setSigner sent from the access controller's owner 0x6c4d…38f8 succeeds at the block
  for:
  - evidence-2
  - justification
  - what
- id: other-caller
  call: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x4ca88867'
  says: any other sender is refused with AccessDenied
  for:
  - notes
- id: signer
  call: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  fn: rewardsSigner()(address)
  is: '0x923720b4aa90cdec2c241682f89e6bf02febd509'
  says: the stored rewards signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x923720b4aa90cdec2c241682f89e6bf02febd509'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x923720b4aa90cdec2c241682f89e6bf02febd509'
  is: 133
  says: the signer's account has sent 133 transactions, so it is in use
  for:
  - notes
- id: ecrecover
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the built-in ecrecover
  for:
  - what
- id: zero
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address counts as an invalid signature
  for:
  - what
- id: throws
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 164
  - 173
  has: _throwError(error);
  says: recover throws the error instead of returning the zero address
  for:
  - what
- id: revert-text
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the claim
  for:
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the spec at the study''s pinned commit: ecrecover returns nothing once the recovered account has real code'
  for:
  - what
- id: tx
  tx: '0xc2e5f2598bf1cd09464e697ac092677a03483cf323360136178fcfd67fbdbae9'
  to: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  ok: true
  says: a real claim to this address succeeded
  for:
  - evidence-3
- id: held
  call: '0x1ec8eaa3f68261e793c48486b12092336a03c479'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  is: '1766661350803656853558190'
  says: the contract holds 1,766,661.35 AUTO that its claims pay out
  for:
  - what
  - whose
- id: pay
  source: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  file: src/rewarders/Rewards.sol
  line: 170
  has: rewardToken.safeTransfer(sendTo, claimableAmount);
  says: a claim pays the reward token to the claiming wallet
  for:
  - evidence-3
  - what
  - whose
- id: no-1271
  selector: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for a signer with real code
  for:
  - notes
- id: no-permit
  selector: '0x30ddef8cedee40df8cab52813fc929da2bcc070c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code has no ERC-2612 permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30ddef8c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Rewards (Tokemak''s AUTO rewards), verified, holds 1,766,661 AUTO (unpriced, so the header''s $0
    counts priced tokens only and the card states the holding). Claims pay only on a signature recovering to the
    stored rewardsSigner, an account with no code; setSigner on the access controller replaces it, and its owners
    can call it. A signer whose account takes real code is refused until replaced. PQ-17, INFORMATIONAL, liveness.
    The dossier''s replay 0xb6aa… fails out of gas at its sender''s 69,600 limit with the signer code-less, which
    is the separate sender-gas-limits card for this address, named in ruled_out and not cited. project left empty
    (only a Tokemak copyright header). The refuter agreed.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims recover with ecdsa and must equal rewardsSigner (no ERC-1271), setSigner on the access controller replaces it, and the card states its 1,766,661 AUTO holding; the separate PQ-18 card on this address is a different issue."
  claims: "b4d2b22ebf6cf8292c54b2b3e9695c0117f678b73c2f8964088c5c9c30e788f5"
related: []
---

## What happens

Rewards pays AUTO to a wallet named in a claim signed by one stored key, rewardsSigner. The access controller's owners can replace that key with setSigner. If that key's account takes real code, no claim succeeds until a new key is set; a 7702 delegation still signs. It holds 1,766,661 AUTO.

## Evidence

- The [verified source](https://etherscan.io/address/0x30ddef8cedee40df8cab52813fc929da2bcc070c#code) recovers each claim's signature and accepts it only when it equals rewardsSigner.
- The key is [0x9237…d509](https://etherscan.io/address/0x923720b4aA90CdEc2c241682F89e6bF02FeBD509), with no code at the block; the access controller's owner 0x6c4d…38f8 can replace it with setSigner.
- [A real claim](https://etherscan.io/tx/0xc2e5f2598bf1cd09464e697ac092677a03483cf323360136178fcfd67fbdbae9) paid AUTO to the wallet that sent it, so the key signs live claims.

## Reviewer notes

### Mechanism

_claim (Rewards.sol 138-173) hashes the Recipient with EIP-712, recovers the signature with OpenZeppelin ECDSA.recover at line 145 and reverts unless the result equals rewardsSigner (147-149). claim (66-77) and claimFor (80-91) both go through it; claimFor is limited to the system's autoPoolRouter. setSigner (94-103), gated by SecurityBase.onlyOwner, which asks accessController.verifyOwner (21-24), writes the new key. The recovery is the built-in ecrecover (ECDSA.sol 152); a result of zero becomes InvalidSignature (153-154) and recover reverts (164-173, 27). No pause, and rewardToken is transferred only at line 170.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: none; _claim only calls ECDSA.recover (line 145), and the selector isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: another way to pay the AUTO out: rewardToken is transferred only at line 170, inside _claim; claimFor (80-91) reaches the same _claim and only the system's autoPoolRouter may call it. No pause or sweep exists in Rewards.sol or SecurityBase.
- Ruled out: the key unset or already dead: rewardsSigner() at the block is 0x923720b4aA90CdEc2c241682F89e6bF02FeBD509, an account with no code and nonce 133.
- Ruled out: the owner unreachable: the access controller's three admin members pass verifyOwner, setSigner sent from 0x6c4D843D9d075c4f8971E64DeA16181b2CFa38F8 succeeds at the block, and any other sender is refused with AccessDenied.
- Ruled out: a signature another party already relies on (the re-checked-signature shape): the payload is a voucher the owner can void at any time by calling setSigner, so moving the signer adds nothing beyond the rotation this notice asks for.
- Ruled out: the dossier's replay of a real claim under the change (0xb6aa859906c2fb76ed65985f25b578823f879727563dc698a78fe1d0ef220797): it fails on its sender's gas limit, not on code at the signer, so it is the sender-gas-limits row for this address and is not cited here.
- Ruled out: the second address of the code family: the study counts one more address running this code and its address is not in this row's data, so this card reads only 0x30ddef8cedee40df8cab52813fc929da2bcc070c's own state at the block.
- Ruled out: a permit path named in the same verified source bundle (AutopoolToken.sol): that contract is not the code at this address; the runtime code has no permit selector, and the source read for this address is Rewards.sol.
- Ruled out: a fault usable today: none found; setSigner refuses a caller that is not an access controller owner, and a claim needs the stored key's signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
