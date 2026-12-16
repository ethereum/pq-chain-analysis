---
id: multisigwalletmaster-72cc87fa-rotate-signer-before-migrating
format: 2
title: Wallet's only signer stops signing once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if its signer moves to real code; the signer can add a new key with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72cc87fa79529c6ad70cd849cb8fded94e071331'
  name: MultiSigWalletMaster
  code: verified
  code_url: https://etherscan.io/address/0xf180206b2b17aa104366a8d43d7966c25f25d82a#code
  proxy_of: '0xf180206b2b17aa104366a8d43d7966c25f25d82a'
  copies: 3
  family: 9d655cadfd7b1f2f3beaaa10829ba1fc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf180206b2b17aa104366a8d43d7966c25f25d82a'
  file: contracts/multisig/MultiSigWallet.sol
  line: 159
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: need
  source: '0xf180206b2b17aa104366a8d43d7966c25f25d82a'
  file: contracts/multisig/MultiSigWallet.sol
  lines:
  - 160
  - 162
  has: if (signaturesNeeded == 0 || signaturesNeeded > r.length) {
  says: a recovered address that is not a stored signer, or whose required count is not met, reverts
  for:
  - evidence-1
  - what
- id: exec
  source: '0xf180206b2b17aa104366a8d43d7966c25f25d82a'
  file: contracts/multisig/MultiSigWallet.sol
  lines:
  - 96
  - 100
  has: address[] memory found = verifySignatures(transactionHash, v, r, s);
  says: execute checks the signatures before it calls the target
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xf180206b2b17aa104366a8d43d7966c25f25d82a'
  file: contracts/multisig/MultiSigWallet.sol
  lines:
  - 197
  - 202
  has: function setSigner(address signer, uint8 signaturesNeeded) external authorized {
  says: setSigner sets a signer's power, adding or removing it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0xf180206b2b17aa104366a8d43d7966c25f25d82a'
  file: contracts/multisig/MultiSigWallet.sol
  line: 219
  has: if (signers(msg.sender) != 1) revert Multisig_UnauthorizedSender(msg.sender);
  says: 'setSigner is open to a caller of power 1: a single signer calling directly, or the wallet itself'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x72cc87fa79529c6ad70cd849cb8fded94e071331'
  fn: signers(address)(uint8)
  args:
  - '0x5c157f039dceaa039bc33aa9f003a59390267644'
  is: '1'
  says: this account is a signer of power 1
  for:
  - action
  - what
- id: count
  call: '0x72cc87fa79529c6ad70cd849cb8fded94e071331'
  fn: signerCount()(uint16)
  is: '1'
  says: the wallet has exactly one signer
  for:
  - what
- id: scode
  code: '0x5c157f039dceaa039bc33aa9f003a59390267644'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: nonce
  call: '0x72cc87fa79529c6ad70cd849cb8fded94e071331'
  fn: nextNonce()(uint128)
  is: '170141183460469231731687303715884105729'
  says: the next nonce is 2^127+1, so no transaction has been executed
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72cc87fa79529c6ad70cd849cb8fded94e071331'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-72cc87fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''must add a new key before'' is too strong; setSigner is authorized by msg.sender, so
    a migrated signer whose code can make calls can still add a codeless key afterwards; the card should say adding
    it first is the safe order, and that afterwards only a direct call from the new code restores signing (the card
    was edited after this answer)'
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigWalletMaster clone with one signer, an account without code; transactions need its ECDSA
    signature. Nothing breaks unless that signer moves to code: migration notice, LOW to INFORMATIONAL, PQ-17, impact
    liveness. Action: add a new key with setSigner first. Correction after the refuter: the title said the signer
    must add a key before migrating; setSigner checks msg.sender''s power and needs no signature, so the migrated
    code can still add a key by a direct call. Title and What happens now say so; What happens shortened.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "db0616b30ace0a8d125c0b5a5f2e406704aefdf54029b6a86cb12f38e30ccc8d"
related: []
---

## What happens

This multisig wallet runs a transaction only with ECDSA signatures of its stored signers; it has one, an account without code. If that account takes real code, its signatures stop counting; only a setSigner call from that code can then add a key. It has run no transaction yet and holds no ETH.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xf180206b2b17aa104366a8d43d7966c25f25d82a#code) recovers each signature with ECDSA and reverts unless the address is a stored signer.
- [setSigner](https://etherscan.io/address/0xf180206b2b17aa104366a8d43d7966c25f25d82a#code) adds or removes a signer; a signer of power 1 may call it directly, or the wallet through execute.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of MultiSigWalletMaster. execute (MultiSigWallet.sol line 96) hashes the transaction and calls verifySignatures, which recovers each (v, r, s) with ecrecover (line 159) and reverts unless signers(recovered) is non-zero and at most the number of signatures (line 161); only then does it call the target (line 100). signers() reads the stored power mapping (line 180). setSigner (line 197) is guarded by authorized (line 219): msg.sender must have power 1, which is either a power-1 signer calling directly or the wallet itself through execute. _setSigner refuses an address with code (line 205), so a new signer must be an account without code when it is added. At block 26,438,999 signerCount is 1 and signers(0x5c157f039dceaa039bc33aa9f003a59390267644) is 1; that account has no code and nonce 0. nextNonce() is 2^127+1, so no execute has run. A signer that took real code would no longer recover; it could still call setSigner itself to add a new key, if its new code can make that call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: verifySignatures has none (lines 155-168); signers() only special-cases the wallet's own address (lines 176-181).
- Ruled out: a direct call that does what execute does: only setSigner is open to a signer's direct call, so the signer cannot move funds without a signature; it can only add a new key, which is the rotation in the action.
- Ruled out: a gas amount fixed in the code: ecrecover is called by Solidity with all remaining gas (line 159).
- Ruled out: the cross-chain sync receiver: _ccipReceive reverts on chain id 1 (MultichainWallet.sol line 27), so it cannot set signers here.
- Ruled out: unused implementation: this clone is initialized (slot 2 holds signerCount 1 and the initialized flag) with its own signer set at creation in transaction 0x5c107794b8bcee54fee8ada5caf9e2b2912a3c792b21ccc5914970feb5b95b53.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
