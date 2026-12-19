---
id: vaultv2b-d82c32dd-rotate-signer-before-migrating
format: 2
title: Vault reward claims stop if its trusted signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a trusted signer's account takes real code; factory admins can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd82c32dd3585b5bc528688efa408ada09963c238'
  name: VaultV2b
  code: verified
  code_url: https://etherscan.io/address/0xa0c6287e249a7b3cc760bd78a8431c9256311c9d#code
  proxy_of: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x60184ecbaa3d809916dbad3775792f08c8c2889b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new trusted signer on the vault factory and revoke the old one before the old signer's account takes
  real code.
evidence_level: source
checks:
- id: name
  call: '0xd82c32dd3585b5bc528688efa408ada09963c238'
  fn: name()(string)
  is: Nexus Strategy
  says: the vault's token is named Nexus Strategy
  for:
  - what
- id: mint
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: VaultV2b.sol
  lines:
  - 101
  - 107
  has: require(nxmToken.transferFrom(_msgSender(), _VaultWalletAddress, value));
  says: stakers deposit their own NXM and receive vault tokens for it
  for:
  - whose
- id: ecdsa
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: VaultV2b.sol
  line: 298
  has: address signer = VaultLib.recoverSigner(message, sig);
  says: withdrawRewards recovers the signer of the claim
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: ItrustVaultLib.sol
  line: 204
  has: return ecrecover(message, v, r, s);
  says: the recovery is a bare ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: trusted
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: VaultV2b.sol
  lines:
  - 455
  - 459
  has: ITrustVaultFactory(_iTrustFactoryAddress).isTrustedSignerAddress(signer)
  says: the recovered address must be a trusted signer of the factory
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xa0c6287e249a7b3cc760bd78a8431c9256311c9d'
  file: VaultV2b.sol
  lines:
  - 305
  - 310
  has: require(token.transfer(_msgSender() ,rewards[x]));
  says: the approved rewards are transferred to the staker who claims
  for:
  - evidence-1
  - what
  - whose
- id: factory
  storage: '0xd82c32dd3585b5bc528688efa408ada09963c238'
  slot: '0x6e'
  is: '0x000000000000000000000000b47d82bf7756e58d5d0ae656cd59a7b943898f11'
  says: the vault's factory is 0xb47d82bf
  for:
  - action
  - what
- id: factory-impl
  storage: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000067ce65289cd3f947ef9c1d0942a156549c76e761'
  says: the factory runs implementation 0x67ce6528
  for:
  - evidence-2
- id: list
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: iTrustVaultFactory.sol
  lines:
  - 94
  - 96
  has: return _TrustedSigners[account] == true;
  says: the factory answers from its stored list of trusted signers
  for:
  - evidence-1
  - what
