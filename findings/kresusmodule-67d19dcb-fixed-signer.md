---
id: kresusmodule-67d19dcb-fixed-signer
format: 2
title: Kresus vault guardian actions fail if the guardian's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Owners and trustees submit the fixed guardian key's signature and cannot make it vouch once its account
  takes real code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  name: KresusModule
  code: verified
  code_url: https://etherscan.io/address/0x67d19dcba2fb36fc664568d047d5af5a4a146a56#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the guardian key's account free of real code, or deploy a module with a replaceable guardian key,
  before it migrates.
evidence_level: source
checks:
- id: immutable
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  lines:
  - 17
  - 32
  has: address public immutable kresusGuardian;
  says: kresusGuardian is immutable and set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/common/Utils.sol
  line: 32
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: every signature is recovered with ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: zero
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/common/Utils.sol
  line: 33
  has: 'require(recoveredAddress != address(0), "U: ecrecover returned 0");'
  says: a recovery that returns no address reverts the call
  for:
  - evidence-2
  - justification
  - what
- id: kwgreq
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  lines:
  - 114
  - 143
  has: Signature.KWG
  says: lock, enable, disable and executeBequeathal require the KWG signature
  for:
  - evidence-1
  - justification
  - what
- id: kwg
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  lines:
  - 205
  - 212
  has: return signer0 == kresusGuardian;
  says: the KWG branch accepts the recovered signer only when it equals kresusGuardian
  for:
  - evidence-1
  - what
- id: ownerbranch
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  lines:
  - 199
  - 200
  has: return signer0 == IVault(_vault).owner();
  says: the owner option compares the recovered signer with the vault owner
  for:
  - what
- id: hgbranch
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  lines:
  - 202
  - 203
  has: return _storage.isHumanGuardian(_vault, signer0);
  says: the HG option checks the recovered signer against the human guardian
  for:
  - what
- id: kbgbranch
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  lines:
  - 205
  - 210
  has: return _storage.isKbg(_vault, signer0);
  says: the KBG option checks the recovered signer against the stored KBG
  for:
  - what
