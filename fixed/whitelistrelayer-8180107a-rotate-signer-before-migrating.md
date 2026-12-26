---
id: whitelistrelayer-8180107a-rotate-signer-before-migrating
format: 2
title: Relayer refuses operations once its platform key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A manager replaces a refused key with one direct call, so nothing stays blocked.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  name: WhitelistRelayer
  code: verified
  code_url: https://etherscan.io/address/0xb896883de2f33008004795ac31b71b3ab11e9039#code
  proxy_of: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56ed240ab52b51db0d3b0984b8e566fbe7be8e34'
value:
  usd: 34
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the platform signer with setPlatformSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: signer
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: platformSigner()(address)
  is: '0xd0dca11b96ce40dd045566c937921af50142f51f'
  says: the stored platform key
  for:
  - action
  - evidence-1
- id: signer-eoa
  code: '0xd0dca11b96ce40dd045566c937921af50142f51f'
  is: empty
  says: the platform key's account has no code at the block
  for:
  - action
- id: signer-live
  nonce: '0xd0dca11b96ce40dd045566c937921af50142f51f'
  is: 19
  says: the platform key has sent 19 transactions
  for:
  - notes
- id: lib
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: signatureLib()(address)
  is: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  says: the signature library the relayer uses
  for:
  - evidence-3
