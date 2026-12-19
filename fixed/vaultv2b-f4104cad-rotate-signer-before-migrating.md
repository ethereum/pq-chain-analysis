---
id: vaultv2b-f4104cad-rotate-signer-before-migrating
format: 2
title: iNXM vault reward claims stop if its trusted signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the trusted signer moves to real code; a factory admin can install another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4104cade73d699922cc657a97cb1132bc620978'
  name: VaultV2b
  code: verified
  code_url: https://etherscan.io/address/0xa0c6287e249a7b3cc760bd78a8431c9256311c9d#code
  proxy_of: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x60184ecbaa3d809916dbad3775792f08c8c2889b'
value:
  usd: 36
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addTrustedSigner and revoke the old one before the trusted signer's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: /contracts/phase1/vaults/VaultV2b.sol
  line: 298
  has: address signer = VaultLib.recoverSigner(message, sig);
  says: withdrawRewards recovers the signer of the claim message
  for:
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: /contracts/phase1/vaults/VaultV2b.sol
  line: 458
  has: ITrustVaultFactory(_iTrustFactoryAddress).isTrustedSignerAddress(signer)
  says: the recovered signer must be listed as trusted by the factory
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: /contracts/phase1/libraries/ItrustVaultLib.sol
  line: 204
  has: return ecrecover(message, v, r, s);
  says: recovery is a raw ecrecover with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: /contracts/phase1/vaults/VaultV2b.sol
  lines:
  - 305
  - 309
  has: require(token.transfer(_msgSender() ,rewards[x]));
  says: after the check, the vault transfers each reward token to the caller
  for:
  - what
  - whose
- id: unstake
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: /contracts/phase1/vaults/VaultV2b.sol
  lines:
  - 254
  - 264
  has: require(wnxm.transfer(msg.sender, amount));
  says: stakers withdraw their unstaked wNXM from the vault
  for:
  - whose
- id: wnxm
  call: '0x0d438f3b5175bebc262bf23753c1e53d03432bde'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4104cade73d699922cc657a97cb1132bc620978'
  is: '361924522845063835013'
  says: the vault holds about 361.9 wNXM for its stakers
  for:
  - whose
- id: factory
  storage: '0xf4104cade73d699922cc657a97cb1132bc620978'
  slot: '0x6e'
  is: '0x000000000000000000000000b47d82bf7756e58d5d0ae656cd59a7b943898f11'
  says: the vault's factory, which holds the trusted signer list, is 0xb47d82bf...
  for:
  - what
- id: active
  call: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  fn: isActiveVault(address)(bool)
  args:
  - '0xf4104cade73d699922cc657a97cb1132bc620978'
  is: 'true'
  says: the factory reports this vault active, so its staking data accepts reward claims
  for:
  - notes
- id: unlocked
  storage: '0xf4104cade73d699922cc657a97cb1132bc620978'
  slot: '0x65'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the vault's reentrancy lock is open
  for:
  - notes
- id: factoryimpl
  storage: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000067ce65289cd3f947ef9c1d0942a156549c76e761'
  says: the factory runs the verified ITrustVaultFactory at 0x67ce6528...
  for:
  - notes
- id: addsigner
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: /C/Projects/Chainenable/iTrust/iTrust/contracts/contracts/iTrustVaultFactory.sol
  lines:
  - 89
  - 91
  has: _TrustedSigners[newAddress] = true;
  says: a factory admin adds a trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: /C/Projects/Chainenable/iTrust/iTrust/contracts/contracts/iTrustVaultFactory.sol
  lines:
  - 165
  - 167
  has: _TrustedSigners[newAddress] = false;
  says: a factory admin revokes a trusted signer
  for:
  - action
  - evidence-2
