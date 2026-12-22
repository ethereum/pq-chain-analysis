---
id: cloneablewallet-77ba78c1-rotate-signer-before-migrating
format: 2
title: Wallet key and cosigner stop signing once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key or cosigner takes real code; it is replaced first, or still acts by sending
  if its partner signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  name: CloneableWallet
  code: verified
  code_url: https://etherscan.io/address/0x37932f3eca864632156ccba7e2814b51a374caec#code
  proxy_of: '0x37932f3eca864632156ccba7e2814b51a374caec'
  copies: 10278
  family: 93fafd5825dfb8c934c0ab8145f1b7a7
  upgradeable: 'no'
value:
  usd: 35866
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the key or cosigner via setAuthorized through the wallet, or emergencyRecovery, before its account
  takes real code.
evidence_level: source
checks:
- id: inv2
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  lines:
  - 730
  - 731
  has: address signer = ecrecover(operationHash, v[0], r[0], s[0]);
  says: invoke2 recovers the authorized key and its cosigner from two ECDSA signatures
  for:
  - evidence-1
  - justification
  - what
- id: inv2auth
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  line: 748
  has: require(requiredCosigner == signer || requiredCosigner == cosigner, "Invalid authorization.");
  says: invoke2 runs only when the recovered pair matches the stored authorization
  for:
  - evidence-1
  - what
