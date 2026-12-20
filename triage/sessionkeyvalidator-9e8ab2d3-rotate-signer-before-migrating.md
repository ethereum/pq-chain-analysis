---
id: sessionkeyvalidator-9e8ab2d3-rotate-signer-before-migrating
format: 2
title: MynaWallet session key stops validating once its account takes real code
status: candidate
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
  says: validation recovers the session key's signature with ECDSA and reverts unless it matches the stored key
  for: [what, evidence-1, justification]
- id: in-validation
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 294
  has: "function _validateUserOpSignature(PackedUserOperation calldata userOp, bytes32 userOpHash)"
  says: the check runs in the account's user-operation validation
  for: [what, notes]
- id: revoke
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  lines: [235, 236]
  has: "address wallet = msg.sender;"
  says: revokeSessionKey acts for the calling wallet
  for: [justification, action]
- id: add
  source: "0xb9d14d0836f57488eca157d14c2feda63c29305c"
  file: src/modules/validators/SessionKeyValidator.sol
  line: 135
  has: "function addSessionKey(AddSessionKeyParams calldata params) external override whenNotPaused {"
  says: a wallet adds a session key by its own call
  for: [justification, action]
- id: key-valid-1
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: getSessionKeyStatus(address,address)(uint8)
  args: ["0xaf64a91be2c9d29b13f6b4940471c51eeb373ab6", "0x56ce46c6d238075db669854b55e22f8335cf2c46"]
  is: 2
  says: key 0x56ce…2c46 is a valid session key of wallet 0xaf64…3ab6 (status 2, Valid)
  for: [evidence-2]
- id: key-valid-2
  call: "0x9e8ab2d333915f4ab55f94c9cef5449672472df2"
  fn: getSessionKeyStatus(address,address)(uint8)
  args: ["0xa688edd08e75674bfeebe33fe78300e3d800bf08", "0x56ce46c6d238075db669854b55e22f8335cf2c46"]
  is: 2
  says: the same key is a valid session key of wallet 0xa688…bf08
  for: [evidence-2]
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
  for: [notes]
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
reviews: []
related: []
---

## What happens

MynaWallet accounts install this module to let a session key sign their operations. Validation accepts an operation only if its signature recovers to a stored session key. Once that key's account holds real code, its signatures stop counting: the recovery runs before any code of the key.

## Evidence

- [_validateSessionKeyAndSignature](https://etherscan.io/address/0xb9d14d0836f57488eca157d14c2feda63c29305c#code) recovers the session signature with ECDSA and reverts unless it equals the stored key.
- One key, [0x56ce…2c46](https://etherscan.io/address/0x56ce46c6d238075db669854b55e22f8335cf2c46), is a valid session key of several wallets, among them 0xaf64…3ab6 and 0xa688…bf08.

## Reviewer notes

### Mechanism

The proxy runs SessionKeyValidator (MynaWallet). _validateUserOpSignature (line 294) parses the session key and signature from the operation's signature and calls _validateSessionKeyAndSignature, which recovers userOpHash's eth-signed hash with OpenZeppelin ECDSA (line 394) and reverts on mismatch (line 396). There is no ERC-1271 path for a key with code. The check runs in a bundler's validation, where the key's code cannot have run first, so no vouch helps (`unfixed: no-vouch`). A wallet adds keys with addSessionKey (its own call, plus a signature of the authority manager, line 187) and removes them with revokeSessionKey (its own call). So each wallet can replace a key before it migrates; the key's holder cannot do it for them.

### Checks

- eth_getCode at block 26,660,000: 130 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xb9d14d0836f57488eca157d14c2feda63c29305c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: no answer
- the verified source of 0xb9d14d0836f57488eca157d14c2feda63c29305c can upgrade: _authorizeUpgrade in SessionKeyValidator does not always revert
- Sourcify/Blockscout/Routescan for 0x9e8ab2d333915f4ab55f94c9cef5449672472df2: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xb9d14d0836f57488eca157d14c2feda63c29305c: verified, name SessionKeyValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Session key 0x56ce…2c46: no code and nonce 0 at the block (presumed live); getSessionKeyStatus returns 2 (Valid) for wallets 0xaf64…3ab6 and 0xa688…bf08; getActiveSessionKeys lists it for six of the first twelve installing wallets read (0xaf64…3ab6, 0xa688…bf08, 0x535a…89ed, 0x8e5f…672a, 0x73f7…0780, 0x4c99…6c3f).
- 32 accounts emitted ModuleInstalled for this module (type 1) up to block 26,660,000 (XATU logs).
- Ruled out: an ERC-1271 or direct path for the key in validation; the authority signature at line 187 gates adding a key, not validating one.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845 (ModuleInstalled events, type 1).
