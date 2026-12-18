---
id: quickaccmanager-ff3f6d14-rotate-signer-before-migrating
format: 2
title: QuickAcc wallets lose a signing key once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A key whose account takes real code is no longer recovered; it must answer through ERC-1271 or be
  replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  name: QuickAccManager
  code: verified
  code_url: https://etherscan.io/address/0xff3f6d14df43c112ab98834ee1f82083e07c26bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Replace a QuickAcc key before moving its account to real code, or give the new account ERC-1271.
evidence_level: executed
checks:
- id: recover
  source: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  file: QuickAccManager.sol
  line: 86
  has: address signer = ecrecover(hash, v, r, s);
  says: each signature in the ECDSA modes is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: zero
  source: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  file: QuickAccManager.sol
  line: 87
  has: require(signer != address(0), "SV_ZERO_SIG");
  says: a recovery that returns no address is rejected, so the call reverts
  for:
  - justification
  - what
- id: erc1271
  source: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  file: QuickAccManager.sol
  lines:
  - 90
  - 100
  has: require(ERC1271_MAGICVALUE_BYTES32 == wallet.isValidSignature(hash, sig), "SV_WALLET_INVALID");
  says: a signature in the wallet mode is answered by the key's own account through ERC-1271
  for:
  - action
  - justification
  - what
- id: stored
  source: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  file: QuickAccManager.sol
  lines:
  - 336
  - 337
  has: require(identity.privileges(address(this)) == accHash, 'WRONG_ACC_OR_NO_PRIV');
  says: the wallet must store the hash of the two keys as this manager's privilege
  for:
  - evidence-1
  - what
- id: compare
  source: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  file: QuickAccManager.sol
  lines:
  - 349
  - 355
  has: require(acc.one == signer || acc.two == signer, 'SIG');
  says: the recovered address must be one of the account's two keys
  for:
  - evidence-1
  - what
- id: send-exec
  source: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  file: QuickAccManager.sol
  line: 352
  has: identity.executeBySender(txns);
  says: a both-signed call has the wallet execute the calls the signers chose
  for:
  - action
  - evidence-3
  - what
- id: self
  source: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  file: QuickAccManager.sol
  lines:
  - 159
  - 168
  has: require(msg.sender == address(this), 'ONLY_IDENTITY_CAN_CALL');
  says: in the wallet's own code, in this verified file, only the wallet itself writes a privilege
  for:
  - action
- id: store
  call: '0x5ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb7'
  fn: privileges(address)(bytes32)
  args:
  - '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  is: '0x1f430a18e9d5e7fe7b8d6004046c5e3b76854302fe5cf6d9aa3e6d04790a6424'
  says: the wallet stores the hash of those two keys as this manager's privilege at the block
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb7'
  is: 1447960343735917913
  says: the wallet it serves holds 1.448 ETH at the block
  for:
  - evidence-3
- id: replace
  call: '0x5ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb7'
  data: '0xabc5345e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000005ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000440d5828d4000000000000000000000000ff3f6d14df43c112ab98834ee1f82083e07c26bf695a1f9d6611d8b74fa5f19d688b29a4d4c78b471630ce685d5ed3804839c5ed00000000000000000000000000000000000000000000000000000000'
  from: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  is: 0x
  says: called by this manager, the wallet executes a call that stores a new key hash
  for:
  - action
  - evidence-3
  - justification
  - what
- id: replace-no
  call: '0x5ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb7'
  data: '0xabc5345e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000005ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000440d5828d4000000000000000000000000ff3f6d14df43c112ab98834ee1f82083e07c26bf695a1f9d6611d8b74fa5f19d688b29a4d4c78b471630ce685d5ed3804839c5ed00000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: INSUFFICIENT_PRIVILEGE
  says: another account cannot make the wallet execute calls
  for:
  - action
- id: direct
  call: '0x5ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb7'
  fn: privileges(address)(bytes32)
  args:
  - '0xad9c1a91cf1923783af77a575c633ed97c7f424e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the wallet gives the signing key no privilege of its own
  for:
  - notes
- id: tx
  tx: '0x0bd9bff5570a5382dbfd4a3a7fd098eb95a2d8efb368936fe12f4e7632b12725'
  to: '0xff3f6d14df43c112ab98834ee1f82083e07c26bf'
  ok: true
  says: a real both-signed call moved a wallet's tokens through this manager
  for:
  - evidence-2
- id: replay-fail
  replay: '0x0bd9bff5570a5382dbfd4a3a7fd098eb95a2d8efb368936fe12f4e7632b12725'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signing key the same call fails under the change
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x0bd9bff5570a5382dbfd4a3a7fd098eb95a2d8efb368936fe12f4e7632b12725'
  run: eip8151_signer_delegated
  ok: true
  says: a 7702 delegation at the signing key still recovers
  for:
  - evidence-2
