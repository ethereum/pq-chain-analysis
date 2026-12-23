---
id: sleepingneruko-4f16044d-rotate-signer-before-migrating
format: 2
title: Neruko mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until the signer moves to real code; the owner can replace the key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f16044dce3a19f0643cb159a90348047b04c809'
  name: SleepingNeruko
  code: verified
  code_url: https://etherscan.io/address/0x4f16044dce3a19f0643cb159a90348047b04c809#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the allowance signer with setAllowancesSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4f16044dce3a19f0643cb159a90348047b04c809'
  file: '@0xdievardump/signed-allowances/contracts/SignedAllowance.sol'
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x4f16044dce3a19f0643cb159a90348047b04c809'
  file: contracts/Neruko/SleepingNeruko.sol
  line: 83
  has: validateSignature(msg.sender, tokenId, signature);
  says: mint runs the signature check on the caller and the token id
  for:
  - evidence-2
  - what
- id: setter
  source: '0x4f16044dce3a19f0643cb159a90348047b04c809'
  file: contracts/Neruko/SleepingNeruko.sol
  lines:
  - 101
  - 103
  has: function setAllowancesSigner(address newSigner) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4f16044dce3a19f0643cb159a90348047b04c809'
  fn: allowancesSigner()(address)
  is: '0xf6d5c938644455005a00f5fb96a8863bc70afed5'
  says: the stored signer
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xf6d5c938644455005a00f5fb96a8863bc70afed5'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xf6d5c938644455005a00f5fb96a8863bc70afed5'
  is: 0
  says: the signer has never sent a transaction
  for:
  - what
- id: owner
  call: '0x4f16044dce3a19f0643cb159a90348047b04c809'
  fn: owner()(address)
  is: '0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-tx
  tx: '0xcd67b760e8cef797dbb6868c1d46b175cd57a22176d84ae2c3a4a719d32c8864'
  to: '0x4f16044dce3a19f0643cb159a90348047b04c809'
  ok: true
  says: a mint call to this contract succeeded
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xec680ed069bb44b2f8e81ec288f9fd2bc2c33c1d'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4f16044d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Neruko mint signer must be replaced before it moves to real code. Sleeping Neruko is an NFT whose
    mint needs an ECDSA signature from one stored signer. If that signer''s account moves to real code, its signatures
    stop counting and minting stops; an EIP-7702 delegation keeps working. Today that signer is a plain account,
    and the owner can replace it. Replace the allowance signer with setAllowancesSigner before its account moves
    to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Sleeping Neruko is an NFT whose mint needs an ECDSA signature from one stored signer. If that signer's account moves to real code, its signatures stop counting and minting stops; an EIP-7702 delegation keeps working. Today that signer is a plain account, and the owner can replace it.

## Evidence

- [The signature check](https://etherscan.io/address/0x4f16044dce3a19f0643cb159a90348047b04c809#code) recovers the signer with ECDSA and requires it to equal the stored one.
- [mint](https://etherscan.io/address/0x4f16044dce3a19f0643cb159a90348047b04c809#code) runs that check on the caller and the token id; setAllowancesSigner replaces the signer, owner only.
- [A mint with a signature](https://etherscan.io/tx/0xcd67b760e8cef797dbb6868c1d46b175cd57a22176d84ae2c3a4a719d32c8864) went through this check.

## Reviewer notes

### Mechanism

mint (SleepingNeruko.sol line 83) calls validateSignature(msg.sender, tokenId, signature). _validateSignature (SignedAllowance.sol line 86) recovers the signer of the hashed (account, nonce, contract) message with ECDSA and requires it to equal the stored _allowancesSigner. There is no ERC-1271 branch, so a signer with real code is never asked. setAllowancesSigner (SleepingNeruko.sol line 101) is onlyOwner and writes the stored signer. At the block the signer is an account with no code and no sent transactions, and the owner is a live account that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the check has none (SignedAllowance.sol lines 76-92).
- Ruled out: a second way to mint: mint is the only caller of the signature check; _mint is internal.
- Ruled out: a zero or dead owner: the owner has sent transactions from an account with no code at the block.
- Ruled out: value at stake: the contract holds no ETH at the block; only the ability of allowlisted accounts to mint is at stake.
- Ruled out: whether minting is still being used is not shown: the dossier's latest calls are not mints; no claim about it is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
