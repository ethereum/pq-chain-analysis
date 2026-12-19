---
id: avomfamanager-27a26e2f-rotate-signer-before-migrating
format: 2
title: Avocado MFA approvals stop if the MFA key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the MFA key moves to real code, and the owner can list a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  name: AvoMFAManager
  code: verified
  code_url: https://etherscan.io/address/0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f#code
  proxy_of: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x99a73a3cc7965bae8024e0707332327e8e1fa656'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 438
impact: liveness
action: List a new MFA signer with toggleSigner, and remove the old one, before the MFA key's account takes real
  code.
evidence_level: executed
checks:
- id: recover
  source: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  file: contracts/AvoMFAManager.sol
  line: 130
  has: address signer_ = ECDSA.recover(hash_, signature_);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: listed
  source: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  file: contracts/AvoMFAManager.sol
  line: 132
  has: if (!signers[signer_]) revert AvoMFAManager__UnauthorizedSigner();
  says: the recovered signer must be in the stored signers list
  for:
  - evidence-1
  - what
- id: required
  source: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  file: contracts/AvoMFAManager.sol
  line: 128
  has: if (avoWallet_.requiredSigners() < 2) revert AvoMFAManager__Unauthorized();
  says: the calling Avocado wallet must need at least two signers
  for:
  - what
