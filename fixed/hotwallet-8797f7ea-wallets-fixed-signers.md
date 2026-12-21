---
id: hotwallet-8797f7ea-wallets-fixed-signers
format: 2
title: Hotwallet's withdrawals stop if all three fixed signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if all three fixed main signers move their accounts to real code; no function replaces
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  name: Hotwallet
  code: verified
  code_url: https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the main signers move any funds to a new deployment with replaceable signers before the last main signer
  account takes real code.
evidence_level: source
checks:
- id: decl
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  line: 54
  has: mapping(address => bool) private isSignerMapping;
  says: the main signer mapping is private and only the contract writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 70
  - 83
  has: isSignerMapping[signer] = true;
  says: the constructor writes each of the three main signers into the mapping
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  call: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  fn: ALLOWED_SIGNERS_COUNT()(uint256)
  is: '3'
  says: the contract's main signer count is three
  for:
  - evidence-1
  - justification
  - what
- id: onlymain
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 110
  - 113
  has: require(isSigner(msg.sender), "Caller is not a main signer");
  says: a call must come from a main signer
  for:
  - justification
  - what
- id: recover
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 344
  - 347
  has: .recover(signature);
  says: the second signer is recovered from the signed hash with ECDSA recover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-lib
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  line: 24
  has: using ECDSA for bytes32;
  says: the contract uses OpenZeppelin ECDSA for signature recovery
  for:
  - evidence-2
  - what
- id: ismain
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  line: 350
  has: require(isSignerMapping[recoveredAddress], "Invalid second signer");
  says: the recovered address must be a main signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: different
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  line: 351
  has: require(recoveredAddress != msg.sender, "Signatures must be from different signers");
  says: the recovered signer must differ from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: send-eth
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 256
  - 275
  has: verifyMultiSig(toAddress, messageHash, expireTime, nonce, signature);
  says: sendMultiSig needs a main signer caller and a second signature, then sends ETH
  for:
  - action
  - evidence-3
  - what
- id: send-token
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 288
  - 310
  has: verifyMultiSig(toAddress, messageHash, expireTime, nonce, signature);
  says: sendMultiSigToken needs a main signer caller and a second signature, then sends tokens
  for:
  - action
  - evidence-3
  - what
- id: admin-add
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 187
  - 200
  has: verifyMultiSig(newSigner, messageHash, expireTime, nonce, signature);
  says: addSubWalletSigner needs a main signer caller and a second signature
  for:
  - evidence-3
  - what
- id: admin-remove
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 217
  - 229
  has: verifyMultiSig(signerToRemove, messageHash, expireTime, nonce, signature);
  says: removeSubWalletSigner needs a main signer caller and a second signature
  for:
  - evidence-3
  - what
- id: oz-ecrecover
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA recovers the signer with the ecrecover precompile
  for:
  - evidence-2
  - justification
  - what
- id: oz-empty
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: an empty ecrecover result becomes InvalidSignature
  for:
  - evidence-2
  - justification
  - what
- id: oz-recover
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 91
  - 95
  has: _throwError(error, errorArg);
  says: recover throws the error that tryRecover returns
  for:
  - evidence-2
  - what
- id: oz-revert
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts when ecrecover returns no address
  for:
  - evidence-2
  - justification
  - what
- id: s1-is
  call: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  fn: isSigner(address)(bool)
  args:
  - '0x844a96bb663af307f3219e433920669b019d550c'
  is: true
  says: the first main signer is set at the block
  for:
  - what
- id: s2-is
  call: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  fn: isSigner(address)(bool)
  args:
  - '0xe7f471f3bc88e020dee1c9b2e9feaab563a7e3c7'
  is: true
  says: the second main signer is set at the block
  for:
  - what
- id: s3-is
  call: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  fn: isSigner(address)(bool)
  args:
  - '0x6ee4b2b6bf89b614d61f01167365bd2519d11f61'
  is: true
  says: the third main signer is set at the block
  for:
  - what
- id: s1-code
  code: '0x844a96bb663af307f3219e433920669b019d550c'
  is: empty
  says: the first main signer account has no code at the block
  for:
  - notes
- id: s2-code
  code: '0xe7f471f3bc88e020dee1c9b2e9feaab563a7e3c7'
  is: empty
  says: the second main signer account has no code at the block
  for:
  - notes
- id: s3-code
  code: '0x6ee4b2b6bf89b614d61f01167365bd2519d11f61'
  is: empty
  says: the third main signer account has no code at the block
  for:
  - notes
- id: safe-mode
  call: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  is: '0'
  says: the wallet holds no ETH at the block
  for:
  - notes
