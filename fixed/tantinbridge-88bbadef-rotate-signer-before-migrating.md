---
id: tantinbridge-88bbadef-rotate-signer-before-migrating
format: 2
title: TantinBridge price signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits fail if the price signer moves its account to real code, but the admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  name: TantinBridge
  code: verified
  code_url: https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code
  proxy_of: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  copies: 2
  family: 7dea43835ee3ef7a716fe88a6511c7ba
  upgradeable: 'yes'
  admin: '0x56ae29bca00b3d9d7377b64872bb0554efb9c02d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the server key with adminSetEnv before its account takes real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  says: the proxy delegates to the TantinBridge implementation at 0x9e0e9569
  for:
  - evidence-1
  - what
- id: deposit-fn
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 115
  has: function deposit(
  says: deposit is the external function that takes the price signature
  for:
  - evidence-1
  - what
- id: deposit-price
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 138
  - 141
  has: require( checkPriceSignature(priceSignature, price, priceTimestamp), "price signature error" );
  says: deposit requires a valid price signature before it continues
  for:
  - evidence-1
  - what
- id: price-recover
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 293
  - 295
  has: messageHash.toEthSignedMessageHash().recover(
  says: checkPriceSignature recovers the price signer with ECDSA
  for:
  - evidence-1
  - what
- id: price-compare
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 297
  has: return recoverAddress == serverAddress;
  says: checkPriceSignature accepts only the stored serverAddress
  for:
  - evidence-1
  - justification
  - what
- id: deposit-sim
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)
  args:
  - 56
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 1
  - 1794969479
  - '0xfa09d438ad2135b9102c169ea42431e250a0cc037430f4f48118ce764ef11e177ca40d663bdb5da7f45b87880160585f4327662d98738bc7af1a2ccca6bc0eea1b'
  - '0x334f2e124bd61d5e9e2eac76ffeff916faf0e8b6c6951afcf7d43983cc2cec67523d05951ab9e70c3fd6a94ce9c043338d8385c67a3b0cc8fd58ecce102475041c'
  from: '0x688714a5d68b505f0be45e2d325a2fc4daf8639d'
  reverts_with: resourceId not exist
  override:
    '0x88bbadefabcd8e2bef70c85b8985b464dced4187':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000688714a5d68b505f0be45e2d325a2fc4daf8639d'
  says: with a test key in slot 3, deposit passes both signature checks and stops at the resource lookup
  for:
  - evidence-1
  - what
- id: server-state
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: serverAddress()(address)
  is: '0xB73d3e1db1d422B3534fB48298Fe317aa751E097'
  says: the stored serverAddress at the block is 0xB73d3e1db1d422B3534fB48298Fe317aa751E097
  for:
  - evidence-3
  - what
- id: server-slot
  storage: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  slot: '0x3'
  is: '0x000000000000000000000000b73d3e1db1d422b3534fb48298fe317aa751e097'
  says: slot 3 holds serverAddress, the slot the simulation replaces
  for:
  - evidence-3
  - what
- id: server-code
  code: '0xb73d3e1db1d422b3534fb48298fe317aa751e097'
  is: empty
  says: serverAddress is an account with no code at the block
  for:
  - evidence-3
  - what
- id: rotate-fn
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 50
  has: function adminSetEnv(
  says: adminSetEnv is the function that sets the server key
  for:
  - action
  - evidence-2
  - what
- id: rotate-role
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 55
  has: external onlyRole(ADMIN_ROLE)
  says: adminSetEnv requires an ADMIN_ROLE holder
  for:
  - action
  - evidence-2
  - what
- id: rotate-set
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 66
  has: serverAddress = serverAddress_;
  says: adminSetEnv replaces serverAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-sig
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 319
  has: bool res = recoverAddress == superAdminAddress;
  says: adminSetEnv requires a signature from superAdminAddress
  for:
  - action
  - evidence-2
  - what
- id: admin-role
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x0Be3957E303A37372927D0030AC5C2F6B3525836'
  is: true
  says: superAdminAddress holds ADMIN_ROLE at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: superadmin-slot
  storage: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  slot: '0x2'
  is: '0x0000000000000000000000000be3957e303a37372927d0030ac5c2f6b3525836'
  says: slot 2 holds superAdminAddress at the block
  for:
  - evidence-3
  - what
- id: superadmin-code
  code: '0x0be3957e303a37372927d0030ac5c2f6b3525836'
  is: empty
  says: superAdminAddress is an account with no code
  for:
  - action
  - evidence-3
  - what
- id: ecdsa-recover
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover and treats a zero answer as invalid
  for:
  - what
- id: ecdsa-throw
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when ecrecover returns no address
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for accounts with real code, not 7702 delegations
  for:
  - what
- id: no-1271
  selector: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation bytecode has no ERC-1271 selector
  for:
  - notes
- id: init-once
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: initialize()
  reverts_with: '0xf92ee8a9'
  says: initialize reverts InvalidInitialization, so the keys cannot be reset
  for:
  - notes
- id: used
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: localNonce()(uint256)
  is: 24
  says: 24 deposits have completed, so the deposit path has been used
  for:
  - notes
- id: bridge-paused
  call: '0x221441b7eeae32bfda24a7d2de71748e20966a49'
  fn: paused()(bool)
  is: false
  says: the Bridge the deposit calls is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-88bbadef, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TantinBridge proxy 0x88bbadef (implementation 0x9e0e9569): deposit (TantinBridge.sol lines 115-141)
    requires checkPriceSignature (lines 285-298), which recovers with ECDSA and compares with serverAddress (line
    297); adminSetEnv (lines 50-68) replaces serverAddress when an ADMIN_ROLE holder supplies a superAdminAddress
    signature (lines 300-325). At the block serverAddress 0xB73d3e1d and superAdminAddress 0x0Be3957E both have
    no code, and superAdminAddress holds ADMIN_ROLE. PQ-17 INFORMATIONAL migration notice (candidate, source). Refuter
    agreed; card check accepted. Second issue noted: deposit also requires the caller''s own ECDSA signature over
    the recipient (checkDepositSignature, lines 272-283), added as its own row.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: deposit requires checkPriceSignature recovering with ECDSA to serverAddress; adminSetEnv (ADMIN_ROLE plus superAdminAddress signature) replaces serverAddress; both serverAddress and superAdminAddress have no code and superAdminAddress holds ADMIN_ROLE; checks all re-ran green at block 26,438,999. PQ-17 INFORMATIONAL migration notice."
  claims: "89d27d8844971ebbb8be8c3176a613e9adb7944ef5e2f999666caab0871b038e"
related: [tantinbridge-88bbadef-entry-by-own-signature-only]
---

## What happens

TantinBridge deposits need an ECDSA price signature from the stored server key. adminSetEnv replaces that key; it needs an ADMIN_ROLE holder and a superAdminAddress signature. If the server key's account takes real code, deposits revert until it is replaced; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) checks each deposit's price signature with ECDSA against serverAddress.
- [adminSetEnv](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) replaces serverAddress when an ADMIN_ROLE holder supplies a superAdminAddress signature.
- At the block [serverAddress](https://etherscan.io/address/0xB73d3e1db1d422B3534fB48298Fe317aa751E097) is 0xB73d…E097 and [superAdminAddress](https://etherscan.io/address/0x0Be3957E303A37372927D0030AC5C2F6B3525836) is 0x0Be3…5836; both have no code and superAdminAddress holds ADMIN_ROLE.

## Reviewer notes

### Mechanism

The proxy delegates to TantinBridge at 0x9e0e9569. deposit (TantinBridge.sol, lines 115-239) requires checkPriceSignature (lines 285-298), which recovers keccak256(abi.encode(chainid, price, priceTimestamp)) with the Ethereum signed-message prefix through OpenZeppelin ECDSA and compares the recovered address with serverAddress (slot 3). adminSetEnv (lines 50-68), gated by onlyRole(ADMIN_ROLE), calls checkAdminSetEnvSignature (lines 300-325), which recovers keccak256(abi.encode(sigNonce, chainid, feeAddress_, serverAddress_, bridgeAddress_)) and requires superAdminAddress (slot 2, 0x0Be3957E303A37372927D0030AC5C2F6B3525836), then stores the new serverAddress (line 66). At block 26,438,999 serverAddress() is 0xB73d3e1db1d422B3534fB48298Fe317aa751E097 (slot 3, no code), superAdminAddress is 0x0Be3957E303A37372927D0030AC5C2F6B3525836 (no code, holds ADMIN_ROLE), sigNonce is 1, localNonce is 24, and the Bridge it calls is not paused. Under EIP-8151 ecrecover returns no address when the recovered account has real code (not a 7702 delegation); OpenZeppelin ECDSA.recover then reverts ECDSAInvalidSignature (ECDSA.sol lines 142-145, 166-167), so deposit reverts at line 139 for every caller until serverAddress is replaced.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The signer is set and replaceable at the block: serverAddress() returns 0xB73d3e1db1d422B3534fB48298Fe317aa751E097 (slot 3), and superAdminAddress (slot 2) is 0x0Be3957E303A37372927D0030AC5C2F6B3525836, an account with no code that holds ADMIN_ROLE; initialize() reverts InvalidInitialization, so it cannot reset the keys.
- Ruled out: superAdminAddress is a second stored ECDSA signer (it signs adminSetEnv and the blacklist admin functions), but no function changes it; only an implementation upgrade could replace it, a signer-upgrade-only issue of its own.
- Ruled out: deposit also requires the caller's own ECDSA signature over the recipient (checkDepositSignature, lines 272-283); an account with real code cannot deposit. That is an entry-by-own-signature issue of its own, not this notice.
- Ruled out: checkAdminSetTokenSignature and checkAdminWithdrawSignature are private functions that no external function calls; adminWithdraw is gated by DEFAULT_ADMIN_ROLE only and has no signature check.
- Ruled out: No ERC-1271 path: the implementation bytecode has no isValidSignature selector and the source never calls one.
- Ruled out: The deposit path has been used: localNonce() is 24 and the Bridge it calls is not paused; no replay or study leads are in the dossier, so the finding rests on verified source and state reads at the block.
- Ruled out: One other address runs the same code (header copies: 2); this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6053 re-read: covered by another key.
