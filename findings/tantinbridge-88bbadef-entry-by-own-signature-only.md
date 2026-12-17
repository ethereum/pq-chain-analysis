---
id: tantinbridge-88bbadef-entry-by-own-signature-only
format: 2
title: Accounts with real code can no longer deposit to TantinBridge
status: confirmed
severity: INFORMATIONAL
justification: Deposits need the caller's own ECDSA signature; a caller moving to real code loses the path, and
  nothing is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  name: TantinBridge
  code: verified
  code_url: https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code
  proxy_of: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56ae29bca00b3d9d7377b64872bb0554efb9c02d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deposit before moving your account to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  says: the proxy delegates to the TantinBridge implementation at 0x9e0e9569
  for:
  - what
- id: proxy-admin
  storage: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000056ae29bca00b3d9d7377b64872bb0554efb9c02d'
  says: the EIP-1967 proxy admin is 0x56ae29bca00b3d9d7377b64872bb0554efb9c02d
  for:
  - notes
- id: init-once
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: initialize()
  reverts_with: '0xf92ee8a9'
  says: initialize reverts InvalidInitialization, so the proxy is already initialized
  for:
  - notes
- id: deposit-fn
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 115
  has: function deposit(
  says: deposit is the external function that takes the caller's signature
  for:
  - evidence-2
  - what
- id: deposit-recipient-sig
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 133
  - 136
  has: checkDepositSignature(recipientSignature, recipient, msg.sender)
  says: deposit requires the caller's own signature over the recipient first
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: deposit-sig-hash
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 277
  has: bytes32 messageHash = keccak256(abi.encode(recipient));
  says: checkDepositSignature hashes the recipient address
  for:
  - evidence-1
  - what
- id: deposit-sig-recover
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 278
  - 280
  has: messageHash.toEthSignedMessageHash().recover(
  says: checkDepositSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: deposit-sig-compare
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 282
  has: return recoverAddress == sender;
  says: checkDepositSignature accepts only a recovery equal to sender, the caller
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: deposit-eth
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 174
  - 180
  has: require( msg.value == depositData.amount, "incorrect value supplied." )
  says: deposit takes the caller's ETH for a cross-chain transfer
  for:
  - what
- id: deposit-token
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 190
  - 194
  has: erc20.safeTransferFrom( msg.sender, address(this), depositData.receiveAmount )
  says: deposit pulls the caller's ERC-20 tokens
  for:
  - what
- id: deposit-nonce
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 205
  - 206
  has: localNonce++; depositRecords[localNonce] = DepositRecord(
  says: deposit increments localNonce and records each deposit
  for:
  - evidence-3
  - what
- id: deposit-bridge
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 225
  - 229
  has: Bridge.deposit(
  says: deposit records the transfer by calling Bridge.deposit
  for:
  - what
- id: ecdsa-recover
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover with default gas
  for:
  - evidence-1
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
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address when the recovered account has real code, not a 7702 delegation
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation bytecode has no ERC-1271 selector
  for:
  - notes
- id: used
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: localNonce()(uint256)
  is: 24
  says: 24 deposits have completed, so the deposit path has been used
  for:
  - evidence-3
  - what
- id: deposit-record
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: depositRecords(uint256)(address,address,address,uint256,uint256,uint256)
  args:
  - 24
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0xad3f1fd00f5e85a24a69eb61fa34d50e0aab1b57'
  - '0xad3f1fd00f5e85a24a69eb61fa34d50e0aab1b57'
  - 5000000000000000
  - 3
  - 12301
  says: the last deposit record holds a real sender, recipient and amount
  for:
  - evidence-3
  - what
- id: bridge-address
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: Bridge()(address)
  is: '0x221441b7eeae32bfda24a7d2de71748e20966a49'
  says: the Bridge this contract calls at the block is 0x221441b7
  for:
  - evidence-3
  - what
- id: bridge-paused
  call: '0x221441b7eeae32bfda24a7d2de71748e20966a49'
  fn: paused()(bool)
  is: false
  says: the Bridge the deposit calls is not paused at the block
  for:
  - evidence-3
  - what
- id: bridge-role
  call: '0x221441b7eeae32bfda24a7d2de71748e20966a49'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  - '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  is: true
  says: TantinBridge holds BRIDGE_ROLE on the Bridge it calls
  for:
  - notes
- id: deposit-ok
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)
  args:
  - 56
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 1
  - 1794969479
  - '0xc32d080224a894cf66a244d399ee5fe4fea90e6b0a02855c53b91d78931bba8f560e12c34aa78b6c662205e57e35d8e7267c7408862e0386c1327509b3a9f1541b'
  - '0x679ca32bd8eefa9ac97b51e251097ee76926ab14985b7cb8b977696283e0bcd420b0adea401d34c3af5531499db55be145c914160539b67de0a438de35c705131b'
  from: '0x91e5e17383c5b069033af17280a5184270b4f6cd'
  reverts_with: resourceId not exist
  override:
    '0x88bbadefabcd8e2bef70c85b8985b464dced4187':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000091e5e17383c5b069033af17280a5184270b4f6cd'
  says: a deposit from its signer with a test server key passes both signature checks
  for:
  - action
  - evidence-2
- id: deposit-wrong-caller
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)
  args:
  - 56
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 1
  - 1794969479
  - '0xc32d080224a894cf66a244d399ee5fe4fea90e6b0a02855c53b91d78931bba8f560e12c34aa78b6c662205e57e35d8e7267c7408862e0386c1327509b3a9f1541b'
  - '0x679ca32bd8eefa9ac97b51e251097ee76926ab14985b7cb8b977696283e0bcd420b0adea401d34c3af5531499db55be145c914160539b67de0a438de35c705131b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: recipient signature error
  override:
    '0x88bbadefabcd8e2bef70c85b8985b464dced4187':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000091e5e17383c5b069033af17280a5184270b4f6cd'
  says: a valid signature is rejected when another account calls
  for:
  - evidence-2
  - justification
- id: deposit-wrong-recipient
  call: '0x88bbadefabcd8e2bef70c85b8985b464dced4187'
  fn: deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)
  args:
  - 56
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000bEEF'
  - 1000
  - 1
  - 1794969479
  - '0xc32d080224a894cf66a244d399ee5fe4fea90e6b0a02855c53b91d78931bba8f560e12c34aa78b6c662205e57e35d8e7267c7408862e0386c1327509b3a9f1541b'
  - '0x679ca32bd8eefa9ac97b51e251097ee76926ab14985b7cb8b977696283e0bcd420b0adea401d34c3af5531499db55be145c914160539b67de0a438de35c705131b'
  from: '0x91e5e17383c5b069033af17280a5184270b4f6cd'
  reverts_with: recipient signature error
  override:
    '0x88bbadefabcd8e2bef70c85b8985b464dced4187':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000091e5e17383c5b069033af17280a5184270b4f6cd'
  says: a signature over a different recipient is rejected
  for:
  - notes
- id: server-code
  code: '0xb73d3e1db1d422b3534fb48298fe317aa751e097'
  is: empty
  says: serverAddress has no code at the block
  for:
  - notes
- id: superadmin-code
  code: '0x0be3957e303a37372927d0030ac5c2f6b3525836'
  is: empty
  says: superAdminAddress has no code at the block
  for:
  - notes
- id: impl-server
  call: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  fn: serverAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own serverAddress is not active at the block
  for:
  - notes
- id: impl-nonce
  call: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  fn: localNonce()(uint256)
  is: 0
  says: the implementation's own localNonce is 0
  for:
  - notes
- id: admin-withdraw
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  line: 262
  has: public onlyRole(DEFAULT_ADMIN_ROLE)
  says: adminWithdraw requires DEFAULT_ADMIN_ROLE, not a user signature
  for:
  - notes
- id: admin-gated
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 50
  - 102
  has: external onlyRole(ADMIN_ROLE)
  says: adminSetEnv, adminAddBlacklist and adminRemoveBlacklist require ADMIN_ROLE
  for:
  - notes
- id: getfee-view
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 246
  - 251
  has: external view returns (uint256)
  says: getFee is a view function
  for:
  - notes
- id: init-fn
  source: '0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4'
  file: contracts/TantinBridge.sol
  lines:
  - 38
  - 41
  has: function initialize() public initializer
  says: initialize is a one-shot initializer, not a deposit path
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88bbadef-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TantinBridge proxy 0x88bbadef (2,227 bytes; EIP-1967 implementation 0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4,
    verified TantinBridge): deposit (TantinBridge.sol 115-239) requires checkDepositSignature(recipientSignature,
    recipient, msg.sender) at 133-136; checkDepositSignature (272-283) hashes keccak256(abi.encode(recipient)) (277),
    prefixes the signed-message header (278), recovers with OpenZeppelin ECDSA.recover (empty recovery reverts)
    and requires the recovered address to equal msg.sender; no ERC-1271 selector. Probes: a signature recovering
    to another account reverts ''recipient signature error''; called by its signer with the server slot stubbed
    to the caller it passes both signature checks and stops at the resource lookup. 24 deposits recorded; the Bridge
    it calls is not paused; address holds 0 ETH. PQ-21 entry-by-own-signature-only INFORMATIONAL fits; related card
    tantinbridge-88bbadef-rotate-signer-before-migrating covers the price signer. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: proxy 0x88bbadef (2,227 bytes) delegates to verified TantinBridge 0x9e0e9569; deposit (lines 115-239) requires checkDepositSignature(recipientSignature, recipient, msg.sender) at 133-136; checkDepositSignature (272-283) hashes keccak256(abi.encode(recipient)) (277), prefixes the signed-message header (278), recovers with OpenZeppelin ECDSA.recover (empty recovery reverts) and requires the recovered address to equal sender (msg.sender); no ERC-1271 selector. Probe calls: a signature recovering to another account reverts 'recipient signature error'; called by its signer with the server slot stubbed to the caller it passes both signature checks and stops at the resource lookup. 24 deposits are recorded; the Bridge it calls is not paused; the address holds 0 ETH. PQ-21 entry-by-own-signature-only INFORMATIONAL fits; related card tantinbridge-88bbadef-rotate-signer-before-migrating covers the price signer; no duplicate."
  claims: "09b04f20aee49bc68334675b3ef22d0a1afea70c04d2797a166606afd149c3b1"
related: [tantinbridge-88bbadef-rotate-signer-before-migrating]
---

## What happens

TantinBridge deposit moves a caller's tokens or ETH across chains and requires the caller's own ECDSA signature over the recipient. A caller whose account takes real code can no longer deposit; an EIP-7702 delegation keeps working. 24 deposits are recorded and the Bridge it calls is not paused.

## Evidence

- [checkDepositSignature](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) recovers the signer with ECDSA and requires it to equal the caller, passed as sender.
- [deposit](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) rejects a signature that recovers to another account with "recipient signature error"; called by its signer it passes both signature checks and stops at the resource lookup.
- At the block [24 deposits](https://etherscan.io/address/0x88bbadefabcd8e2bef70c85b8985b464dced4187#readContract) are recorded and the Bridge it calls is not paused.

## Reviewer notes

### Mechanism

Proxy 0x88bbadef runs TantinBridge 0x9e0e9569 (EIP-1967). deposit (lines 115-239) requires checkDepositSignature(recipientSignature, recipient, msg.sender) at lines 133-136. checkDepositSignature (lines 272-283) hashes keccak256(abi.encode(recipient)) (line 277), prefixes the signed-message header (line 278) and recovers with OpenZeppelin ECDSA.recover, which calls ecrecover (ECDSA.sol line 142) and reverts ECDSAInvalidSignature on no address (lines 166-167); it returns recoverAddress == sender (line 282), where sender is msg.sender (line 134). Then deposit reads the resource, moves the caller's ETH or tokens (lines 174-203), records the deposit (lines 205-213) and calls Bridge.deposit (lines 225-229). Under EIP-8151 ecrecover returns no address when the recovered account has real code (a 7702 delegation still recovers), so a caller with real code cannot pass line 134. At block 26,438,999 the proxy is initialized (initialize() reverts InvalidInitialization), localNonce() is 24, depositRecords[24] holds a real deposit, and Bridge 0x221441b7 is not paused and grants TantinBridge BRIDGE_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no path; the implementation bytecode has no 0x1626ba7e selector and checkDepositSignature only compares an ECDSA.recover result (lines 272-283).
- Ruled out: No direct deposit path: deposit is the only external function pulling the caller's ETH or tokens and calling Bridge.deposit (lines 174-229); adminWithdraw is DEFAULT_ADMIN_ROLE-only (line 262), the other admin functions are ADMIN_ROLE-only with a superAdminAddress signature (lines 50-102), getFee is a view, initialize is one-shot.
- Ruled out: In use, not an unused implementation: EIP-1967 slot points to 0x9e0e9569, initialize() reverts InvalidInitialization, localNonce() is 24, Bridge not paused; implementation 0x9e0e9569 has serverAddress 0 and localNonce 0.
- Ruled out: The price-signature check against serverAddress (lines 138-141) is a separate stored-key issue, card tantinbridge-88bbadef-rotate-signer-before-migrating.
- Ruled out: Same-call check: nothing re-checks the signature later.
- Ruled out: Not a lost signed shortcut: deposit always needs the signature, so a caller with real code loses the entry itself.
- Ruled out: Gas: ECDSA.recover forwards all gas (ECDSA.sol line 142); the dossier has no replay or transaction lead, so no gas finding is claimed.
- Ruled out: Nobody migrating: stored keys serverAddress and superAdminAddress have no code at the block; only a migrating caller loses the path.
- Ruled out: Proxy upgradeable: EIP-1967 admin 0x56ae29bca00b3d9d7377b64872bb0554efb9c02d; path unchanged until an upgrade.
- Ruled out: Other copies are separate rows; this card covers this proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
