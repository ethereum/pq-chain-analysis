---
id: minimalmpcaccountfactory-9a632c02-entry-by-own-signature-only
format: 2
title: ZenX account factory refuses owner keys whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A key whose account takes real code can no longer sign the deploy of its own wallet here.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  name: MinimalMPCAccountFactory
  project: zenx-wallet
  code: verified
  code_url: https://etherscan.io/address/0x9a632c023fb385cfe49debd8d29a8858b7d29f14#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy each user's wallet before its owner key's account takes real code; later, that account must send
  the deploy and vouch.
evidence_level: source
checks:
- id: create-open
  source: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  file: contracts/Production/MinimalMPCAccountFactory.sol
  lines:
  - 203
  - 208
  has: ) external returns (address account) {
  says: createAccount is external with no caller modifier
  for:
  - action
  - what
- id: create-sig
  source: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  file: contracts/Production/MinimalMPCAccountFactory.sol
  line: 216
  has: if (_hashTypedDataV4(structHash).recover(ownerSig) != mpcPublicKey) revert UnauthorizedCreate();
  says: createAccount reverts unless the ECDSA-recovered address equals the mpcPublicKey argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bootstrap-sig
  source: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  file: contracts/Production/MinimalMPCAccountFactory.sol
  lines:
  - 299
  - 300
  has: if (signer != mpcPublicKey) revert UnauthorizedBootstrap();
  says: createAccountWithGuardians reverts unless the ECDSA-recovered address equals the mpcPublicKey argument
  for:
  - evidence-2
  - justification
  - what
- id: create2
  source: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  file: contracts/Production/MinimalMPCAccountFactory.sol
  line: 238
  has: 'new ERC1967Proxy{salt: _getSalt(mpcPublicKey, salt)}('
  says: the wallet is deployed by CREATE2 with a salt derived from the owner key
  for:
  - what
- id: team
  source: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  file: contracts/Production/MinimalMPCAccountFactory.sol
  line: 18
  has: '@author ZenX Wallet Team'
  says: the verified source names the ZenX Wallet Team as its author
  for:
  - project
- id: in-use
  nonce: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  is: 10
  says: 'the factory''s nonce is 10 at the block: it has created nine contracts'
  for:
  - notes
- id: prefund-doc
  source: '0x9a632c023fb385cfe49debd8d29a8858b7d29f14'
  file: contracts/Production/MinimalMPCAccountFactory.sol
  line: 338
  has: Useful for sending funds to account before creation
  says: the source documents funding a wallet's address before it is deployed
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9a632c02, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact/pattern: funds pre-sent to a wallet''s counterfactual address (documented at line 338)
    lock if the key takes code before deploy; PQ-16 with funds-locked, not PQ-21 liveness; action: createAccount
    ignores the sender, so the key''s account sending the deploy helps only if its code vouches for the signature
    in that transaction (the card was edited after this answer)'
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZenX wallet factory; moved from PQ-17 to PQ-21, INFORMATIONAL, covered (no unfixed): the key''s
    own account can send the deploy and vouch. After the refuter: the action now says send and vouch, and the notes
    name the documented funding of an address before its deploy. I kept PQ-21 and liveness against the refuter''s
    PQ-16 and funds-locked: the signature deploys a wallet and releases nothing held here, no funded undeployed
    wallet is shown, and the confirmed accountfactory-9f98a3d5 reads the same way. The old claim is about the wallets,
    and the one that holds the most, 0x94e42369, has its own row.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createAccount and createAccountWithGuardians compare ECDSA.recover with the key named in the call (216, 299-300) and name no caller; no other function deploys."
  claims: "2a87ccb4098ec305fde9683d1a507ffb80fc8cc15a930f1d588462532e5a6de0"
related: []
---

## What happens

This factory deploys ZenX smart wallets at fixed addresses, and deploys one only with an ECDSA signature of the owner key named in the call. Once that key's account has real code, the signature stops recovering and the wallet is not deployed; an EIP-7702 delegation keeps working.

## Evidence

- [createAccount](https://repo.sourcify.dev/1/0x9a632c023fb385cfe49debd8d29a8858b7d29f14) reverts unless the recovered address equals the owner key passed in the call.
- [createAccountWithGuardians](https://repo.sourcify.dev/1/0x9a632c023fb385cfe49debd8d29a8858b7d29f14) makes the same check before it deploys and enrolls guardians.

## Reviewer notes

### Mechanism

createAccount (lines 203-247) has no caller check: anyone may call it. It recovers the EIP-712 CreateAccount signature with OpenZeppelin ECDSA.recover and reverts with UnauthorizedCreate unless the result equals the mpcPublicKey argument (line 216), even when the wallet already exists. It then deploys an ERC-1967 proxy by CREATE2 with a salt of the key and salt (line 238), so the wallet's address is fixed by the key. createAccountWithGuardians (lines 274-325) does the same with the BootstrapGuardians signature (lines 299-300). No other function deploys a wallet. The factory has no admin and its configuration is immutable (getConfig at the block: implementation 0x0ff4054e874e42d73f15962c11441dfc9a6baee0, EntryPoint v0.6 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). The factory's nonce is 10 at the block, so it has created nine contracts. Under the amended text the owner key's account can call createAccount itself and vouch for the signature in that transaction, so the path stays open: no unfixed. The source says funds can be sent to a wallet's address before it is deployed (line 338); such funds wait until the deploy, which the key's account can still send and vouch for.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: createAccount and createAccountWithGuardians only compare the ECDSA result (lines 216, 299-300).
- Ruled out: a caller gate that keeps the key's account from sending the deploy itself: createAccount has none (lines 203-216), so a vouch in that transaction covers it.
- Ruled out: the old claim (a key only an upgrade replaces, checked in validateUserOp) is about the wallets this factory deploys, which run implementation 0x0ff4054e874e42d73f15962c11441dfc9a6baee0, not about this address; each wallet in use is its own row.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
