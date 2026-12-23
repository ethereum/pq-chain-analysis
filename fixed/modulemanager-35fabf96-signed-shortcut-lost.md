---
id: modulemanager-35fabf96-signed-shortcut-lost
format: 2
title: Argent wallet owners with real code lose relayed module upgrades here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a wallet's owner moves to real code, and that owner can still call upgrade directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  name: ModuleManager
  project: argent
  code: verified
  code_url: https://etherscan.io/address/0x35fabf968f57b3d533e60e2ca12b419b49c27985#code
  copies: 5
  family: 79f2e221c9dcccbaae06b3be8ac3fee8
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wallet owners whose accounts take real code to call upgrade directly instead of signing a relayed call.
evidence_level: source
checks:
- id: ecdsa
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  line: 308
  has: return ecrecover(_signedHash, v, r, s);
  says: the relayed call's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  lines:
  - 393
  - 396
  has: return isOwner(_wallet, signer);
  says: the recovered address must be the wallet's owner
  for:
  - evidence-1
  - justification
  - what
- id: is-owner
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  line: 128
  has: return _wallet.owner() == _addr;
  says: the owner is the address the wallet stores
  for:
  - evidence-1
  - what
- id: one-sig
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  lines:
  - 398
  - 400
  has: return 1;
  says: a relayed call needs exactly one signature
  for:
  - evidence-1
  - what
