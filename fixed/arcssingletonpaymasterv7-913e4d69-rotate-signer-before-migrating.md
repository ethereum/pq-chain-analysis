---
id: arcssingletonpaymasterv7-913e4d69-rotate-signer-before-migrating
format: 2
title: 'ArcsSingletonPaymasterV7: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  name: ArcsSingletonPaymasterV7
  code: verified
  code_url: https://etherscan.io/address/0x913e4d699a4b6d90185b3388909a0b46929b6a57#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Before a signer's account moves to real code, use removeSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  file: src/ArcsSingletonPaymasterV7.sol
  line: 131
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: _validateVerifyingMode recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  file: src/ArcsSingletonPaymasterV7.sol
  line: 133
  has: bool isSignatureValid = signers[recoveredSigner];
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  file: lib/singleton-paymaster/src/base/MultiSigner.sol
  line: 43
  has: function removeSigner
  says: removeSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa5fb88a768dfc847b6871a8957f5b12f46fcbde8'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x4bce68d225af843a84f4bae7d424bd461e007bf69e9384f98fe7a08153534670'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: addsigner
  source: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  file: lib/singleton-paymaster/src/base/MultiSigner.sol
  line: 48
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: addSigner is called directly behind onlyAdminOrManager and recovers no signature
  for:
  - notes
- id: guard
  source: '0x913e4d699a4b6d90185b3388909a0b46929b6a57'
  file: lib/singleton-paymaster/src/base/ManagerAccessControl.sol
  line: 21
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender)) {
  says: onlyAdminOrManager checks only that msg.sender holds the admin or manager role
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
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the paymaster's admin or manager calls addSigner and removeSigner directly behind onlyAdminOrManager, a plain msg.sender role check (addsigner, setter, guard), and installs a new signer without any signature being recovered. No check shows a live admin or manager; this rests on the presumption that an admin is unable to act only when that is shown."
related: []
---

## What happens

ArcsSingletonPaymasterV7 checks an ECDSA signature in _validateVerifyingMode and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. removeSigner changes who may sign.

## Evidence

- [_validateVerifyingMode](https://etherscan.io/address/0x913e4d699a4b6d90185b3388909a0b46929b6a57#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [removeSigner](https://etherscan.io/address/0x913e4d699a4b6d90185b3388909a0b46929b6a57#code) changes who may sign; only a role holder can call it.
- Its latest signed [transaction](https://etherscan.io/tx/0x4bce68d225af843a84f4bae7d424bd461e007bf69e9384f98fe7a08153534670) on record recovered [0xa5fb…bde8](https://etherscan.io/address/0xa5fb88a768dfc847b6871a8957f5b12f46fcbde8), an account without code.

## Reviewer notes

### Mechanism

_validateVerifyingMode (src/ArcsSingletonPaymasterV7.sol, line 120) recovers a signer on line 131 and tests it on line 133 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. removeSigner (lib/singleton-paymaster/src/base/MultiSigner.sol, line 43) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-13, recovering 0xa5fb…bde8; 32 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addSigner and removeSigner replace the key by a direct caller-checked call.
