---
id: mgdcompanyl2sync-2f00435f-rotate-signer-before-migrating
format: 2
title: Mint Gold Dust L2 sync stops if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signing key's account moves to real code; the owner Safe can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f00435f003d6568933586b4a272c6c6b481e0ad'
  name: MgdCompanyL2Sync
  project: mint-gold-dust
  code: verified
  code_url: https://etherscan.io/address/0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1#code
  proxy_of: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  copies: 2
  family: ff13fca7cb102ddf1cbc68c086997978
  upgradeable: 'yes'
  admin: '0x53e3a7ece7555c5bc69afbd8df8df7b056339ab0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signing key with setPublicKey here and on the L2 contract together, before that key's account
  moves to real code.
evidence_level: source
checks:
- id: author
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/MgdCompanyL2Sync.sol
  line: 11
  has: /// @author Mint Gold Dust LLC
  says: the verified source names Mint Gold Dust LLC as its author
  for:
  - project
  - what
- id: setval-sig
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/MgdCompanyL2Sync.sol
  lines:
  - 58
  - 78
  has: require(_verifySignature(publicKey, structHash, mgdSignature), "Invalid signature");
  says: setValidatorWithL2Sync requires a signature of the stored publicKey, sends the change to L2 and applies
    it
  for:
  - evidence-1
  - what
- id: wl-sig
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/MgdCompanyL2Sync.sol
  lines:
  - 90
  - 110
  has: _performL2Call(CrossAction.SetWhitelist, account, state, deadline, mgdSignature);
  says: whitelistWithL2Sync requires the same signature, sends the change to L2 and applies it
  for:
  - evidence-1
  - what
- id: send-l2
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/MgdCompanyL2Sync.sol
  line: 190
  has: messenger.sendMessage(crosscompany, message, 1000000);
  says: the change is sent to the cross-domain contract through the messenger
  for:
  - what
- id: recover
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/utils/MgdEIP712L2Sync.sol
  line: 123
  has: address signer = ECDSAUpgradeable.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/utils/MgdEIP712L2Sync.sol
  line: 124
  has: return signer == expectedSigner;
  says: the recovered address is compared with the expected signer only
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: lib/v2-contracts/contracts/marketplace/MintGoldDustCompany.sol
  lines:
  - 80
  - 84
  has: publicKey = _mintGoldDustPublicKey;
  says: setPublicKey, onlyOwner, stores a new non-zero key
  for:
  - action
  - evidence-2
  - justification
- id: direct-setval
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: lib/v2-contracts/contracts/marketplace/MintGoldDustCompany.sol
  lines:
  - 87
  - 93
  has: isAddressValidator[_address] = _state;
  says: the owner can set a validator here without a signature
  for:
  - what
- id: direct-wl
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: lib/v2-contracts/contracts/marketplace/MintGoldDustCompany.sol
  lines:
  - 96
  - 102
  has: isArtistApproved[_address] = _state;
  says: the owner or a validator can whitelist an artist here without a signature
  for:
  - what
- id: pubkey
  call: '0x2f00435f003d6568933586b4a272c6c6b481e0ad'
  fn: publicKey()(address)
  is: '0x2c703529fed699921487c6d362893cab3ca21752'
  says: the stored signing key at the block
  for:
  - action
  - what
- id: pubkey-eoa
  code: '0x2c703529fed699921487c6d362893cab3ca21752'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: pubkey-nonce
  nonce: '0x2c703529fed699921487c6d362893cab3ca21752'
  is: 0
  says: the signing key has never sent a transaction (presumed live)
  for:
  - notes
- id: owner
  call: '0x2f00435f003d6568933586b4a272c6c6b481e0ad'
  fn: owner()(address)
  is: '0x098809af9e0650ed1fd9c7615021d9384032a613'
  says: the owner is this Safe
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x098809af9e0650ed1fd9c7615021d9384032a613'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - action
  - evidence-2
  - justification
- id: admin-owner
  call: '0x53e3a7ece7555c5bc69afbd8df8df7b056339ab0'
  fn: owner()(address)
  is: '0x098809af9e0650ed1fd9c7615021d9384032a613'
  says: the same Safe owns the ProxyAdmin
  for:
  - notes
- id: messenger
  call: '0x2f00435f003d6568933586b4a272c6c6b481e0ad'
  fn: messenger()(address)
  is: '0x866e82a600a1414e583f7f13623f1ac5d58b0afa'
  says: the messenger is set
  for:
  - notes