- id: sendsigner
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  lines:
  - 687
  - 697
  has: require(requiredCosigner == cosigner || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1SignerSends takes the authorized key from the caller and recovers only the cosigner
  for:
  - evidence-1
  - justification
  - what
- id: sendcosigner
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  lines:
  - 637
  - 653
  has: require(requiredCosigner == signer || requiredCosigner == msg.sender, "Invalid authorization.");
  says: invoke1CosignerSends recovers only the authorized key and takes the cosigner from the caller
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  lines:
  - 553
  - 575
  has: if (address(authorizations[authVersion + uint256(signer)]) != cosigner) {
  says: isValidSignature approves a message for the wallet only from recovered signatures that match a stored pair
  for:
  - what
- id: inv0
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  line: 608
  has: require(address(authorizations[authVersion + uint256(msg.sender)]) == msg.sender, "Invalid authorization.");
  says: invoke0 lets only a key with no cosigner act alone by sending the call
  for:
  - notes
- id: setauth
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  lines:
  - 443
  - 457
  has: authorizations[authVersion + uint256(_authorizedAddress)] = _cosigner;
  says: setAuthorized adds, changes or removes an authorized key and its cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: invoked
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  line: 350
  has: require(msg.sender == address(this), "must be called from `invoke()`");
  says: setAuthorized can only be called by the wallet itself, through one of its invoke functions
  for:
  - action
  - evidence-2
- id: recovery
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  lines:
  - 468
  - 479
  has: authVersion += AUTH_VERSION_INCREMENTOR;
  says: emergencyRecovery clears all keys and installs one new key and cosigner
  for:
  - action
  - evidence-2
  - what
- id: onlyrec
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  line: 327
  has: require(msg.sender == recoveryAddress, "sender must be recovery address");
  says: the recovery address runs emergencyRecovery by sending the call itself, with no signature
  for:
  - action
  - evidence-2
  - what
- id: allgas
  source: '0x37932f3eca864632156ccba7e2814b51a374caec'
  file: CloneableWallet.sol
  line: 830
  has: call(gas, div(mload(memPtr), exp(2, 96))
  says: internalInvoke forwards all remaining gas to each call it makes
  for:
  - notes
- id: init
  call: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  fn: initialized()(bool)
  is: true
  says: this clone was initialized with its own keys
  for:
  - notes
- id: version
  call: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  fn: authVersion()(uint256)
  is: '1461501637330902918203684832716283019655932542976'
  says: 'authVersion is 1 << 160, the value init sets: no emergency recovery has run'
  for:
  - notes
- id: initlog
  logs: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  topic: '0xb39b5f240c7440b58c1c6cfd328b09ff9aa18b3c8ef4b829774e4f5bad039416'
  from: 7763715
  to: 7765714
  count: 1
  has: 733bff48f07e0572ec15865ca226b33c83927f81
  says: init at block 7,763,715 authorized key 0x733bff48f07e0572ec15865ca226b33c83927f81 with cosigner 0xdbfe417a5a212cffd1ebbb82689b42d7ee091772
  for:
  - notes
- id: authnow
  call: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  fn: authorizations(uint256)(uint256)
  args:
  - '2119373558395269846335989471427019785143235805057'
  is: '1255939072023684740966678584556586351751370184562'
  says: under the current authVersion, key 0x733bff48f07e0572ec15865ca226b33c83927f81 still has cosigner 0xdbfe417a5a212cffd1ebbb82689b42d7ee091772
  for:
  - notes
- id: keynonce
  call: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  fn: nonces(address)(uint256)
  args:
  - '0x733bff48f07e0572ec15865ca226b33c83927f81'
  is: '0'
  says: 'the wallet''s nonce for its only key is 0: no signed or sent invoke has run'
  for:
  - what
- id: keycode
  code: '0x733bff48f07e0572ec15865ca226b33c83927f81'
  is: empty
  says: the key's account has no code
  for:
  - notes
- id: cocode
  code: '0xdbfe417a5a212cffd1ebbb82689b42d7ee091772'
  is: empty
  says: the cosigner's account has no code
  for:
  - notes
- id: fundlog
  logs: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  topic: '0x88a5966d370b9919b20f3e2c13ff65706f196a4e32cc2c12bf57088f88525874'
  from: 7763715
  to: 7765714
  count: 1
  has: 113d3263c1480a800
  says: the wallet received 19.87527162 ETH at block 7,765,462 (2019), the same as its balance today
  for:
  - what
- id: recaddr
  call: '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  fn: recoveryAddress()(address)
  is: '0xd53989e178598Be7c2e4EF2938603aB06005782D'
  says: the recovery address set on this wallet
  for:
  - action
  - evidence-2
- id: reccode
  code: '0xd53989e178598be7c2e4ef2938603ab06005782d'
  is: empty
  says: 'the recovery address has no code: it is a plain key'
  for:
  - action
  - evidence-2
- id: recnonce
  nonce: '0xd53989e178598be7c2e4ef2938603ab06005782d'
  is: 0
  says: the recovery address has nonce 0
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77ba78c10efb5100ce93e611f01e272f1b9ced84'
  is: '19875271620000000000'
  says: the wallet holds 19.875 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-77ba78c1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CloneableWallet EIP-1167 clone (implementation 0x3793...caec; 19.875 ETH from one 2019 deposit;
    whose not established; richest of 10,278 copies). invoke2, invoke1SignerSends, invoke1CosignerSends and isValidSignature
    compare plain ecrecover results with the stored key/cosigner pair (key 0x733b...7f81, cosigner 0xdbfe...1772,
    both without code), no ERC-1271. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness (ETH leaves
    via a full-gas call). Keys change via setAuthorized (through invoke) or emergencyRecovery from the recovery
    address 0xd539...782d (no code, nonce 0, presumed live). Untouched since 2019 (key nonce 0, authVersion 1).
    Consistent with cloneablewallet-f28f2286. Refuter agreed with no objection.'
related: []
---

## What happens

The wallet holds 19.9 ETH, untouched since 2019, and moves funds when its key and cosigner approve, each by ECDSA signature or by sending the call itself. A key with real code stops signing; an EIP-7702 delegation keeps working. Keys are replaced via the wallet or the recovery address.

## Evidence

- The [verified source](https://etherscan.io/address/0x37932f3eca864632156ccba7e2814b51a374caec#code) checks a key and its cosigner by ECDSA against stored pairs; either can send the call instead.
- Keys are replaced through the wallet itself, or by its [recovery address](https://etherscan.io/address/0xd53989e178598be7c2e4ef2938603ab06005782d), a plain key with nonce 0, which can reset them all.

## Reviewer notes

### Mechanism

EIP-1167 clone of CloneableWallet 0x37932f3e...caec with its own state. authorizations maps a key to its cosigner under authVersion. invoke2 recovers both by ECDSA; invoke1CosignerSends recovers the key, the cosigner is msg.sender; invoke1SignerSends takes the key as msg.sender and recovers the cosigner; invoke0 needs a key with no cosigner. isValidSignature recovers against a stored pair. Under EIP-8151 a key with real code no longer recovers: invoke2 and isValidSignature fail for it; the one-signature paths work if that account sends while its partner signs. setAuthorized (through an invoke) replaces a pair; emergencyRecovery, sent by the recovery address, installs one new pair. State: init at block 7,763,715 set key 0x733bff48f07e0572ec15865ca226b33c83927f81 and cosigner 0xdbfe417a5a212cffd1ebbb82689b42d7ee091772, still authorized under authVersion 1 << 160. nonces(key) is 0 and every invoke needs that key, so no invoke or setAuthorized has run; the one deposit, 19.87527162 ETH at block 7,765,462, equals today's balance. The recovery address has no code and nonce 0: presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999; 10,278 addresses run this code.
- Ruled out: erc1271: no ERC-1271 call to keys; a key is checked only by ecrecover or as msg.sender (lines 608, 637-653, 687-697, 730-748, 553-575).
- Ruled out: direct-path: a migrated key or cosigner still sends invoke1SignerSends or invoke1CosignerSends while its partner signs; invoke0 is closed (the key's cosigner is another address); invoke2 and isValidSignature have no such route.
- Ruled out: key-state: the init pair is the only one; both have no code; who holds them is not shown, so whose is unset.
- Ruled out: unused-implementation: this clone has its own state (initialized, 19.875 ETH); the dossier names it the richest of 10,278 copies.
- Ruled out: impact: ETH leaves through internalInvoke forwarding all gas (line 830), not a 2,300-gas transfer: liveness.
- Ruled out: breaks-by-itself: Solidity ecrecover with all remaining gas; no replays for the family.
- Ruled out: consistency: same notice as cloneablewallet-f28f2286; the bulk card cloneablewallet-77ba78c1 said LOW, but a holder that must migrate first makes a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