- id: execute-sig
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  lines:
  - 205
  - 211
  has: if(requiredSignatures == 0 || validateSignatures(_wallet, _data, signHash, _signatures)) {
  says: execute runs the relayed data only after the signature validates
  for:
  - evidence-1
  - what
- id: direct-owner
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  line: 81
  has: 'require(msg.sender == address(this) || isOwner(_wallet, msg.sender), "BM: must be an owner for the wallet");'
  says: onlyOwner accepts the module itself (a relayed call) or the wallet's owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  line: 729
  has: function upgrade(BaseWallet _wallet, Upgrader _upgrader) external onlyOwner(_wallet) {
  says: upgrade, which changes a wallet's modules, is guarded by onlyOwner
  for:
  - action
  - evidence-2
  - what
- id: init-emits
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  lines:
  - 98
  - 99
  has: emit ModuleInitialised(_wallet);
  says: init, callable only by the wallet, emits ModuleInitialised
  for:
  - what
- id: wallet-init-create
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  lines:
  - 613
  - 622
  has: Module(_modules[i]).init(this);
  says: a new wallet enables its starting modules with no registry check and calls init on each
  for:
  - what
- id: wallet-init-auth
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  line: 636
  has: Module(_module).init(this);
  says: a wallet calls init on each module it authorises later
  for:
  - what
- id: no-init-logs
  logs: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  topic: '0x9fcca3f73f85397e2bf03647abf243c20b753bd54463ff3cae74de2971c112fa'
  from: 7158175
  count: 0
  says: 'no ModuleInitialised event from deployment to the block: no wallet has enabled the module'
  for:
  - what
- id: registry-slot
  storage: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  slot: '0x0'
  is: '0x0000000000000000000000008ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  says: the module reads registry 0x8ff4...d8cc
  for:
  - evidence-3
- id: not-registered
  call: '0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  fn: isRegisteredModule(address)(bool)
  args:
  - '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  is: false
  says: the registry does not list this module
  for:
  - evidence-3
- id: register
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  line: 477
  has: function registerModule(address _module, bytes32 _name) external onlyOwner {
  says: the registry's owner can register a module
  for:
  - notes
- id: reg-owner
  call: '0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  fn: owner()(address)
  is: '0x19A5312E13F458e8aFE59C2c213b41243285F2Fd'
  says: the registry has an owner at the block
  for:
  - notes
- id: team
  source: '0x35fabf968f57b3d533e60e2ca12b419b49c27985'
  file: ModuleManager.sol
  line: 711
  has: '@author Julien Niset - <julien@argent.xyz>'
  says: the verified source names Argent
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-35fabf96, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof/reopened: the module is not closed; BaseWallet.init enables any module with no registry
    check and the registry owner, a live 1-of-3 multisig (nonce 198), can register it, so ''no wallet can add it''
    is false; file a notice that states no wallet has enabled it yet; disproof-read: the zero-ModuleInitialised
    read over the module''s whole life could not be re-run through the gateway (2,000-block log limit) (the card
    was edited after this answer)'
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Argent ModuleManager: a relayed upgrade needs the wallet owner''s ECDSA signature (execute, lines
    190-216); an owner whose account takes real code loses that relayed path but can still call upgrade directly
    (line 81). It is a signed shortcut lost, so the row moved from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost
    (PQ-19), INFORMATIONAL, and the old LOW goes. The reader''s scan found no ModuleInitialised event from deployment
    (7,158,175) to the block, so no wallet has ever enabled the module, and the author first drafted it as not in
    use. The refuter objected that BaseWallet.init (lines 613-622) enables any module with no registry check, and
    the registry owner can register it, so the module can still be enabled. The reader agreed: under patterns.md
    it keeps its finding and the card says it is dormant. verify_card accepts.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source and checks hold: execute (ModuleManager.sol:190-216) needs the ecrecover'd signer to be the wallet owner; upgrade (729) also accepts the owner directly (81); no ERC-1271, no event since deploy."
  claims: "d29c0f9aa66630c05b3065a678f80d7ec59ce653a6d2ef534ad1f1f5ae37dcbd"
related: []
---

## What happens

This Argent module changes a wallet's modules: its owner calls upgrade directly, or signs it with ECDSA for a relayer. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works, as does a direct call. No wallet has enabled the module since deployment.

## Evidence

- [execute](https://etherscan.io/address/0x35fabf968f57b3d533e60e2ca12b419b49c27985#code) recovers the relayed call's one signature with ECDSA and runs it only if it is the wallet's owner.
- [upgrade](https://etherscan.io/address/0x35fabf968f57b3d533e60e2ca12b419b49c27985#code) also accepts a direct call from the wallet's owner, with no signature.
- The [module registry](https://etherscan.io/address/0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc) this module reads does not list it as a registered module.

## Reviewer notes

### Mechanism

execute (RelayerModule) builds the signed hash, checks the nonce, and asks getRequiredSignatures, which OnlyOwnerModule fixes at 1. validateSignatures recovers that signature with ecrecover (recoverSigner) and compares it with the wallet's stored owner (BaseWallet.owner()). On a match the module calls itself with the relayed data. The function that call reaches is upgrade, whose onlyOwner modifier accepts the module itself or the owner as caller; addModule is strictOnlyOwner and init is onlyWallet, so neither runs through execute. Under EIP-8151 an owner whose account has real code recovers to nothing and the relayed upgrade is refused, but the owner can call upgrade directly. The module is dormant: a wallet calls its init on every authorisation (lines 621, 636), init emits ModuleInitialised (lines 98-99), and none was emitted from deployment (block 7,158,175) to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: the row's old root issue (a stored key to rotate before migrating): the owner keeps the same act by a direct call to upgrade (line 81), so this is a lost signed shortcut.
- Ruled out: closed for good: a new wallet can enable the module at creation through BaseWallet.init (lines 613-622), which checks no registry, and the registry's owner (a contract) can register it again with registerModule (line 477); so the module is dormant, not closed.
- Ruled out: an ERC-1271 path for an owner with real code: validateSignatures (lines 393-396) compares the recovered address only.
- Ruled out: a gas amount fixed in the code: all 13 CALL and DELEGATECALL opcodes take their gas from GAS.
- Ruled out: a relayer refund that the change would void: refund pays only for more than one signature, and this module requires exactly one.
- Ruled out: copies: the row says 5 addresses run this code, but the dossier lists none; they are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
