---
id: sessionkeyvalidator-9e8ab2d3-rotate-signer-before-migrating
format: 2
title: MynaWallet session key stops validating once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A session key whose account takes real code stops working; each wallet can revoke it and add another first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  name: "SessionKeyValidator"
  project: mynawallet
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9e8ab2d333915f4ab55f94c9cef5449672472df2#code
  proxy_of: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: Add a new session key to each wallet and revoke the old one before the old key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  lines: [394, 396]
  has: "address recoveredSigner = userOpHash.toEthSignedMessageHash().recover(sessionSig);"
  says: user-operation validation recovers the session key with ECDSA and reverts unless it matches the stored key
  for: [what, evidence-2, justification, notes]
- id: in-validation
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 294
  has: "function _validateUserOpSignature(PackedUserOperation calldata userOp, bytes32 userOpHash)"
  says: the check runs in the account's user-operation validation
  for: [what, notes]
- id: erc1271-recover
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  lines: [463, 464]
  has: "address recoveredSigner = hash.toEthSignedMessageHash().recover(sessionSignature);"
  says: the ERC-1271 check recovers the session key with ECDSA and accepts only the stored key
  for: [what, evidence-1, justification, notes]
- id: erc1271-entry
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/base/ValidatorBase.sol
  lines: [115, 122]
  has: "if (_validateSignature(sender, hash, signature)) {"
  says: isValidSignatureWithSender answers ERC-1271 checks through _validateSignature
  for: [what, notes]
- id: dispatch
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 419
  has: "if (keyType == uint8(SessionKeyType.TYPE_MYNAPAY)) {"
  says: a type 0 session key is dispatched to the MynaPay validator
  for: [notes]
- id: permissions-decode
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 594
  has: "MynaPayPermissions memory perms = SessionKeyLib.decodeMynaPayPermissions(permissions);"
  says: MynaPay validation abi.decodes the key's permissions before it checks caps
  for: [notes]
- id: revoke
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  lines: [235, 236]
  has: "address wallet = msg.sender;"
  says: revokeSessionKey acts for the calling wallet
  for: [justification, action, notes]
- id: add
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 135
  has: "function addSessionKey(AddSessionKeyParams calldata params) external override whenNotPaused {"
  says: a wallet adds a session key by its own call
  for: [justification, action, notes]
- id: authority
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 1378
  has: "return signer == _storage().projectAdmin;"
  says: the authority signature on a new key must recover to the project admin
  for: [justification, action, notes]
- id: key-valid-1
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: getSessionKeyStatus(address,address)(uint8)
  args: ["0xaf64a91be2c9d29b13f6b4940471c51eeb373ab6", "0x56ce46c6d238075db669854b55e22f8335cf2c46"]
  is: 2
  says: key 0x56ce…2c46 is a valid session key of wallet 0xaf64…3ab6 (status 2, Valid)
  for: [evidence-3]
- id: key-valid-2
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: getSessionKeyStatus(address,address)(uint8)
  args: ["0xa688edd08e75674bfeebe33fe78300e3d800bf08", "0x56ce46c6d238075db669854b55e22f8335cf2c46"]
  is: 2
  says: the same key is a valid session key of wallet 0xa688…bf08
  for: [evidence-3]
- id: key-data
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: getSessionKeyData(address,address)(uint8,uint48,uint48,bytes32,bool,uint48)
  args: ["0xaf64a91be2c9d29b13f6b4940471c51eeb373ab6", "0x56ce46c6d238075db669854b55e22f8335cf2c46"]
  is: [0, 0, 4294967295, "0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470", false, 1793154863]
  says: the key is type 0 (MynaPay), valid from 0 to 4294967295, and not revoked
  for: [notes]
- id: key-permissions
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: getSessionKeyPermissions(address,address)(bytes)
  args: ["0xaf64a91be2c9d29b13f6b4940471c51eeb373ab6", "0x56ce46c6d238075db669854b55e22f8335cf2c46"]
  is: "0x"
  says: the session key has empty permissions on wallet 0xaf64…3ab6
  for: [notes]
- id: key-plain
  code: "0x56ce46c6d238075db669854b55e22f8335cf2c46"
  is: empty
  says: the session key's account has no code at the block
  for: [notes]
- id: not-paused
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: paused()(bool)
  is: false
  says: session-key validation is not paused
  for: [what, notes]
- id: project-admin
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: getProjectAdmin()(address)
  is: "0x5f8ffda314db41ceeab1981ddae60af54c97a474"
  says: the project admin is 0x5f8f…a474
  for: [action, notes]
- id: project-admin-code
  code: "0x5f8ffda314db41ceeab1981ddae60af54c97a474"
  is: empty
  says: the project admin is a key with no code
  for: [action, notes]
- id: project-admin-nonce
  nonce: "0x5f8ffda314db41ceeab1981ddae60af54c97a474"
  min: 1
  says: the project admin key has sent a transaction
  for: [action, notes]
- id: upgrade-auth
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  lines: [1106, 1107]
  has: "_checkProjectAdmin();"
  says: the module's upgrade runs the project admin check
  for: [notes]
- id: upgrade-check
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  lines: [1468, 1470]
  has: "if (msg.sender != _storage().projectAdmin) {"
  says: only the stored project admin passes the upgrade check
  for: [notes]