- id: sub-check
  source: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  file: contracts/Hotwallet.sol
  lines:
  - 118
  - 121
  has: require(isSubWalletSigner[msg.sender], "Caller is not a subWallet signer");
  says: sub-wallet signers are checked only as the caller, not by a signature
  for:
  - notes
- id: no-1271
  selector: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature-validation selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x8797f7ead84a2e356ac6278b26933218a1449bf3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature-validation selector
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
- who: r-8797f7ea, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Hotwallet 0x8797f7ea: moved from rotate-signer-before-migrating to wallets-fixed-signers (PQ-17,
    INFORMATIONAL, candidate, source). The three main signers are written only in the constructor (Hotwallet.sol
    lines 54, 70-83; ALLOWED_SIGNERS_COUNT 3) and no function replaces them; onlyMainSigner requires isSigner(msg.sender)
    (lines 110-113); verifyMultiSig recovers the second signer with OpenZeppelin ECDSA (lines 344-350) and requires
    another main signer, reverting when ecrecover returns zero. The wallet holds no ETH, value $0; all three signer
    EOAs have no code. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the three main signers are set only in the constructor (isSignerMapping written nowhere else, no proxy or upgrade), verifyMultiSig recovers the second signer with ECDSA and requires another main signer, and OpenZeppelin ECDSA reverts when ecrecover returns zero; all checks re-ran green at block 26,438,999. Correctly moved to wallets-fixed-signers (PQ-17)."
  claims: "243baa54f4deccb6eb505210a48b61396bd5f028ea3fac5971e71c9477267fba"
related: []
---

## What happens

Hotwallet is a three-signer multisig: withdrawals and signer-pool changes need a main signer caller and a second main signer's ECDSA signature recovering to another main signer. Its main signers are fixed in the constructor. Once all three have real code, no signature recovers and those calls stop.

## Evidence

- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) sets the three main signers in the constructor and no function replaces them.
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) recovers the second signer with OpenZeppelin ECDSA and requires another main signer; the library reverts when ecrecover returns no address.
- [Hotwallet code](https://etherscan.io/address/0x8797f7ead84a2e356ac6278b26933218a1449bf3#code) calls verifyMultiSig in sendMultiSig, sendMultiSigToken, addSubWalletSigner and removeSubWalletSigner before moving funds or changing the signer pool.

## Reviewer notes

### Mechanism

Hotwallet stores its main signers in the private mapping isSignerMapping (line 54). The constructor (lines 70-83) requires allowedSigners.length == ALLOWED_SIGNERS_COUNT (3) and sets isSignerMapping[signer] = true for each; no other function writes it and the contract has no proxy, delegatecall or upgrade. onlyMainSigner (lines 110-113) requires isSigner(msg.sender). verifyMultiSig (lines 329-354) recovers the second signer with operationHash.toEthSignedMessageHash().recover(signature) (OpenZeppelin ECDSA: ecrecover, InvalidSignature when it returns address(0), then revert ECDSAInvalidSignature) and requires isSignerMapping[recoveredAddress] and recoveredAddress != msg.sender. sendMultiSig (line 270), sendMultiSigToken (line 303), addSubWalletSigner (line 198) and removeSubWalletSigner (line 227) call verifyMultiSig. Under EIP-8151 ecrecover returns nothing for an account with real code, so a main signer with real code keeps its msg.sender role (EIP-8141 frame transaction) but its signature stops recovering; the wallet stops when all three have real code. Sub-wallet signers are checked only by msg.sender (onlySubWalletSigner, lines 118-121), never by recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No setter or upgrade: isSignerMapping is private, its only write is line 82 in the constructor; no proxy, delegatecall or upgrade. The old issue rotate-signer-before-migrating does not fit; this is fixed-signer wallets.
- Ruled out: Not signed-shortcut-lost: a main signer with real code can still call as msg.sender, but every withdrawal and signer-pool change needs a second main signer's recovered signature, and the wallet locks when all three take real code.
- Ruled out: Sub-wallet signers are unaffected: onlySubWalletSigner (lines 118-121) checks isSubWalletSigner[msg.sender] only; no recovery.
- Ruled out: No ERC-1271 path: no isValidSignature or SignatureChecker in the source, and no ERC-1271 selector in the code.
- Ruled out: The three main signers (0x844a96bb663af307f3219e433920669b019d550c, 0xe7f471f3bc88e020dee1c9b2e9feaab563a7e3c7, 0x6ee4b2b6bf89b614d61f01167365bd2519d11f61) are set at the block and have no code; safeMode is false; the signed path is live today.
- Ruled out: The wallet holds no ETH at the block (Multicall3 getEthBalance 0) and the tool value is $0 (no priced tokens): impact liveness, not funds-locked; later funds would lock once all three signers take real code.
- Ruled out: No replay or transaction cited: no scan or use leads, and no transaction calling a signed function found; the finding rests on verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
