---
id: vaultadapter-91077b23-rotate-signer-before-migrating
format: 2
title: VaultAdapter must replace its engine key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the engine key's account moves to real code; the owner Safe can set a new engine
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91077b23df5edd82868b08b3c959e884370b4553'
  name: VaultAdapter
  code: verified
  code_url: https://etherscan.io/address/0x9d5196e52c24ede64e80668d91d831b62e86df04#code
  proxy_of: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  copies: 2
  family: 8b130cfad271df1625bdf9d473406364
  upgradeable: 'yes'
  admin: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
value:
  usd: 543
  whose: operator
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Replace the engine key with setEngine before the engine's account moves to real code.
evidence_level: source
checks:
- id: only-op
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  lines:
  - 32
  - 36
  has: if (msg.sender != operator) {
  says: only the stored operator may send deposits
  for:
  - what
- id: verify
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  line: 238
  has: Signature.verifyAdapterDeposit(adapterDeposit, block.chainid, signature, engine);
  says: each deposit checks one signature against the engine key
  for:
  - evidence-1
  - what
- id: verify-legacy
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  line: 183
  has: Signature.verifyAdapterDepositLegacy(adapterDeposit, block.chainid, signature, engine);
  says: the legacy deposit functions check the same engine key
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/lib/utils/Signature.sol
  line: 220
  has: if (signer != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(messageHash), signature)) {
  says: the signature is recovered with ECDSA and must equal the engine key, with no other way for a signer with
    code
  for:
  - evidence-1
  - what
- id: setengine
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  lines:
  - 280
  - 286
  has: function setEngine(address _engine) external onlyOwner {
  says: the owner can replace the engine key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: engine
  call: '0x91077b23df5edd82868b08b3c959e884370b4553'
  fn: engine()(address)
  is: '0x8af1e9ecaadf3e37cf56e04fce39a49378ee3e2d'
  says: the engine key the deposits are checked against
  for:
  - action
  - what
- id: engine-code
  code: '0x8af1e9ecaadf3e37cf56e04fce39a49378ee3e2d'
  is: empty
  says: the engine account has no code at the block, so its signatures count today
  for:
  - justification
- id: owner
  call: '0x91077b23df5edd82868b08b3c959e884370b4553'
  fn: owner()(address)
  is: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  says: the owner that can call setEngine
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-2
  - justification
- id: src-fee
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  line: 114
  has: 'IDexVault(dexVault).depositTo{value: fee}(adapterDeposit.receiver, depositData);'
  says: the DexVault fee of each deposit is paid from the adapter's ETH
  for:
  - whose
- id: src-withdraw
  source: '0x9d5196e52c24ede64e80668d91d831b62e86df04'
  file: contracts/VaultAdapter.sol
  lines:
  - 75
  - 77
  has: function withdrawNativeToken(address payable to, uint256 amount) external onlyOwner {
  says: only the owner can take the ETH out
  for:
  - whose
- id: dexvault
  call: '0x91077b23df5edd82868b08b3c959e884370b4553'
  fn: dexVault()(address)
  is: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  says: the DexVault the adapter pays
  for:
  - whose
- id: fee-on
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  fn: depositFeeEnabled()(bool)
  is: 'true'
  says: deposit fees are charged, so the adapter's ETH pays them
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91077b23, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself / severity / justification: the study''s replay of this adapter''s last deposit
    reverts under EIP-8151 alone with the engine still an EOA, so this is not a pure migration notice; the cause
    (likely in the DexVault call path) must be found and rated, or the row moved to the right root issue; what-2:
    ''an EIP-7702 delegation keeps working'' is contradicted for the deposit as a whole: the delegated replay reverts
    the same way as the plain EIP-8151 run; children: where the revert happens (the card was edited after this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: VaultAdapter deposits need an ECDSA signature from the stored engine key, which the 2-of-3 owner
    Safe replaces with setEngine; no permit, so moved from signed-shortcut-lost to a PQ-17 migration notice, INFORMATIONAL.
    Refuter objected that the EIP-8151 replay reverts by itself: that is the operator''s tight gas limit, already
    filed as vaultadapter-91077b23-sender-gas-limits (PQ-18), not this issue. Corrected what-2 to say a 7702 delegation
    passes the signature check, not that deposits keep working.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four onlyOperator deposits verify an ECDSA signature against stored engine (VaultAdapter.sol:183/238, Signature.sol:220); setEngine onlyOwner; owner is a 2-of-3 Safe 1.3.0 on the node"
  claims: "a5170a33191dffb6a1c5e23e217c408a322871a1974f2db74264eadc000b721e"
related: []
---

## What happens

VaultAdapter passes its operator's deposits to a DexVault only with an ECDSA signature from the stored engine key. If that key's account moves to real code, the signature check refuses every deposit until the owner sets a new key; an EIP-7702 delegation still passes it.

## Evidence

- [depositTo and depositNative](https://etherscan.io/address/0x9d5196e52c24ede64e80668d91d831b62e86df04#code) require the deposit to be signed by the stored engine key, recovered with ECDSA.
- The [owner](https://etherscan.io/address/0x4e834ca9310d7710a409638a7aa70cb22f141df3), a Safe needing two of three owners, can replace the engine key with setEngine.

## Reviewer notes

### Mechanism

All four deposit functions (depositNative and depositTo, current and legacy struct) are onlyOperator (lines 32-37). _processDeposit (line 238) and _processDepositLegacy (line 183) call Signature.verifyAdapterDeposit(Legacy), which hashes the deposit with the chain id and requires ECDSA.recover(toEthSignedMessageHash(hash), signature) == engine (Signature.sol line 220), else reverts InvalidSigner. engine is a storage variable (line 22) written by initialize and by setEngine (lines 280-286, onlyOwner, non-zero). At block 26,438,999 engine is 0x8af1...3e2d, an account with no code and nonce 0 (it signs off chain only); the owner is 0x4e83...1df3, a Safe 1.3.0 with threshold 2 of 3 owners and nonce 138. Under EIP-8151 a recovery of an engine with real code returns nothing, so every deposit reverts until the owner calls setEngine; the owner can also upgrade the implementation (UUPS, _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signed shortcut beside a direct call (the old root issue): no deposit function works without the engine signature, and the solmate ERC20 import is only the token type for safeApprove (line 112); this contract has no permit, so the recovered key is a stored signer, not a user acting for itself.
- Ruled out: an ERC-1271 path for an engine with code: verifySignature (Signature.sol lines 219-223) has none.
- Ruled out: a rated issue from the deposit replay: tx 0x79c936fe...e4e2 reverts under EIP-8151 with no code at the engine, which the separate card vaultadapter-91077b23-sender-gas-limits covers (the operator's tight gas limits); the recovery fixes no gas amount (OpenZeppelin ECDSA.recover).
- Ruled out: funds locked: the adapter holds 0.30 ETH and no priced tokens at the block; the ETH pays DexVault deposit fees and the owner can take it out with withdrawNativeToken (lines 75-77).
- Ruled out: copies: 2 addresses run this code; this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
