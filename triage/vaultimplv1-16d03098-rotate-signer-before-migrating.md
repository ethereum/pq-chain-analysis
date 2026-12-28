---
id: vaultimplv1-16d03098-rotate-signer-before-migrating
format: 2
title: Vault stops deposits and withdrawals if a signing key moves to real code
status: candidate
severity: HIGH
justification: Users' deposits leave only with both keys' signatures; only each key's own signature or an upgrade replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  name: VaultImplV1
  code: verified
  code_url: https://etherscan.io/address/0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4#code
  proxy_of: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  copies: 8
  family: 7f1ba5a69b8e5a9b47bd1ab857f235cc
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Replace the broker or co-signer key with setBrokerAddress or setCoSignerAddress before moving that key's
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplV1.sol
  line: 65
  has: keccak256(encodedData).toEthSignedMessageHash().recover(signature) == signer,
  says: the signature is recovered with ECDSA and compared with the stored key, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: both
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplV1.sol
  lines:
  - 277
  - 278
  has: _requireValidSignature(_coSignerAddress, encodedPayload, coSignerSignature);
  says: withdraw requires the broker's and the co-signer's signatures
  for:
  - evidence-1
  - what
- id: bothdep
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplV1.sol
  lines:
  - 215
  - 216
  has: _requireValidSignature(_brokerAddress, encodedPayload, brokerSignature);
  says: deposit requires the broker's and the co-signer's signatures
  for:
  - evidence-1
  - what
- id: depositor
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplV1.sol
  line: 222
  has: require(payload.destination == issuer, 'Invalid destination');
  says: deposits come from the users who call it
  for:
  - whose
- id: rotbroker
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplV1.sol
  lines:
  - 163
  - 167
  has: _requireValidSignature(_brokerAddress, abi.encode(address_), signature);
  says: setBrokerAddress replaces the broker key only with the current broker key's signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotco
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplV1.sol
  lines:
  - 187
  - 191
  has: _requireValidSignature(_coSignerAddress, abi.encode(address_), signature);
  says: setCoSignerAddress replaces the co-signer key only with the current co-signer key's signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setuponce
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplV1.sol
  line: 128
  has: require(!_isSetup, 'Vault is already setup');
  says: the admin's setup can run only once
  for:
  - evidence-2
- id: setupslot
  storage: '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  slot: '0x1'
  is: '0x0000000000000000000101010000000000000000000000000000000000000000'
  says: initialized, migrated and set up are true, and no next implementation is stored in the proxy
  for:
  - evidence-2
  - what
- id: broker
  call: '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  fn: getBrokerAddress()(address)
  is: '0xc4f0d3f3d8415aef676982633efeefbdfcd45703'
  says: the broker key is set
  for:
  - what
- id: cosigner
  call: '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  fn: getCoSignerAddress()(address)
  is: '0x026b13593b20a303b4f7afac9b98133095cfdf6a'
  says: the co-signer key is set
  for:
  - what
- id: brokercode
  code: '0xc4f0d3f3d8415aef676982633efeefbdfcd45703'
  is: empty
  says: the broker key has no code yet
  for:
  - notes
- id: cosignercode
  code: '0x026b13593b20a303b4f7afac9b98133095cfdf6a'
  is: empty
  says: the co-signer key has no code yet
  for:
  - notes
- id: ledger
  call: '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  fn: getLastId()(uint256)
  is: '0'
  says: no deposit or withdrawal has been recorded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  is: '0'
  says: the vault holds no ETH
  for:
  - notes
