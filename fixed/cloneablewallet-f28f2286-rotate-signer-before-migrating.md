---
id: cloneablewallet-f28f2286-rotate-signer-before-migrating
format: 2
title: Wallet keys stop signing once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a key's account takes real code; it is replaced first, or still acts by sending if
  its partner signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  name: CloneableWallet
  code: verified
  code_url: https://etherscan.io/address/0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b#code
  proxy_of: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  copies: 34447
  family: 8a26da14f431a4f188fe34cc6a903c64
  upgradeable: 'no'
value:
  usd: 57576
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a key or cosigner via setAuthorized through the wallet, or emergencyRecovery, before its account
  takes real code.
evidence_level: source
checks:
- id: inv2
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: address signer = ecrecover(operationHash, v[0], r[0], s[0]);
  says: invoke2 recovers the authorized key and its cosigner from two ECDSA signatures
  lines:
  - 813
  - 814
  for:
  - evidence-1
  - justification
  - what
- id: inv2auth
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: require(requiredCosigner == signer || requiredCosigner == cosigner, "Invalid authorization.");
  says: invoke2 runs only when the recovered pair matches the stored authorization
  line: 831
  for:
  - evidence-1
  - what
- id: sendsigner
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: require(requiredCosigner == cosigner || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1SignerSends takes the authorized key from the caller and recovers only the cosigner
  lines:
  - 770
  - 780
  for:
  - evidence-1
  - justification
  - what
- id: sendcosigner
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: require(requiredCosigner == signer || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1CosignerSends recovers only the authorized key and takes the cosigner from the caller
  lines:
  - 720
  - 736
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: if (address(authorizations[authVersion + uint256(signer)]) != cosigner) {
  says: isValidSignature approves a message for the wallet only from recovered signatures that match a stored pair
  lines:
  - 624
  - 646
  for:
  - what
- id: inv0
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: require(address(authorizations[authVersion + uint256(msg.sender)]) == msg.sender, "Invalid authorization.");
  says: invoke0 lets a key with no cosigner act alone by sending the call, with no signature
  line: 691
  for:
  - notes
- id: setauth
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: authorizations[authVersion + uint256(_authorizedAddress)] = _cosigner;
  says: setAuthorized adds, changes or removes an authorized key and its cosigner
  lines:
  - 514
  - 528
  for:
  - action
  - evidence-2
  - justification
  - what
- id: invoked
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: require(msg.sender == address(this), "must be called from `invoke()`");
  says: setAuthorized can only be called by the wallet itself, through one of its invoke functions
  line: 371
  for:
  - action
  - evidence-2
- id: recovery
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: authVersion += AUTH_VERSION_INCREMENTOR;
  says: emergencyRecovery clears all keys and installs one new key and cosigner
  lines:
  - 539
  - 549
  for:
  - action
  - evidence-2
  - what
- id: onlyrec
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: require(msg.sender == recoveryAddress, "sender must be recovery address");
  says: the recovery address runs emergencyRecovery by sending the call itself, with no signature
  line: 348
  for:
  - action
  - evidence-2
  - what
- id: dapper
  source: '0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b'
  file: CloneableWallet.sol
  has: Dapper can prevent this with offchain logic and the cosigner
  says: the source names Dapper as the party that runs the cosigner logic
  line: 521
  for:
  - notes
- id: init
  call: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  fn: initialized()(bool)
  is: true
  says: this clone was initialized with its own keys
  for:
  - notes
- id: version
  call: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  fn: authVersion()(uint256)
  is: '2923003274661805836407369665432566039311865085952'
  says: 'authVersion is 2 << 160: one emergency recovery has run on this wallet'
  for:
  - notes
- id: oldpair
  call: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  fn: authorizations(uint256)(uint256)
  args:
  - '1760827675057716381726566146779935482849124342122'
  is: '538419012074706826128534902852664107775521728351'
  says: before the recovery, key 0x346e3e66013559f9b07bd97d951b11fe5e12d96a had cosigner 0x5e4f8b23ac3f0f065647210562d679c0ab1c275f
  for:
  - notes
- id: oldgone
  call: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  fn: authorizations(uint256)(uint256)
  args:
  - '3222329312388619299930250979496218502505056885098'
  is: '0'
  says: that old key is not authorized in the current version
  for:
  - notes
- id: oldtx
  tx: '0x3647c79707d697bf5b731a977817193c6ec40a0ab3de3dad62dc41e368ddc0d0'
  to: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  ok: true
  says: an earlier invoke1CosignerSends from the old cosigner, with a signature of the old key
  for:
  - notes
- id: recaddr
  call: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  fn: recoveryAddress()(address)
  is: '0x7E9b673535dD51005b3988d998A626DEe45Cb3e1'
  says: the recovery address set on this wallet
  for:
  - action
  - evidence-2
- id: reccode
  code: '0x7e9b673535dd51005b3988d998a626dee45cb3e1'
  is: empty
  says: 'the recovery address has no code: it is a plain key'
  for:
  - action
  - evidence-2
- id: recnonce
  nonce: '0x7e9b673535dd51005b3988d998a626dee45cb3e1'
  is: 1
  says: the recovery address has nonce 1
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  is: '31905807134386776800'
  says: the wallet holds 31.9 ETH
  for:
  - what
- id: recov-logs
  logs: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  topic: '0xa9364fb2836862098c2b593d2d3f46759b4c6d5b054300f96172b0394430008a'
  from: 9529013
  to: 26438999
  count: 1
  has: 8d70d1f6241f5d3adf8ae1e9c3bef5ded0b80c8f
  says: one EmergencyRecovery since deployment (block 14,611,891), authorizing key 0x8d70...0c8f with cosigner 0x5e4f...275f
  for:
  - notes
- id: auth-logs
  logs: '0xf28f22868b5d7199772034f224d1fa6f8bafac83'
  topic: '0xb39b5f240c7440b58c1c6cfd328b09ff9aa18b3c8ef4b829774e4f5bad039416'
  from: 9529013
  to: 26438999
  count: 2
  says: two Authorized events since deployment, both in 2020, before the recovery
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f28f2286, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CloneableWallet 1.1.0 EIP-1167 clone (implementation 0x989a...195b; 31.906 ETH; whose not established).
    invoke2, invoke1SignerSends, invoke1CosignerSends and isValidSignature compare plain ecrecover results with
    the stored key/cosigner pair, no ERC-1271. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness:
    a migrated key or cosigner can still send its 1-signer invoke if the other signs, but isValidSignature has no
    route. Keys change via setAuthorized (through invoke) or emergencyRecovery from the live recovery address 0x7e9b...b3e1.
    Reader correction: answered the author''s question by scanning Authorized and EmergencyRecovery logs from deployment
    (9,529,013): two Authorized in 2020, one EmergencyRecovery at 14,611,891 installing key 0x8d70...0c8f with cosigner
    0x5e4f...275f (now cited as logs checks; question removed, card confirmed); who holds them is not shown. Consistent
    with cloneablewallet-01e0237f. Refuter agreed with no objection.'
related: []
---

## What happens

The wallet, holding 31.9 ETH, moves funds when a key and its cosigner approve, each by ECDSA signature or by sending the call itself. A key with real code stops signing, message approvals included; an EIP-7702 delegation keeps working. Keys are replaced via the wallet or the recovery address.

## Evidence

- The [verified source](https://etherscan.io/address/0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b#code) checks a key and its cosigner by ECDSA against stored pairs; either can send the call instead.
- Keys are replaced through the wallet itself, or by its [recovery address](https://etherscan.io/address/0x7e9b673535dd51005b3988d998a626dee45cb3e1), a plain key, which can reset them all.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of CloneableWallet 1.1.0 (Dapper wallet code; a source comment names Dapper's cosigner logic) with its own state and 31.9 ETH. Authorizations map a key to its cosigner. invoke2 recovers both by ECDSA; invoke1CosignerSends recovers the key, the cosigner is msg.sender; invoke1SignerSends takes the key from msg.sender and recovers the cosigner; invoke0 needs a key with no cosigner as msg.sender. isValidSignature recovers one or two signatures against a stored pair. Under EIP-8151 a key with real code no longer recovers: invoke2 and isValidSignature fail for it, and the one-signature paths work only if that account sends the call while its partner signs by ECDSA. setAuthorized (through an invoke) replaces a key or cosigner; emergencyRecovery, sent by the recovery address, installs a new pair. authVersion is 2 << 160: one emergency recovery has run, and the old pair (key 0x346e3e66013559f9b07bd97d951b11fe5e12d96a, cosigner 0x5e4f8b23ac3f0f065647210562d679c0ab1c275f) is no longer authorized. The recovery address has no code and nonce 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 34,447 addresses run this code.
- Ruled out: erc1271: the wallet never asks its keys through ERC-1271; a key is checked only by ecrecover or as msg.sender (lines 691, 720-736, 770-780, 813-831).
- Ruled out: direct-path: a migrated key or cosigner still acts by sending invoke1SignerSends or invoke1CosignerSends itself while its partner signs by ECDSA (invoke0 with no cosigner); invoke2 and isValidSignature have no such route.
- Ruled out: key-state: the old pair is not authorized now (that key maps to 0 under authVersion 2 << 160); the current pair is not read, see questions.
- Ruled out: unused-implementation: this clone has its own state (initialized() true, 31.9 ETH); its implementation 0x989a2ad9acaa8c4e50b2fc6b650d6e1809b9195b is not this row.
- Ruled out: breaks-by-itself: Solidity ecrecover with all remaining gas; no constant gas in the scan and no replays for the family.
- Ruled out: consistency: cloneablewallet-01e0237f (same wallet code) is an INFORMATIONAL notice, as here; the bulk cards cloneablewallet-0af7f216 and -77ba78c1 say LOW, but a holder that must move its own account first makes a notice.
- Ruled out: reader: the open question on the current keys is answered by the reader's scan from deployment (9,529,013) to 26,438,999: Authorized twice in 2020 (0x346e... and 0x0a51..., cosigner 0x5e4f...), then one EmergencyRecovery at 14,611,891 authorizing 0x8d70d1f6...0c8f with cosigner 0x5e4f8b23...275f; who holds them is not shown, so whose stays unset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