- id: exec
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusRelayer.sol
  lines:
  - 45
  - 52
  has: function execute(
  says: execute is external with no access modifier, so the vault's owner or trustee sends the call that carries the
    guardian key's signature
  for:
  - action
  - justification
  - what
- id: disabled
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  lines:
  - 94
  - 101
  has: methodId == SecurityManager.enable.selector,
  says: a disabled vault takes only bequeathal, multiCall and enable, and enable needs the guardian key (lines 137-143)
  for:
  - justification
  - what
- id: bequeath
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/SecurityManager.sol
  lines:
  - 165
  - 166
  has: resetVault(_vault, trustee, _newKbg);
  says: executeBequeathal makes the vault's trustee its new owner
  for:
  - justification
  - what
- id: selfcall
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusRelayer.sol
  lines:
  - 104
  - 110
  has: address(this).call(_data)
  says: execute runs the chosen vault action on the module itself
  for:
  - what
- id: caller
  call: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  fn: execute(address,bytes,uint256,bytes)
  args:
  - '0x2d3bd435dec293cac7d455a88179660cffbc8820'
  - '0xf435f5a70000000000000000000000002d3bd435dec293cac7d455a88179660cffbc8820'
  - 0
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'KR: Invalid Signatures'
  says: a call from a plain address reaches the signature check and fails only on the empty signature
  for:
  - action
  - justification
- id: vault-auth
  call: '0x2d3bd435dec293cac7d455a88179660cffbc8820'
  fn: authorised(address)(bool)
  args:
  - '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  is: true
  says: a vault still authorises this module at the block
  for:
  - evidence-3
- id: log-exec
  logs: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  topic: '0x7da4525a280527268ba2e963ee6c1b18f43c9507bcb1d2560f652ab17c76e90a'
  from: 19574221
  to: 19574221
  count: 1
  has: 2d3bd435dec293cac7d455a88179660cffbc8820
  says: the module emitted TransactionExecuted for the vault at block 19,574,221
  for:
  - evidence-3
- id: tx-exec
  tx: '0x44a7a8e69d0766f56b81d2960d77e5cc2333c1a3d4ae01a254846dba4e461c17'
  to: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  ok: true
  says: the transaction to the module succeeded
  for:
  - evidence-3
- id: guardian-code
  code: '0x7bf09a75da7e88977150f452135ead9c90729cbd'
  is: empty
  says: the guardian key's account has no code at the block
  for:
  - notes
- id: guardian-nonce
  nonce: '0x7bf09a75da7e88977150f452135ead9c90729cbd'
  is: 0
  says: the guardian key has sent no transaction itself
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 recovers only empty code or an EIP-7702 delegation, and lets an account vouch from
    its own code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vaultcomment
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  line: 13
  has: Single module for Kresus vault.
  says: the source names this the single module for Kresus vaults
  for:
  - what
- id: guardiancomment
  source: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  file: contracts/modules/KresusModule.sol
  line: 22
  has: default guardian of kresus for recovery and unblocking
  says: the source calls kresusGuardian Kresus's default guardian
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x67d19dcba2fb36fc664568d047d5af5a4a146a56'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67d19dcb, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: KresusModule: execute (KresusRelayer.sol 45-111) is external with no access modifier; it derives
    the sign hash and validateSignatures (KresusModule.sol 182-213) recovers signer0 with ecrecover (Utils.sol 17-35,
    reverts on zero); lock, enable, disable and executeBequeathal pick Signature.KWG (114-143) and the KWG branch
    requires signer0 == kresusGuardian (212). kresusGuardian is immutable and written only in the constructor (17,
    24-33); no ERC-1271 path for it (the module''s isValidSignature answers for the vault owner), the EIP-1967 slot
    is empty and there is no upgrade selector. A vault 0x2d3b...8820 still authorises the module and its execute
    ran a successful vault action at block 19,574,221 (tx 0x44a7...1c17). The guardian key has no code and nonce
    0 at the block. PQ-17 INFORMATIONAL migration notice, impact liveness, covered by the amended vouch: execute
    has no caller restriction, so the guardian key''s account can send the checking transaction itself and vouch;
    no unfixed. Fix: make the guardian''s account vouch or deploy a module with a replaceable guardian key. Refuter
    r-67d19dcb agreed; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is permissionless, so the fixed guardian can send the check itself and vouch; kresusGuardian is immutable and recovery reverts on zero; no proxy or upgrade; no other card covers it."
  claims: "23b21926d39011ce35f1c88f79dbdd54350ab947bdc02e0c7c380f31e4a5a177"
- who: "skylenet:T-01a2a44f-7f75-7040-a862-5c44fb9e7998, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: third-party holds: enable and executeBequeathal need the immutable kresusGuardian (KresusModule.sol 94-101, 137-143, 212); the owner or trustee loses and cannot make that key vouch"
  claims: "56ab4ad3e1138bf800fe96a378f5d5fc544668447c4f573a64f437c710770b84"
related: []
---

## What happens

Kresus vaults act through this module. Its guardian key is fixed in code and must sign to lock, disable, enable or bequeath a vault. If its account takes real code, the check reverts: owners cannot re-enable a vault, trustees cannot inherit one, and neither can make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x67d19dcba2fb36fc664568d047d5af5a4a146a56#code) fixes kresusGuardian in the constructor and accepts it for lock, enable, disable and executeBequeathal.
- [Signature recovery](https://etherscan.io/address/0x67d19dcba2fb36fc664568d047d5af5a4a146a56#code) calls ecrecover and reverts when it returns no address, so a guardian account with real code cannot sign.
- A vault still authorises this module at the block, and a [transaction](https://etherscan.io/tx/0x44a7a8e69d0766f56b81d2960d77e5cc2333c1a3d4ae01a254846dba4e461c17) ran a vault action through execute.

## Reviewer notes

### Mechanism

KresusModule is a module for Kresus vaults. execute (KresusRelayer.sol 45-111) is external and takes the vault, call data, nonce and signatures; it derives the sign hash, picks the signer class with getRequiredSignatures (KresusModule.sol 71-145), and checks it with validateSignatures (182-213). That recovers signer0 through Utils.recoverSigner (Utils.sol 17-35), which calls ecrecover and requires a non-zero result. lock, enable, disable and executeBequeathal pick Signature.KWG (KresusModule.sol 114-116, 137-143), and the KWG branch returns signer0 == kresusGuardian (212). kresusGuardian is immutable and written only in the constructor (17, 24-33). When the recovered account has real code, ecrecover returns no address and recoverSigner reverts, so the guardian's signatures are refused. Owner, human guardian and KBG signatures are also checked with ecrecover (199-210), but those keys are stored in the vault or in the storage contract, not in this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for the signer: validateSignatures only recovers with ecrecover and compares addresses (KresusModule.sol 193-212); the module's isValidSignature answers for the vault owner, not the guardian (TransactionManager.sol 110-122).
- Ruled out: No function replaces the guardian key: kresusGuardian is immutable and the constructor is its only write (KresusModule.sol 17, 32); the EIP-1967 implementation slot is empty and the runtime code has no upgradeTo selector.
- Ruled out: Not an unused implementation: the module is not a proxy; a vault 0x2d3bd435dec293cac7d455a88179660cffbc8820 still authorises it at the block and its execute ran a successful vault action at block 19,574,221 (transaction 0x44a7a8e69d0766f56b81d2960d77e5cc2333c1a3d4ae01a254846dba4e461c17).
- Ruled out: Covered by the vouch: the one who loses is the vault's owner or trustee, not Kresus. A disabled vault takes only bequeathal, multiCall and enable (KresusModule.sol 94-101), enable and executeBequeathal need the guardian key (137-143), and executeBequeathal makes the trustee the owner (SecurityManager.sol 165-166). The owner or trustee sends execute (KresusRelayer.sol 45-52) and cannot make the fixed key's account vouch; Kresus loses nothing: unfixed third-party. Unlock needs only the vault's KBG when one signature is given (205-210), so a locked vault is not held by this key.
- Ruled out: The guardian key is an empty account at the block (no code, nonce 0), so it has not moved to real code; the card is a migration notice.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: `unfixed: third-party` added (still INFORMATIONAL, migration notice): the vault's owner or trustee loses enable and bequeathal and cannot make the fixed key vouch, while Kresus loses nothing (second reading #4883).
