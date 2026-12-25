---
id: kresusmodule-67d19dcb-signer-key
format: 2
title: "Kresus vaults obey one guardian key fixed in this module"
status: confirmed
severity: MEDIUM
justification: "One forged key hands a vault to its trustee with a backup key the attacker names; owners can add a module."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  name: "KresusModule"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67d19dcba2fb36fc664568d047d5af5a4a146a56#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give vaults a module with a post-quantum guardian, and have owners switch to it."
evidence_level: source
checks:
- id: "immutable"
  source: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  file: "contracts/modules/KresusModule.sol"
  lines: [17, 32]
  has: "address public immutable kresusGuardian;"
  says: "kresusGuardian is immutable and set in the constructor"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "kwgreq"
  source: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  file: "contracts/modules/KresusModule.sol"
  lines: [114, 143]
  has: "Signature.KWG"
  says: "lock, enable, disable and executeBequeathal require the KWG signature"
  for:
  - evidence-1
- id: "kwg"
  source: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  file: "contracts/modules/KresusModule.sol"
  lines: [205, 212]
  has: "return signer0 == kresusGuardian;"
  says: "the KWG branch accepts the recovered signer only when it equals kresusGuardian"
  for:
  - evidence-1
- id: "bequeath"
  source: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  file: "contracts/modules/SecurityManager.sol"
  lines: [165, 166]
  has: "resetVault(_vault, trustee, _newKbg);"
  says: "executeBequeathal makes the vault's trustee its new owner"
  for:
  - evidence-2
  - what
- id: "bq-sig"
  source: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  file: "contracts/modules/KresusModule.sol"
  lines: [137, 142]
  has: "methodId == SecurityManager.executeBequeathal.selector"
  says: "passing a vault to its trustee needs only the Kresus guardian's signature"
  for:
  - evidence-2
  - what
- id: "vault-auth"
  call: "0x2d3bd435dec293cac7d455a88179660cffbc8820"
  fn: "authorised(address)(bool)"
  args: ["0x67d19dcba2fb36fc664568d047d5af5a4a146a56"]
  is: true
  says: "a vault still authorises this module at the block"
  for:
  - evidence-3
- id: "log-exec"
  logs: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  topic: "0x7da4525a280527268ba2e963ee6c1b18f43c9507bcb1d2560f652ab17c76e90a"
  from: 19574221
  to: 19574221
  count: 1
  has: "2d3bd435dec293cac7d455a88179660cffbc8820"
  says: "the module emitted TransactionExecuted for the vault at block 19,574,221"
  for:
  - evidence-3
- id: "tx-exec"
  tx: "0x44a7a8e69d0766f56b81d2960d77e5cc2333c1a3d4ae01a254846dba4e461c17"
  to: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  ok: true
  says: "the transaction to the module succeeded"
  for:
  - evidence-3
- id: "recover"
  source: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  file: "contracts/modules/common/Utils.sol"
  line: 32
  has: "address recoveredAddress = ecrecover(_signedHash, v, r, s);"
  says: "every signature is recovered with ecrecover"
  for:
  - what
- id: "addmod"
  source: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  file: "contracts/modules/KresusModule.sol"
  lines: [130, 135]
  has: "methodId == KresusModule.addModule.selector"
  says: "a vault adds a module on its backup guardian's signature"
  for:
  - notes
  - justification
  - action
- id: "no-upgrade"
  selector: "0x67d19dcba2fb36fc664568d047d5af5a4a146a56"
  fn: "upgradeTo(address)"
  absent: true
  says: "the runtime code has no upgradeTo selector"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the KWG branch accepts signer0 == kresusGuardian (212), an immutable set in the constructor; lock, enable, disable and executeBequeathal need only it; a vault still authorises the module"
  claims: "995cf3717652c1cb46990271d83595797a6c57915e518048348bf6b88fdadd76"
related:
- kresusmodule-67d19dcb-fixed-signer
---

## What happens

Kresus vaults act through this module, which obeys one ECDSA guardian key fixed in the code. A quantum attacker who derives it can lock a vault, or pass it to its trustee and name a new backup key, which can then approve transfers.

## Evidence

- The [verified source](https://etherscan.io/address/0x67d19dcba2fb36fc664568d047d5af5a4a146a56#code) fixes kresusGuardian in the constructor and accepts it for lock, enable, disable and executeBequeathal.
- [executeBequeathal](https://etherscan.io/address/0x67d19dcba2fb36fc664568d047d5af5a4a146a56#code) needs only the guardian's signature, and its caller names the new backup key.
- A vault still authorises this module at the block, and a [transaction](https://etherscan.io/tx/0x44a7a8e69d0766f56b81d2960d77e5cc2333c1a3d4ae01a254846dba4e461c17) ran a vault action through execute.

## Reviewer notes

### Mechanism

KresusModule is a module for Kresus vaults. execute (KresusRelayer.sol 45-111) is external and takes the vault, call data, nonce and signatures; it derives the sign hash, picks the signer class with getRequiredSignatures (KresusModule.sol 71-145), and checks it with validateSignatures (182-213). That recovers signer0 through Utils.recoverSigner (Utils.sol 17-35), which calls ecrecover and requires a non-zero result. lock, enable, disable and executeBequeathal pick Signature.KWG (KresusModule.sol 114-116, 137-143), and the KWG branch returns signer0 == kresusGuardian (212). kresusGuardian is immutable and written only in the constructor (17, 24-33). Owner, human guardian and KBG signatures are also checked with ecrecover (199-210), but those keys are stored in the vault or in the storage contract, not in this code. Rated MEDIUM (exposure rubric, step 3): vault owners have to add a new module, each for its own vault.

### Checks

- eth_getCode at block 26,700,000: 17,449 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x67d19dcba2fb36fc664568d047d5af5a4a146a56: verified, name KresusModule
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