- id: ecdsa
  call: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  fn: validatePlatformSignature(bytes32,bytes,address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0
  says: an ECDSA signature of the raw hash by the key of 0x7e5f...5bdf is accepted for that address (0 = valid)
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa-other
  call: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  fn: validatePlatformSignature(bytes32,bytes,address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  - '0x5eb52f8afdb5c252fc7d63e8dbe419b882cadc95'
  is: 1
  says: the same signature is refused for another address, a contract, which is not asked through ERC-1271
  for:
  - evidence-3
- id: no1271
  bytecode: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  has: 1626ba7e
  absent: true
  says: the library's code has no ERC-1271 selector
  for:
  - evidence-3
  - what
- id: precompile
  bytecode: '0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb'
  has: 60015afa
  says: the library calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-3
- id: src-userop
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 714
  has: return _signatureLib().validatePlatformSignature(userOpHash, userOp.signature, platformSigner);
  says: every user operation's signature is checked against the stored platform signer
  for:
  - evidence-1
  - what
- id: src-transfer
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  line: 807
  has: if (recoverTransferPayloadSigner(payload, platformSignature) != platformSigner) {
  says: a transfer payload needs the platform signer's signature
  for:
  - evidence-1
  - what
- id: src-sender
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 812
  - 813
  has: from = walletForSigner[fromSigner];
  says: the sender's wallet is found from the signer recovered from its signature
  for:
  - what
- id: setter
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 265
  - 271
  has: platformSigner = newSigner;
  says: setPlatformSigner, callable by the platform manager role, replaces the platform key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usetter
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 320
  - 334
  has: _addSignerForAccount(account, signer);
  says: setUserWalletConfig, callable by the users manager role, replaces a wallet's signer
  for:
  - justification
  - what
- id: mgr
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea'
  - '0x5eb52f8afdb5c252fc7d63e8dbe419b882cadc95'
  is: true
  says: 0x5eb5...dc95 holds the platform manager role
  for:
  - action
  - evidence-2
  - justification
- id: mgr-count
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea'
  is: 1
  says: one account holds the platform manager role
  for:
  - evidence-2
- id: umgr
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5ebedfa6104e4963a67c17c9b73e50a627c5307e1a07c68dd391bb0e4fc974d3'
  - '0x5eb52f8afdb5c252fc7d63e8dbe419b882cadc95'
  is: true
  says: the same contract holds the users manager role
  for:
  - justification
- id: mgr-code
  code: '0x5eb52f8afdb5c252fc7d63e8dbe419b882cadc95'
  is: contract
  says: the role holder is a contract
  for:
  - evidence-2
- id: paused
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: paused()(bool)
  is: false
  says: the relayer is not paused
  for:
  - notes
- id: wl
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: getWhitelistLength()(uint256)
  is: 19
  says: 19 wallets are whitelisted
  for:
  - notes
- id: manual
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: manualOperationsWallet()(address)
  is: '0x57255ea04c41b48da11a94fd2b57e8c508f45a8c'
  says: manual mode is set, so signed mint and burn revert
  for:
  - notes
- id: src-manual
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 126
  - 131
  has: revert ErrorsLib.ManualModeOnly();
  says: onlyAccountAbstractionMode reverts while manual mode is set
  for:
  - notes
- id: gaslimit
  call: '0x8180107a65b37cdc65f458762df9ea842d62fda5'
  fn: gasParamLimits(uint8)(uint256)
  args:
  - 1
  is: 500000
  says: the maximum verification gas limit is 500,000
  for:
  - notes
- id: prefund
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/external/account-abstraction@0.8/contracts/core/BaseAccount.sol
  lines:
  - 152
  - 159
  has: payable(msg.sender).call{
  says: the relayer pays the EntryPoint the gas prefund for the operations it runs from the ETH it holds
  for:
  - whose
- id: recv
  source: '0xb896883de2f33008004795ac31b71b3ab11e9039'
  file: contracts/account_abstraction/relayer/WhitelistRelayer.sol
  lines:
  - 146
  - 148
  has: receive() external payable {
  says: the relayer takes plain ETH deposits, which fund its gas; no user balance is recorded for them
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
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
- who: r-8180107a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: WhitelistRelayer proxy in use (EntryPoint nonce 130; its old implementation 0x83c23510
    was removed in batch 6). Every relayed operation needs an ECDSA signature from the stored platform signer (no
    code, 19 transactions), recovered in a library with no ERC-1271 path. Nothing breaks unless that key holder
    moves to code: PQ-17 INFORMATIONAL. The platform manager, a zero-delay timelock run by a 2-of-3 Safe, can call
    setPlatformSigner. Correction by the reader after the local gate: whose was empty with 0.0186 ETH held; set
    to operator, backed by the source lines where that ETH pays the EntryPoint''s gas prefund. Refuter agrees with
    the card otherwise.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block (the prefund source check renders blank in the brief but is ok in the results); whose=operator: the ETH held pays the EntryPoint gas prefund; INFORMATIONAL fits a migration notice."
  claims: "2a6c653ec54cc4ca22cdac4491a1a384d2374543e118a7094c725c15861f96f7"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "7b4b8e9b9f026380d0f488a14aed93fd148190e9769e60f95881b9a35e40314c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: managers replace the platform key and each user's key by a direct call."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. Managers replace the platform key and each user's key by a direct call with a plain role check, so the keys are covered."
  claims: "ac5c2fc7397d10a20e10d906dad78d46b649ae70b6722cf785efa8aadf290e4c"
related: []
---

## What happens

Each operation this relayer runs needs an ECDSA signature from a stored platform key, and each transfer one from the sender's stored key. A key whose account takes real code is refused until a manager replaces it, which setPlatformSigner or setUserWalletConfig does in one direct call.

## Evidence

- The [relayer's code](https://etherscan.io/address/0xb896883de2f33008004795ac31b71b3ab11e9039#code) compares the signer recovered from each operation and payload with the stored platform signer.
- [setPlatformSigner](https://etherscan.io/address/0xb896883de2f33008004795ac31b71b3ab11e9039#code) lets the platform manager, [a contract](https://etherscan.io/address/0x5eb52f8afdb5c252fc7d63e8dbe419b882cadc95), replace that key.
- Its [signature library](https://etherscan.io/address/0x8c56c15b79e0fb73ef0011d08b6adf92b40e25eb#code) recovers signers with ECDSA and has no ERC-1271 path.

## Reviewer notes

### Mechanism

validateUserOp (lines 571-656) decodes the call, checks the payload signatures, then asks the signature library at signatureLib to check the user operation's signature against platformSigner (line 714). _validateTransfer requires the platform signature (line 807), maps the sender's recovered signer to its wallet through walletForSigner (lines 812-813) and the receiver's likewise; mint and burn compare the user signature with userInfo[..].signer (lines 764, 791). The library recovers the raw hash with the ecrecover precompile, forwarding all gas (PUSH1 1, GAS, STATICCALL), and has no ERC-1271 selector. setPlatformSigner (lines 265-272, PLATFORM_MANAGER_ROLE) replaces the platform key; setUserWalletConfig (lines 320-352, USERS_MANAGER_ROLE) replaces a user's key. Both roles, and DEFAULT_ADMIN_ROLE, are held by one contract at 0x5eb5...dc95. At the block the relayer is not paused, holds 19 whitelisted wallets, and manualOperationsWallet is set, so executeMint and executeBurn revert (onlyAccountAbstractionMode, lines 126-131, 359); transfers stay open. The platform signer is an account without code that has sent 19 transactions. A manager role replaces either key by a direct call that needs no signature (setPlatformSigner, setUserWalletConfig), so the fix reaches the check: covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: the library's code has no 0x1626ba7e selector, and a call with a valid signature for one address returns 1 (failed) when another address is asked.
- Ruled out: a fixed gas amount: the library's only STATICCALL is to the ecrecover precompile with all remaining gas.
- Ruled out: verification gas: the stored maximum verification gas limit is 500,000, far above four recoveries at the new price.
- Ruled out: dormancy: the relayer is not paused and is initialized to version 3; signed mint and burn are off while manual mode is set, transfers are not.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