- id: upgrade
  source: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  file: contracts/vault/VaultImplBase.sol
  lines:
  - 173
  - 178
  has: function upgrade() public onlyMaintainer onlyProxy {
  says: the proxy's maintainer upgrades to the next implementation the current one names
  for:
  - what
- id: next
  call: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  fn: getNextImplementation()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no next implementation is set yet
  for:
  - what
- id: implmaint
  call: '0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x339759585899103d2ace64958e37e18ccb0504652c81d4a1b8aa80fe2126ab95'
  - '0x3fa983c5622cb3e74eafc83301b6632b6f219d87'
  is: 'true'
  says: a Safe holds the implementation's maintainer role and can set the next implementation
  for:
  - what
- id: proxymaint
  call: '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x339759585899103d2ace64958e37e18ccb0504652c81d4a1b8aa80fe2126ab95'
  - '0xcbf7852cfb31fe5d106f9d752fa457bfe7a288dd'
  is: 'true'
  says: the proxy's deployer holds its maintainer role and can call upgrade
  for:
  - what
- id: setuptx
  tx: '0x8470b2780c09f2250251f9c74d844bdf059b926ba3195cf1cd301d26a67e530f'
  to: '0x16d030982d4c178a84eb0b249cb1dc5403afb595'
  ok: true
  says: the deployer set the two keys in 2022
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
- who: r-16d03098, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VaultImplV1 proxy 0x16d03098 (EIP-1967, the address users call): deposits and withdrawals need ECDSA
    signatures of both a broker key and a co-signer key (no ERC-1271), each replaceable only by its own signature;
    setup runs once. INFORMATIONAL PQ-17 migration notice. Path live but unused: both keys set without code, no
    pause, cap or window, getLastId 0. Recovery if a key takes code first: a two-step upgrade (a 2-of-3 Safe sets
    the next implementation, then the deployer, a live account, upgrades). Holds no ETH. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit/withdraw need ECDSA sigs of stored broker and co-signer (VaultImplV1.sol:59-68,215-216,277-278); keys rotate only by own sig (163-194); keys set, path live"
  claims: "c34452087685d1128b04e36aec738afb181617744736e67acc9119a781ff63fe"
related: []
---

## What happens

Deposits and withdrawals need ECDSA signatures from a broker key and a co-signer key. Both are set, so the path is live; none has been made yet. A key whose account takes real code before signing its own replacement stops both until the maintainers upgrade; an EIP-7702 delegation still works.

## Evidence

- The [verified code](https://etherscan.io/address/0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4#code) checks both signatures with ECDSA against the stored broker and co-signer keys.
- Each key is replaced only with its own signature ([setBrokerAddress, setCoSignerAddress](https://etherscan.io/address/0xd2dfaca637c537c192c6dc3cedb7b139b1b377c4#code)); the admin's setup runs once.

## Reviewer notes

### Mechanism

The proxy delegates to VaultImplV1. deposit and withdraw (lines 203-314) each require _requireValidSignature for the stored broker key and the stored co-signer key over the payload; _requireValidSignature (lines 59-68) compares OpenZeppelin ECDSA.recover of the eth-signed hash with the stored key, with no ERC-1271 branch. setup (lines 123-137) sets both keys once (DEFAULT_ADMIN_ROLE, guarded by _isSetup, set at the block). setBrokerAddress and setCoSignerAddress (lines 163-194) replace a key only with that key's own ECDSA signature, so a key whose account has real code can no longer be replaced. The other way out is an upgrade: the implementation's maintainer (a 2-of-3 Safe 0x3fa9...9d87) sets a next implementation, now unset, and the proxy's maintainer (0xcbf7...88dd, an account without code) calls upgrade (VaultImplBase lines 173-187).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for keys with code: _requireValidSignature has none (lines 59-68).
- Ruled out: an admin reset of the keys: setup is one-time and _isSetup is true at the block (storage slot 1).
- Ruled out: an owner sweep: the implementation has no function that moves ETH or tokens except withdraw, which needs both signatures; the vault holds no ETH and the explorer lists no token transfers to it (a lead), so no amount is stated.
- Ruled out: a gas limit on the recovery: OpenZeppelin ECDSA forwards all gas to ecrecover; no replay exists for this address (two transactions ever: creation and setup).
- Ruled out: the keys already have code: both have no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read: INFORMATIONAL to HIGH: users' funds would lock, each key replaces only itself, and the maintainers' upgrade is the update path.
- 2026-12-28: pay path read under the lead's rule on #6053 (8156445080): withdraw takes any caller, so users submit the signatures and it stays out of fixed/.
