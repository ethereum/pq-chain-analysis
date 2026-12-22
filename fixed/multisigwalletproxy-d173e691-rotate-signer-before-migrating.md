---
id: multisigwalletproxy-d173e691-rotate-signer-before-migrating
format: 2
title: Multisig wallet refuses owners whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code, and the owners can replace a key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  name: MultiSigWalletProxy
  code: verified
  code_url: https://etherscan.io/address/0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7#code
  proxy_of: '0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  copies: 8
  family: 978e51eba7d5dcb5a60428d7d2da20f9
value:
  usd: 21
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace an owner's key with ownerSetup, signed by the wallet, before moving that owner's account to real
  code.
evidence_level: source
checks:
- id: slot0
  storage: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  slot: '0x0'
  is: '0x00000000000000000000000006b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  says: the proxy's singleton slot holds the MultiSigWalletV2 implementation
  for:
  - proxy_of
- id: proxysrc
  source: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  file: contracts/multisig/MultiSigWalletProxy.sol
  line: 14
  has: return singleton;
  says: the proxy delegates to the address in its singleton slot
  for:
  - proxy_of
- id: version
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: VERSION()(string)
  is: 1.0.1
  says: the wallet answers with the implementation's version 1.0.1
  for:
  - proxy_of
- id: ecdsa
  source: '0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  file: contracts/multisig/BaseMultiSigWallet.sol
  line: 124
  has: currentOwner = ECDSA.recover(txHash, v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  file: contracts/multisig/BaseMultiSigWallet.sol
  line: 125
  has: _check(currentOwner != address(0) && _isOwner(currentOwner), 105);
  says: every recovered address must be a stored owner
  for:
  - evidence-1
  - what
- id: adminpass
  source: '0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  file: contracts/multisig/BaseMultiSigWallet.sol
  lines:
  - 141
  - 142
  has: _check(_validatorSigCount >= validatorThreshold && _operatorCount >= operatorThreshold, 106);
  says: enough admin signatures pass; otherwise the validator and operator thresholds must be met
  for:
  - what
- id: exec
  source: '0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  file: contracts/multisig/BaseMultiSigWallet.sol
  line: 71
  has: checkSignature(txHash, signatures);
  says: every execTransaction checks the owners' signatures
  for:
  - action
  - what
- id: rotate
  source: '0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  file: contracts/multisig/base/OwnerManager.sol
  lines:
  - 109
  - 116
  has: function ownerSetup(
  says: ownerSetup replaces the owner set and thresholds
  for:
  - action
  - evidence-2
  - justification
- id: onlyself
  source: '0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7'
  file: contracts/multisig/base/OnlySelf.sol
  line: 11
  has: if (msg.sender != address(this)) {
  says: ownerSetup can only be called by the wallet itself, through a signed execTransaction
  for:
  - action
  - evidence-2
  - justification
- id: owners
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: walletAdmins(uint256)(address)
  args:
  - 0
  is: '0xf22386da1a906a586Ffaf176c9E38A282584ae6B'
  says: the wallet's admin
  for:
  - what
  - whose
- id: owner-op
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: walletOperators(uint256)(address)
  args:
  - 0
  is: '0x396656E13098632264748C8b08994031844f61A9'
  says: the wallet's operator
  for:
  - what
- id: owner-val
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: walletValidators(uint256)(address)
  args:
  - 0
  is: '0x56083E333A23eD70Ba8fAbBa11490407FBC939c4'
  says: the wallet's validator
  for:
  - what
- id: counts
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: adminCount()(uint256)
  is: '1'
  says: there is one admin
  for:
  - notes
- id: t-admin
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: adminThreshold()(uint256)
  is: '1'
  says: one admin signature is enough
  for:
  - what
- id: t-op
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: operatorThreshold()(uint256)
  is: '1'
  says: otherwise one operator signature is needed
  for:
  - what
- id: t-val
  call: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  fn: validatorThreshold()(uint256)
  is: '1'
  says: and one validator signature
  for:
  - what
- id: admin-code
  code: '0xf22386da1a906a586ffaf176c9e38a282584ae6b'
  is: empty
  says: the admin account has no code at the block
  for:
  - notes
- id: operator-code
  code: '0x396656e13098632264748c8b08994031844f61a9'
  is: empty
  says: the operator account has no code at the block
  for:
  - notes
- id: validator-code
  code: '0x56083e333a23ed70ba8fabba11490407fbc939c4'
  is: empty
  says: the validator account has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  is: '11546676892245479'
  says: the wallet holds about 0.0115 ETH
  for:
  - whose
- id: goldzip
  call: '0x69af64f409c08e9076bf7f3ed9db3a7409717161'
  fn: owner()(address)
  is: '0xD173E69192b9Ff22069Aa913Ef6E6e94B19F0778'
  says: the wallet is the owner of the GoldZip token contract
  for:
  - what
- id: goldzip-name
  call: '0x69af64f409c08e9076bf7f3ed9db3a7409717161'
  fn: name()(string)
  is: 'GoldZip '
  says: the contract the wallet owns is named GoldZip
  for:
  - what
- id: usetx
  tx: '0x5e46309c7e9e59eb3270789e817276325353cf71178e516c1b6306c166660bd8'
  to: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  ok: true
  says: a transaction to the wallet succeeded
  for:
  - evidence-3
- id: uselog
  logs: '0xd173e69192b9ff22069aa913ef6e6e94b19f0778'
  topic: '0xdc29884a71d2bb98d3c53dc09718be05c7bfd142b7773a5c5cf2517629290ac0'
  from: 23231220
  to: 23231220
  count: 1
  says: the wallet emitted ExecutionSuccess in that block, so a signed execTransaction ran
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0xf22386da1a906a586ffaf176c9e38a282584ae6b'
  is: 0
  says: the admin account has a nonce of 0 and signs off chain
  for:
  - notes
- id: operator-nonce
  nonce: '0x396656e13098632264748c8b08994031844f61a9'
  is: 0
  says: the operator account has a nonce of 0 and signs off chain
  for:
  - notes
- id: validator-nonce
  nonce: '0x56083e333a23ed70ba8fabba11490407fbc939c4'
  is: 0
  says: the validator account has a nonce of 0 and signs off chain
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d173e691, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MultiSigWalletProxy (implementation 0x06b7c146, VERSION 1.0.1): transactions need ECDSA signatures
    (OpenZeppelin 5.1.0, no ERC-1271) from stored owners, the admin alone or operator plus validator; ownerSetup,
    callable only by the wallet, replaces owners. Moved from signer-upgrade-only to PQ-17 rotate-signer-before-migrating,
    INFORMATIONAL. Refuter agrees; verify_card accepted. The wallet owns the GoldZip token contract.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature recovers with OZ 5.1.0 ECDSA and requires stored owners (ecdsa, isowner); ownerSetup, callable only by the wallet, replaces them (rotate, onlyself)"
  claims: "89e9fe47fb613afd3ebc5f33c07378f1aa1a22c336ae2390846243b474e9b379"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This multisig wallet runs a transaction only when its stored owners sign it with ECDSA: its admin alone, or its operator and its validator together. An owner whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The wallet owns the GoldZip token contract.

## Evidence

- [checkSignature](https://etherscan.io/address/0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7#code) recovers each signature with ECDSA and requires a stored owner.
- [ownerSetup](https://etherscan.io/address/0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7#code) replaces the owners, and only the wallet itself can call it.
- [A signed transaction](https://etherscan.io/tx/0x5e46309c7e9e59eb3270789e817276325353cf71178e516c1b6306c166660bd8) executed through the wallet.

## Reviewer notes

### Mechanism

The address is a minimal proxy (MultiSigWalletProxy) that delegates every call to the singleton in storage slot 0, 0x06b7c1460154a4d0cf79954298d6ba8d5b2d38f7 (MultiSigWalletV2, VERSION 1.0.1, verified). execTransaction (MultiSigWalletV2.sol line 31) calls _execTransaction, which marks the nonce used and calls checkSignature (BaseMultiSigWallet.sol line 71). checkSignature recovers every 65-byte signature with OpenZeppelin ECDSA 5.1.0 (line 124), which calls ecrecover only, and requires a stored owner (line 125). If the admin signatures reach adminThreshold the check passes; otherwise the validator and operator thresholds must be met (lines 141-142). At the block there is one admin, one operator and one validator, each threshold 1; all three owners are accounts with no code and a nonce of 0, so they sign off chain. ownerSetup (OwnerManager.sol lines 109-116) replaces the whole owner set and thresholds and is onlySelf, so it runs through a signed execTransaction. No guard (pause, window) blocks execTransaction; setup cannot run again because adminThreshold is 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: checkSignature calls ECDSA.recover only (line 124), and the library is OpenZeppelin ECDSA 5.1.0, not SignatureChecker; the source has no isValidSignature.
- Ruled out: a direct path without a signature (PQ-19): the wallet has no approveHash or owner-call path; execTransaction always runs checkSignature (line 71), so this is not a signed shortcut.
- Ruled out: signer-upgrade-only, the old root issue: the owners are replaced by ownerSetup without an upgrade, so the issue is rotate-signer-before-migrating.
- Ruled out: a failure under EIP-8151 alone: recovery is through the ecrecover precompile with all remaining gas forwarded (ECDSA.sol line 148), and the dossier lists no replays; no transaction called the wallet in the 90 days before the block.
- Ruled out: other addresses running this code: the dossier lists no copies by address; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