- id: admin1
  call: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  fn: isAddressAdmin(address)(bool)
  args:
  - '0x6fb798531a7c38158cc1f82ebd8bc835d5f3fab7'
  is: 'true'
  says: 0x6fb79853... is a factory admin that can change the signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin1live
  nonce: '0x6fb798531a7c38158cc1f82ebd8bc835d5f3fab7'
  is: 38
  says: that admin is an account with a nonce of 38
  for:
  - notes
- id: zero
  call: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  fn: isTrustedSignerAddress(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'false'
  says: a failed recovery (zero address) is not a trusted signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: iNXM vault: reward claims need a factory-trusted ECDSA signer, admins can add and revoke; PQ-17
    INFORMATIONAL, candidate. Refuter unsure only on whether a trusted signer is set, which the card leaves as an
    open question.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. iNXM vault: reward claims need a factory-trusted ECDSA signer, admins can add and revoke; PQ-17 INFORMATIONAL, candidate. Refuter unsure only on whether a trusted signer is set, which the card leaves as an open question."
  claims: "273da0674aaf9ffd8e0cd6cda263fe92ff3df3375aefb47f1a8b98b67b80487c"
related: []
---

## What happens

This vault pays staking rewards in withdrawRewards when an ECDSA signature recovers to a signer the iTrust vault factory lists as trusted. If that signer's account moves to real code, reward claims fail until a factory admin adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawRewards](https://etherscan.io/address/0xa0c6287e249a7b3cc760bd78a8431c9256311c9d#code) recovers the signature with ecrecover and requires the factory to list the signer as trusted.
- [addTrustedSigner and revokeTrustedSigner](https://etherscan.io/address/0x67ce65289cd3f947ef9c1d0942a156549c76e761#code) let a factory admin replace the trusted signer.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy running VaultV2b. withdrawRewards (VaultV2b.sol lines 284-314) hashes the caller, tokens, amounts, a per-caller nonce and the vault address, adds the eth_sign prefix, recovers the signer with ITrustVaultLib.recoverSigner (a raw ecrecover, line 204, no signature library and no ERC-1271 path), and calls _isTrustedSigner (lines 455-460), which asks the factory stored in slot 110 (0xb47d82bf..., a proxy of 0x67ce6528...) isTrustedSignerAddress. On success it records the claim in the staking data contract and transfers each reward token to the caller. The factory's trusted signer set is a mapping that any factory admin changes with addTrustedSigner and revokeTrustedSigner (lines 89-92 and 165-168, onlyAdmin). Guards read at the block: the vault's lock flag (slot 101) is 0, the factory reports the vault active, 0x6fb798531a7c38158cc1f82ebd8bc835d5f3fab7 is a factory admin with a nonce of 38. Under EIP-8151 a trusted signer whose account takes real code recovers to nothing, _isTrustedSigner reverts, and reward claims stop until an admin installs another signer key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check: recoverSigner is a raw ecrecover (ItrustVaultLib.sol line 204) and _isTrustedSigner only asks the factory's mapping; no signature library is used.
- Ruled out: a direct path for rewards without a signature: reward tokens leave the vault in withdrawRewards alone (lines 305-309); endRound only deposits them. Unstaked wNXM is withdrawn with withdrawUnstakedwNXM (lines 254-268), which needs no signature and is not affected.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, like a quote, and the factory can install a new signer, so it is not a re-checked signature; the recovery forwards all gas, so no fixed gas amount.
- Ruled out: recovery to the zero address: the factory reports isTrustedSignerAddress(0x0) false at the block.
- Ruled out: other vaults of the same factory (getVaultaddresses lists four; 0xd82c32dd3585b5bc528688efa408ada09963c238 is also active) are other addresses and not judged here.

### Questions

- Which addresses does the factory 0xb47d82bf7756e58d5d0ae656cd59a7b943898f11 list as trusted signers at block 26,438,999? The factory emits no event for addTrustedSigner, so the set cannot be read without its initialize and addTrustedSigner transactions; if no signer is set the reward path is dormant until an admin adds one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