- id: toggle
  source: '0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f'
  file: contracts/AvoMFAManager.sol
  lines:
  - 144
  - 148
  has: function toggleSigner(address signer_, bool allowed_) public onlyOwner validAddress(signer_) {
  says: the owner adds or removes a signer in the stored list
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-on
  call: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  fn: signers(address)(bool)
  args:
  - '0x3cb36b4af68265acaa1e39a9ae613a1dea675455'
  is: true
  says: the key recovered in real transactions is listed at the block
  for:
  - what
- id: signer-code
  code: '0x3cb36b4af68265acaa1e39a9ae613a1dea675455'
  is: empty
  says: the MFA key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  fn: owner()(address)
  is: '0x91ffc68d5021a08b54e5bc9903cac640ac271f0b'
  says: the owner that can call toggleSigner
  for:
  - action
  - evidence-3
  - what
- id: setter-call
  call: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  fn: toggleSigner(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x91ffc68d5021a08b54e5bc9903cac640ac271f0b'
  is: ''
  says: a call from the owner listing a new signer succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: stranger-call
  call: '0x27a26e2f1cad33cd0389a85ab09a6b4f169bc34f'
  fn: toggleSigner(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: a call from another address reverts
  for:
  - evidence-3
- id: confirmations
  call: '0x91ffc68d5021a08b54e5bc9903cac640ac271f0b'
  data: '0x587d8127'
  is: '0000000000000000000000000000000000000000000000000000000000000003'
  says: the owner contract requires three confirmations (REQUIRED_CONFIRMATIONS)
  for:
  - what
- id: owner-s1
  call: '0x91ffc68d5021a08b54e5bc9903cac640ac271f0b'
  data: '0x50901a89'
  is: 00000000000000000000000046796a42be4184337d98f691d8fe2202f9347b23
  says: SIGNER_1 of the owner contract
  for:
  - notes
- id: owner-s6
  call: '0x91ffc68d5021a08b54e5bc9903cac640ac271f0b'
  data: '0xb009345a'
  is: 000000000000000000000000e866ece4bbd0ac75577225ee2c464ef16dc8b1f3
  says: SIGNER_6 of the owner contract
  for:
  - notes
- id: s4-nonce
  nonce: '0xa7615cd307f323172331865181dc8b80a2834324'
  min: 2000
  says: SIGNER_4 of the owner contract has sent transactions
  for:
  - notes
- id: tx
  tx: '0x2765848d6553e32f8ba12d147dd7f64333ac7ff9293a20b4304a5bfb88430b24'
  to: '0x46978cd477a496028a18c02f07ab7f35edba5a54'
  ok: true
  says: a real Avocado wallet transaction, through the forwarder, that succeeded
  for:
  - evidence-2
  - whose
- id: replay-8151
  replay: '0x2765848d6553e32f8ba12d147dd7f64333ac7ff9293a20b4304a5bfb88430b24'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the transaction still succeeds
  for:
  - evidence-2
  - justification
- id: replay-code
  replay: '0x2765848d6553e32f8ba12d147dd7f64333ac7ff9293a20b4304a5bfb88430b24'
  run: eip8151_signer_code
  ok: false
  says: with real code at the MFA key's account the transaction reverts
  for:
  - evidence-2
  - what
  - whose
- id: replay-deleg
  replay: '0x2765848d6553e32f8ba12d147dd7f64333ac7ff9293a20b4304a5bfb88430b24'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the MFA key's account it succeeds
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27a26e2f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AvoMFAManager proxy (runs 0x407b47d8). It accepts only an ECDSA signature from a listed MFA key,
    and its owner, a confirm-based multisig needing 3 of 6 signers (all with sent transactions), can replace that
    key with toggleSigner; a call from the owner succeeds at the block. So it is rotate-signer-before-migrating
    (PQ-17), INFORMATIONAL, as the lead ruled on #661. Evidence executed: the replay of an Avocado wallet transaction
    that names this manager as a signer fails only when code is put at the MFA key 0x3cb36b4a, and passes under
    EIP-8151 alone. The refuter agreed. project empty.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and listed show ECDSA-only MFA keys; toggle, setter-call and stranger-call show the owner alone can list a new key at the block"
  claims: "273f96de6527e8076009f10d5e8e5acbe41d644de93d29cbeb8c26c3f2281d30"
related: []
---

## What happens

This manager approves transactions of Avocado wallets that need two or more signers when a listed MFA key signs with ECDSA. If that key's account takes real code, approvals fail; an EIP-7702 delegation keeps working. The owner, a 3-of-6 multisig, can list a new key first.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f#code) recovers the signer with ECDSA and requires it to be in the signers list.
- [A real wallet transaction](https://etherscan.io/tx/0x2765848d6553e32f8ba12d147dd7f64333ac7ff9293a20b4304a5bfb88430b24) using this manager reverts when the MFA key's account has real code.
- [toggleSigner](https://etherscan.io/address/0x407b47d8ebca068d6eab6c2cd2cf984bedb5242f#code) lets the owner add or remove an MFA signer.

## Reviewer notes

### Mechanism

An Avocado multisig that lists this proxy as a signer asks it through ERC-1271. isValidSignature (AvoMFAManager.sol, lines 125-135) requires the calling wallet to need at least two signers, recovers the signer with OpenZeppelin ECDSA.recover (which reverts when the recovery returns zero) and requires signers[signer] to be true. The one key recovered in real transactions, 0x3cb36b4a...5455, is listed at the block and has no code. Under EIP-8151 a recovery of an account with real code returns nothing, so the call reverts and the wallet loses the MFA approval. toggleSigner (lines 144-149) is onlyOwner; a call from the owner 0x91ffc68d...1f0b adding a new signer succeeds at the block, a call from another address reverts. The owner is a contract that names six signer accounts (SIGNER_1 to SIGNER_6) and requires three confirmations; all six have sent transactions (nonces 2 to 2,270), two of them carry EIP-7702 delegations. The proxy admin 0x99a73a3c...6656 can also upgrade the implementation. isValidSignature does not check the pause flag; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an MFA signer with code: isValidSignature has only ECDSA.recover (lines 125-135).
- Ruled out: signer-upgrade-only: the signers mapping is changed by toggleSigner, which the live owner can call (the eth_call from the owner succeeds), so no upgrade is needed.
- Ruled out: breaks by itself: the replay of the same transaction under EIP-8151 alone succeeds; it fails only when the MFA key has real code, and succeeds with an EIP-7702 delegation.
- Ruled out: other steps checking the same key: the replay puts code only at 0x3cb36b4a...5455, which signs only for this manager; the transaction input names this manager as a signer.
- Ruled out: unused proxy: 438 transactions called it in the 90 days to the block, and 54 recoveries in the two-week window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
