---
id: multisigwalletmaster-b802b54f-rotate-signer-before-migrating
format: 2
title: Wallet's only signer must add a new key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code, and the signer can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb802b54f8c8a16e68cf136bdd556d949710614e7'
  name: MultiSigWalletMaster
  code: verified
  code_url: https://etherscan.io/address/0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95#code
  proxy_of: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  copies: 36
  family: 144eb5466246892117a1d19efd3b6d70
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a signer key with no code through setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  file: contracts/multisig/MultiSigWallet.sol
  line: 158
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: power
  source: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  file: contracts/multisig/MultiSigWallet.sol
  lines:
  - 159
  - 161
  has: if (signaturesNeeded == 0 || signaturesNeeded > r.length) {
  says: the recovered address must hold a stored signing power, else the call reverts
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  file: contracts/multisig/MultiSigWallet.sol
  line: 196
  has: function setSigner(address signer, uint8 signaturesNeeded) external authorized {
  says: setSigner sets a signer's power, guarded by authorized
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  file: contracts/multisig/MultiSigWallet.sol
  line: 218
  has: if (signers(msg.sender) != 1) revert Multisig_UnauthorizedSender(msg.sender);
  says: any caller with power 1 (or the wallet itself) may call setSigner directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nocode
  source: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  file: contracts/multisig/MultiSigWallet.sol
  line: 204
  has: if (Address.isContract(signer) || signer == address(0x0) || signer == address(this)) {
  says: a new signer that is a contract is refused
  for:
  - action
  - evidence-2
  - what
- id: iscontract
  source: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  file: contracts/utils/Address.sol
  line: 33
  has: return account.code.length > 0;
  says: any code at the address, a delegation included, counts as a contract
  for:
  - action
  - evidence-2
  - what
- id: count
  call: '0xb802b54f8c8a16e68cf136bdd556d949710614e7'
  fn: signerCount()(uint16)
  is: '1'
  says: the wallet has one signer
  for:
  - what
  - whose
- id: power1
  call: '0xb802b54f8c8a16e68cf136bdd556d949710614e7'
  fn: signers(address)(uint8)
  args:
  - '0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9'
  is: '1'
  says: the recovered key is a signer with power 1
  for:
  - justification
  - what
  - whose
- id: deleg
  code: '0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9'
  is: delegation
  target: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: tx
  tx: '0x46cab2b25ba4dc61e157659484d849ff2bdaecf53f232df29a5813a9ee8c4948'
  to: '0xb802b54f8c8a16e68cf136bdd556d949710614e7'
  ok: true
  says: a signed execute to this wallet succeeded
  for:
  - evidence-3
- id: no1271
  bytecode: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
- id: no1271b
  bytecode: '0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b802b54f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One-signer multisig clone: its signer holds only a 7702 delegation; if it takes real code its signatures
    stop counting, but it keeps power 1 and can call setSigner directly (new signers must have no code). PQ-17,
    INFORMATIONAL. Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute needs ecrecover signers with stored power (MultiSigWallet.sol:158-161); the only signer, power 1, can call setSigner directly (196, 218); new signers must have no code (204)"
  claims: "88ba70c63663c5d5d963dfe322c781037f54564a61f03616cf342d9a3882f91d"
related: []
---

## What happens

This wallet has one signer and runs a transaction when an ECDSA signature recovers to a stored signer key. If the signer's account takes real code, its signatures stop counting; it can still call setSigner directly to add a key without code. Its current EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95#code) recovers each signature with ecrecover and requires a stored signing power; there is no ERC-1271 path.
- [setSigner](https://etherscan.io/address/0xf4c4c02fe590548ba2fcc42e832be2a25ddc6c95#code) can be called by a signer of power 1 or the wallet itself, and refuses any address with code.
- [A signed execute](https://etherscan.io/tx/0x46cab2b25ba4dc61e157659484d849ff2bdaecf53f232df29a5813a9ee8c4948) shows the wallet in use by signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of MultiSigWalletMaster. execute (MultiSigWallet.sol, lines 95-103) hashes the transaction and calls verifySignatures (lines 151-167), which recovers each signature with ecrecover (line 158) and requires signers(signer) to be nonzero and at most the number of signatures (lines 159-161). At the block signerCount is 1 and the recovered key 0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9 has power 1; it holds an EIP-7702 delegation, which still recovers under EIP-8151. If that account takes real code, ecrecover returns nothing for it and execute reverts. setSigner (lines 196-201) is guarded by authorized (line 218): msg.sender must have power 1, so the signer account can call it directly even after it has real code, with no signature. _setSigner (line 204) refuses any address whose code length is nonzero (Address.sol line 33), so the replacement must be a key with no code, not even a delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the implementation's runtime code contains neither 1626ba7e nor 0b135d3f, and the source has no isValidSignature.
- Ruled out: an unused implementation: this address is an initialized clone with a signer and a successful signed execute (tx 0x46cab2b2...).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all remaining gas (line 158).
- Ruled out: the family replay 0x14ba7be9... calls another copy (0x4bb3c05d...), not this address, and is not in the study's replay record, so it is not cited.
- Ruled out: a lock: the signer keeps power 1 after migrating and can call setSigner directly, so the wallet is recoverable without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