- id: wallet-validator
  call: "0xaf64a91be2c9d29b13f6b4940471c51eeb373ab6"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0x68c4aecf00b82631d3832836c59a88e2f6a2e910", "0x"]
  is: true
  says: wallet 0xaf64…3ab6 has another validator installed, so its owner can still act
  for: [action, notes]
- id: module-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x9e8ab2d333915f4ab55f94c9cef5449672472df2"]
  is: "0"
  says: the module holds no ETH at the block
  for: [whose, notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "a code account vouches for its signature from its own code; recovery costs 2,800 gas plus 3,100 cold or 200 warm"
  for: [what]
- id: whose
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 25
  has: "@author MynaWallet Inc."
  says: the module is MynaWallet's, and the wallets that install it are users' accounts
  for: [project, whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29136-abc2-711f-ae1c-6a41cdd9e4e0, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 and user-operation checks recover the stored session key with ECDSA only; the key is Valid and unpaused, and each wallet can revoke and add a key."
  claims: "8a9c131ca8fe6d3b253f37f34617accebbf27ccf63071f557eed7e5f2394d3ca"
- who: "skylenet:T-01a29136-abc2-711f-ae1c-6a41cdd9e4e0, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 and user-operation checks recover the stored session key with ECDSA only; the key is Valid and unpaused, and each wallet can revoke and add a key."
  claims: "ee441d7dd6576afbe0ca2d7a572cda31f0c6c57de1c683e075bb9b53ec9f9567"
related: []
---

## What happens

MynaWallet wallets register a session key in this module. It accepts the key's ECDSA signature for ERC-1271 checks; user-operation validation reverts for this key (empty permissions). Once the key's account has real code, the recovery fails before its code runs. Each wallet can replace it first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xb9d14d0836f57488eca157d14c2feda63c29305c#code) recovers the session key with ECDSA and accepts it only if it equals the wallet's stored key; it never asks the key's account.
- [_validateSessionKeyAndSignature](https://etherscan.io/address/0xb9d14d0836f57488eca157d14c2feda63c29305c#code) does the same recovery in user-operation validation; for this key, the validation then reverts on its empty permissions.
- One key, [0x56ce…2c46](https://etherscan.io/address/0x56ce46c6d238075db669854b55e22f8335cf2c46), is a valid session key of several wallets, among them 0xaf64…3ab6 and 0xa688…bf08.

## Reviewer notes

### Mechanism

The proxy runs SessionKeyValidator (MynaWallet). It checks a stored session key in two places, both by ECDSA recovery, never calling the key's account. User-operation validation (_validateUserOpSignature, line 294) calls _validateSessionKeyAndSignature, which recovers the eth-signed userOpHash and reverts unless it equals the stored key (lines 394-396). For this key that path stops after the recovery: the key is type 0 (MynaPay) with empty permissions, so the dispatch (line 419) reaches _validateMynaPay and abi.decode of the empty permissions reverts (lines 497, 594); no operation validates with it. The ERC-1271 check (ValidatorBase lines 95-125, calling _validateSignature, lines 437-465) recovers the eth-signed hash and accepts only the stored key, without a permissions check; it is live (status Valid, not paused). Once the key's account holds real code, ecrecover returns nothing for its signature unless its code vouched earlier in the transaction, so the ERC-1271 check stops accepting it. It runs in a bundler's validation (a signer that is not the sender) and a view signature check, where the key's code cannot have run first; no vouch helps (unfixed: no-vouch). Each wallet calls revokeSessionKey itself (line 235) and addSessionKey (line 135) with an EIP-712 signature from the project admin (line 1378). The owner acts through another installed validator (0x68c4aecf…); the key's holder cannot rotate it. Upgrades need the project admin (lines 1106, 1469).

### Checks

- Header facts: this address alone, at block 26,660,000; proxy code 130 bytes; implementation 0xb9d14d08….
- EIP-1967 implementation slot 0xb9d14d08…; admin slot empty; _authorizeUpgrade and _checkProjectAdmin (lines 1106-1107, 1468-1470) require the project admin 0x5f8f…a474 (no code, nonce 1).
- Module state: paused() false; maxSessionKeys 50; managedRecipient 0xe970…5e18; authorityManager 0xd2a5…2d40; holds no ETH.
- Session key 0x56ce…2c46: no code, nonce 0; status 2 (Valid) on the 13 wallets that emitted SessionKeyAdded for it, among them 0xaf64…3ab6 and 0xa688…bf08 (checked); data: type 0 (MynaPay), validAfter 0, validUntil 4294967295, not revoked; permissions empty, and abi.decode of empty permissions reverts.
- 32 accounts installed the module (ModuleInitialized events); 13 added this key; no revocation or uninstall event.
- The 13 key-holding wallets held 0.128 ETH at the block (56.9 JPYC in one, 0.000003 USDC in another); the 32 installing wallets held 0.131 ETH; the module holds nothing.
- Ruled out: an ERC-1271 or direct path for the key in user-operation validation; a different pattern (stored key compared); a duplicate (the other SessionKeyValidator card is another contract).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845 (ModuleInstalled events, type 1).
- 2026-12-20: checked for #3854; corrected for the empty-permissions guard and moved to findings/.