- id: add
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: iTrustVaultFactory.sol
  lines:
  - 89
  - 92
  has: function addTrustedSigner(address newAddress) external onlyAdmin{
  says: a factory admin can add a trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: iTrustVaultFactory.sol
  lines:
  - 165
  - 168
  has: _TrustedSigners[newAddress] = false;
  says: a factory admin can revoke a trusted signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyadmin
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: iTrustVaultFactory.sol
  lines:
  - 39
  - 41
  has: require(_AdminList[msg.sender] == true, "Not Factory Admin");
  says: the setters are open to the factory's admin list
  for:
  - evidence-2
- id: active
  call: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  fn: isActiveVault(address)(bool)
  args:
  - '0xd82c32dd3585b5bc528688efa408ada09963c238'
  is: true
  says: the factory lists this vault as active
  for:
  - notes
- id: unlocked
  storage: '0xd82c32dd3585b5bc528688efa408ada09963c238'
  slot: '0x65'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the vault's lock flag is clear
  for:
  - notes
- id: zero
  call: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  fn: isTrustedSignerAddress(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a trusted signer
  for:
  - notes
- id: safe-admin
  storage: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000060184ecbaa3d809916dbad3775792f08c8c2889b'
  says: the Safe 0x60184ecb is the factory's proxy admin
  for:
  - notes
- id: safe-threshold
  call: '0x60184ecbaa3d809916dbad3775792f08c8c2889b'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 owner signatures
  for:
  - notes
- id: safe-not-admin
  call: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  fn: isAddressAdmin(address)(bool)
  args:
  - '0x60184ecbaa3d809916dbad3775792f08c8c2889b'
  is: false
  says: the Safe is not a factory admin
  for:
  - notes
- id: reward0
  call: '0xad4a397780104c2ac61cda2558620f0673e34187'
  fn: totalRewardTokenAddresses(address,uint256)(address)
  args:
  - '0xd82c32dd3585b5bc528688efa408ada09963c238'
  - 0
  is: '0x0d438f3b5175bebc262bf23753c1e53d03432bde'
  says: wNXM is a reward token of this vault
  for:
  - notes
- id: reward1
  call: '0xad4a397780104c2ac61cda2558620f0673e34187'
  fn: totalRewardTokenAddresses(address,uint256)(address)
  args:
  - '0xd82c32dd3585b5bc528688efa408ada09963c238'
  - 1
  is: '0x0391d2021f89dc339f60fff84546ea23e337750f'
  says: BOND is a reward token of this vault
  for:
  - notes
- id: wnxm-held
  call: '0x0d438f3b5175bebc262bf23753c1e53d03432bde'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd82c32dd3585b5bc528688efa408ada09963c238'
  is: 69831677856821233988
  says: the vault holds 69.83 wNXM
  for:
  - notes
- id: bond-held
  call: '0x0391d2021f89dc339f60fff84546ea23e337750f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd82c32dd3585b5bc528688efa408ada09963c238'
  is: 1442635019275730159
  says: the vault holds 1.44 BOND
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
  note: 're-rated: Nexus Strategy vault: reward claims need a factory-trusted ECDSA signer, admins can add and revoke;
    PQ-17 INFORMATIONAL, candidate. Refuter unsure only on whether a trusted signer is set, which the card leaves
    as an open question.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Nexus Strategy vault: reward claims need a factory-trusted ECDSA signer, admins can add and revoke; PQ-17 INFORMATIONAL, candidate. Refuter unsure only on whether a trusted signer is set, which the card leaves as an open question."
  claims: "3b99847727008f7520e4888aedf43ec3582433ac386377927a88718ac57172a1"
related: []
---

## What happens

This Nexus Strategy vault pays stakers their reward tokens when an ECDSA signature of a trusted signer, listed in its vault factory, approves the claim. A signer whose account takes real code stops counting until the factory admins add a new one; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawRewards](https://etherscan.io/address/0xa0c6287e249a7b3cc760bd78a8431c9256311c9d#code) recovers the signer with ecrecover and requires the factory to list it as trusted before it pays.
- [The factory's admins](https://etherscan.io/address/0x67ce65289cd3f947ef9c1d0942a156549c76e761#code) add and revoke trusted signers with addTrustedSigner and revokeTrustedSigner.

## Reviewer notes

### Mechanism

withdrawRewards (VaultV2b, lines 284-314) hashes the caller, the tokens, the amounts, a nonce and the vault's address, recovers the signer with ITrustVaultLib.recoverSigner (a bare ecrecover, line 204, no ERC-1271 or code test), and _isTrustedSigner (lines 455-459) requires ITrustVaultFactory(_iTrustFactoryAddress).isTrustedSignerAddress(signer). The vault's factory (storage slot 110) is the proxy 0xb47d82bf, whose implementation 0x67ce6528 keeps _TrustedSigners, written by addTrustedSigner and revokeTrustedSigner (onlyAdmin, the _AdminList mapping). It then records the claim in the staking-data contract (withdrawRewards there requires isActiveVault) and transfers each token to the caller. At the block the vault is active in the factory, its lock flag is clear (slot 101 is 0), and its listed reward tokens are wNXM and BOND, of which it holds 69.83 wNXM and 1.44 BOND. The vault and the factory share the EIP-1967 proxy admin 0x60184ecb, a Safe 1.1.1 with 2 of 5 owners, which can upgrade either; that Safe is not itself a factory admin. No other vault function pays rewards: the admin functions set fees and rounds, and withdrawUnstakedwNXM pays out unstaked wNXM by the staking-data accounting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: recoverSigner is a bare ecrecover (ItrustVaultLib line 204) and nothing else is asked; no signature-checker library is used.
- Ruled out: a direct call that claims rewards without a signature: withdrawRewards is the vault's reward payout; depositNXM, depositWNXM, startUnstake, withdrawUnstakedwNXM and the admin functions do not pay rewards, so this is not a signed shortcut beside a direct path.
- Ruled out: the zero address as a trusted signer (which an invalid signature would recover): isTrustedSignerAddress(0x0) returns false at the block.
- Ruled out: the vault being unused implementation code: this address is an initialized proxy (slot 0 is 1) with its own token, $sNXM, and a supply of 7,368.83 tokens.
- Ruled out: a path closed for good: the vault is active in the factory, unlocked, and the staking-data lock flag is clear.

### Questions

- Which addresses are trusted signers in the factory 0xb47d82bf at the block? The list is a mapping with no events, so no read here names them; without one the card cannot say whether the signed claim can run today or who holds the key.
- Which addresses are factory admins (_AdminList) at the block? Only the Safe 0x60184ecb is known to be able to act (by upgrading the factory), and it is not an admin.
- When was withdrawRewards last called on this vault? No transaction was found to cite.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