- id: cross
  call: '0x2f00435f003d6568933586b4a272c6c6b481e0ad'
  fn: crossDomainMGDCompany()(address)
  is: '0xbb78e27ec1236d46e6d51b130665b701cc5d89d0'
  says: the cross-domain contract is set, so the synced path does not revert on it
  for:
  - what
- id: cross-chain
  storage: '0x2f00435f003d6568933586b4a272c6c6b481e0ad'
  slot: '0x61aced8c5770c0c87dc43720e6727c6d7e783173d88587bda0edf1a603612573'
  is: '0x0000000000000000000000000000000000000000000000000000000000002105'
  says: the cross chain id is 8453
  for:
  - notes
- id: l2-same-key
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/MgdCompanyL2Sync.sol
  lines:
  - 117
  - 118
  has: The public keys in both networks should be the same
  says: the source states the key must be the same on both networks
  for:
  - action
- id: l2-verify
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/MgdCompanyL2Sync.sol
  line: 130
  has: if (_verifySignature(publicKey, structHash, mgdSignature)) {
  says: receiveL1Sync checks the relayed signature against the receiving contract's own publicKey
  for:
  - action
- id: l2-softfail
  source: '0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1'
  file: src/MgdCompanyL2Sync.sol
  lines:
  - 143
  - 145
  has: emit FailedReceiveL1Sync(action, account, state);
  says: on a mismatch the receiving side only emits an event
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2f00435f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: rotating setPublicKey here alone leaves the L2 counterpart checking the old key, so syncs
    silently fail there; the card should say to replace the key on this contract and on its L2 counterpart together
    (the card was edited after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: MgdCompanyL2Sync sync functions need an ECDSA signature from the stored
    publicKey; owner Safe can setPublicKey. Corrected after a refuter: the action now says to replace the key here
    and on the L2 contract together. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ef8f2258b493edcd9511b5057d3081b6ee8ffa327b8128e0e494be74fad027ba"
related: []
---

## What happens

This Mint Gold Dust contract syncs validator and artist approvals to its L2 contract only with an ECDSA signature from one stored key. If that key's account moves to real code, syncing reverts; an EIP-7702 delegation keeps working. The owner can still approve here unsynced.

## Evidence

- [setValidatorWithL2Sync and whitelistWithL2Sync](https://etherscan.io/address/0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1#code) require that ECDSA recovers the stored publicKey.
- [setPublicKey](https://etherscan.io/address/0xb7c8621f063c6b1a55ccd53ef13e01b76705afd1#code) lets the owner, a 2-of-5 Safe, replace the key.

## Reviewer notes

### Mechanism

The proxy runs MgdCompanyL2Sync. setValidatorWithL2Sync (onlyOwner, lines 58-78) and whitelistWithL2Sync (owner or validator, lines 90-110) require chain id 1, a deadline not passed, and _verifySignature(publicKey, ...) (line 74, 106), which recovers the EIP-712 digest with OpenZeppelin ECDSAUpgradeable.recover (MgdEIP712L2Sync line 123, a plain ecrecover at ECDSAUpgradeable line 139) and compares it with publicKey (line 124). They then send the change to the cross-domain contract through the messenger (line 190) and apply it here. Under EIP-8151 a key with real code recovers nothing, recover reverts, and both functions revert. receiveL1Sync on the L2 side checks the relayed signature against its own publicKey (line 130; lines 117-118 say both keys should be the same) and on a mismatch only emits FailedReceiveL1Sync (lines 143-145), so a key replaced here alone makes every sync fail silently on L2. At the block: publicKey is 0x2c703529fed699921487c6d362893cab3ca21752, an account with no code and nonce 0 (presumed live); owner and ProxyAdmin owner are the Safe 0x098809af9e0650ed1fd9c7615021d9384032a613 (v1.3.0, threshold 2 of 5); messenger and crossDomainMGDCompany are set, the cross chain id is 8453. setPublicKey (MintGoldDustCompany lines 80-84) is onlyOwner and stores any non-zero address. setValidator and whitelist (lines 87-102) make the same change here with no signature, but send nothing to L2.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a key with code: _verifySignature only compares the ECDSA result with publicKey (MgdEIP712L2Sync lines 121-124).
- Ruled out: a fixed gas amount: ECDSAUpgradeable calls ecrecover as a Solidity builtin (line 139), which forwards the gas it needs; nothing here breaks with nobody migrating.
- Ruled out: path closed: publicKey is set and has no code; messenger and crossDomainMGDCompany are non-zero; the owner Safe is live (2 of 5).
- Ruled out: a rated signature-rechecked issue: the key signs a change the owner or a validator submits in the same call; no other party holds the signature before the check here. Whether the L2 side could be left with a signature it can no longer check is a different contract on another chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
