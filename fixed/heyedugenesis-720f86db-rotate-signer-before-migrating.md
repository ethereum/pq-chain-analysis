---
id: heyedugenesis-720f86db-rotate-signer-before-migrating
format: 2
title: 'HeyEduGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The voucher signer is unset. If the owner sets one, a signer with real code breaks voucher mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  name: HeyEduGenesis
  code: verified
  code_url: https://etherscan.io/address/0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b#code
  copies: 2
  family: edc97237a3bcaf74a459e1b7a1588a76
  upgradeable: 'no'
  admin: '0x326f6e9c168b4814bbb496bfda3ac8b5f4b1ab08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVoucherSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  file: contracts/HeyEduGenesis.sol
  line: 792
  has: address signedBy = ECDSA.recover(
  says: isVoucherValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  file: contracts/HeyEduGenesis.sol
  line: 799
  has: return signedBy == voucherSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  file: contracts/HeyEduGenesis.sol
  line: 777
  has: function setVoucherSigner
  says: setVoucherSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-unset
  storage: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  slot: 18
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: voucherSigner (slot 18) is the zero address at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: recover-no-zero
  source: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: 'if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: a recovery that yields the zero address is an error, so recover reverts instead of matching an unset signer
  for:
  - what
  - evidence-1
  - notes
- id: recover-reverts
  source: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on that error
  for:
  - what
  - notes
- id: owner
  call: '0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b'
  fn: owner()(address)
  is: '0x326f6e9c168b4814bbb496bfda3ac8b5f4b1ab08'
  says: The owner can set the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x326f6e9c168b4814bbb496bfda3ac8b5f4b1ab08'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x326f6e9c168b4814bbb496bfda3ac8b5f4b1ab08'
  min: 1
  says: The owner's transaction count at the block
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: voucherSigner slot 18 is zero (dormant); setVoucherSigner onlyOwner (HeyEduGenesis.sol:777), owner an EOA; isVoucherValid ECDSA match line 799, no 1271"
  claims: "399e06980e14238a6e5ed9bdfdcc97d5f79502f499823dc4cbdb171ab4a26e29"
related: []
---

## What happens

HeyEduGenesis's voucher mint is dormant: no voucher signer is set, so no signature matches. The owner can set one; then mints need that signer's ECDSA signature, and fail if the signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [voucherMint](https://etherscan.io/address/0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVoucherSigner](https://etherscan.io/address/0x720f86dbe782f0e6b7b043451a7f4fbf94eb2f9b#code) sets the signer; only the owner can call it.
- The signer is unset; the owner is [0x326f…ab08](https://etherscan.io/address/0x326f6e9c168b4814bbb496bfda3ac8b5f4b1ab08), an account without code.

## Reviewer notes

### Mechanism

isVoucherValid (contracts/HeyEduGenesis.sol, line 791) recovers a signer on line 792 and tests it on line 799 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVoucherSigner (contracts/HeyEduGenesis.sol, line 777) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: voucherSigner (slot 18) is the zero address, and ECDSA.recover reverts rather than return zero, so voucherMint (line 802) cannot pass. The owner, an account without code that has sent transactions, can set a signer with setVoucherSigner (line 777); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unset voucher signer and the owner's setVoucherSigner that reopens it; migration notice and rating stand.