- id: replay-eip8151
  replay: '0x0bd9bff5570a5382dbfd4a3a7fd098eb95a2d8efb368936fe12f4e7632b12725'
  run: eip8151
  ok: true
  says: the higher price alone leaves the same call succeeding
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff3f6d14, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: QuickAccManager: a PQ-17 migration notice, kept. It recovers each signature with ecrecover and requires
    it to match the two-key hash the wallet stores (lines 349-355); a key whose account takes real code counts only
    through the opt-in ERC-1271 branch (lines 90-100) or must be replaced, which the wallet can do when the manager
    calls it. A real transaction through the manager fails with real code at the signing key and succeeds with a
    7702 delegation. The manager holds $0; the wallet 0x5ff4 holds 1.448 ETH. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the manager recovers each signature with ecrecover and requires it to match the two-key hash the wallet stores (lines 349-355), with an opt-in ERC-1271 branch; a real transaction through the manager fails with real code at the signing key and succeeds with a 7702 delegation."
  claims: "6838c3295636457832e249130ebe1976257d2f1886d66cf35c49828d4900923e"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: signatures recover with ecrecover and must equal one of the two keys whose hash the wallet stores, the SmartWallet mode asks the key's own account through ERC-1271, the wallet 0x5ff4\u2026 stores this manager's privilege, executes only its call to set a new hash and refuses others, and a real both-signed call moved the wallet's tokens."
  claims: "6838c3295636457832e249130ebe1976257d2f1886d66cf35c49828d4900923e"
related: []
---

## What happens

QuickAcc wallets act through this manager, which takes signatures from the two ECDSA keys whose hash the wallet stores and runs the wallet's calls. A key whose account takes real code is no longer recovered; the key then counts only through ERC-1271, or the wallet stores a new key hash.

## Evidence

- The [verified source](https://etherscan.io/address/0xff3f6d14df43c112ab98834ee1f82083e07c26bf#code) recovers each signature with ecrecover and requires it to be one of the two keys whose hash the wallet stores.
- [This transaction](https://etherscan.io/tx/0x0bd9bff5570a5382dbfd4a3a7fd098eb95a2d8efb368936fe12f4e7632b12725) moves a wallet's tokens through this manager today and fails under the change with real code at the signing key; a 7702 delegation still works.
- The wallet [0x5ff4…0bb7](https://etherscan.io/address/0x5ff4efcf2bf31fe1ecdf58df02ccd2a80e250bb7) stores this manager's two-key hash and holds 1.448 ETH at the block; called by this manager, it stores a new key hash.

## Reviewer notes

### Mechanism

send (QuickAccManager.sol, lines 335-359) requires the wallet's privileges[this] to equal keccak256(abi.encode(acc)) (lines 336-337), hashes the call with that account hash, the wallet and the nonce (lines 340-348) and recovers each signature through SignatureValidator.recoverAddrImpl (lines 71-108). Modes EIP712 and EthSign recover with ecrecover and require a non-zero address (lines 86-87); mode SmartWallet asks the verifier named in the signature through ERC-1271 and returns its address (lines 90-100). A both-signed call requires acc.one and acc.two to equal the two recovered addresses (lines 350-351) and has the wallet execute the calls (line 352, executeBySender lines 211-221); a single signature must equal either key (line 355) and schedules the calls until acc.timelock (lines 357, 380-391). Because the manager calls executeBySender, the wallet can be made to call its own setAddrPrivilege (lines 159-168), the only function that rewrites the stored hash; at the block the wallet 0x5ff4efcf…0bb7 stores 0x1f430a18…a6424, the hash of (259200, 0xad9c…424e, 0x31f8…4cb6), and a call from the manager makes it store another hash. The two keys hold no privilege of their own in that wallet, so the manager is their only route.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signer with real code is asked through ERC-1271, which would make this not affected: mode SmartWallet does ask the key, but only when the signature names it as the verifier (lines 90-100), and the card says the key's ERC-1271 answer is what counts after migration, not that nothing changes.
- Ruled out: A fixed gas amount on the recovery: the source calls Solidity's ecrecover, which forwards all gas (line 86), and the same transaction succeeds under the change alone (run eip8151, 108,621 gas against its 156,658 limit), so this is not the fixed-gas pattern.
- Ruled out: A signature another party relies on across calls: the single-signature path schedules the signer's own calls and the signer can cancel them before they mature (lines 362-378), so migrating adds nothing to what the signer can already do; not the re-checked-signature pattern.
- Ruled out: A direct path for the keys: the wallet's executeBySender accepts any address with a non-zero privilege (lines 211-221), but the two keys have no privilege of their own in the wallet seen, so the manager's signed path is their only route.
- Ruled out: A frozen wallet after one key migrates: the remaining key signs alone and the calls run after the wallet's timelock (lines 353-358, 380-391), so the notice is about that key, not about the wallet's funds being locked.
- Ruled out: Other copies: this address is the only one running this code (copies 1), so no other address's state applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
