---
id: multipleownerecdsavalidator-8c4496ba-rotate-signer-before-migrating
format: 2
title: Etherspot wallet validator refuses owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c4496ba340afe5ac4148cfea9ccbbcd54093143'
  name: MultipleOwnerECDSAValidator
  project: etherspot
  code: verified
  code_url: https://etherscan.io/address/0x8c4496ba340afe5ac4148cfea9ccbbcd54093143#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new owner key with addOwner on the wallet before an owner moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8c4496ba340afe5ac4148cfea9ccbbcd54093143'
  file: src/modular-etherspot-wallet/modules/validators/MultipleOwnerECDSAValidator.sol
  line: 49
  has: address signer = hash.recover(userOp.signature);
  says: validateUserOp recovers the operation's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x8c4496ba340afe5ac4148cfea9ccbbcd54093143'
  file: src/modular-etherspot-wallet/modules/validators/MultipleOwnerECDSAValidator.sol
  line: 52
  has: '!ModularEtherspotWallet(payable(msg.sender)).isOwner(signer)'
  says: the recovered signer must be an owner of the calling wallet, else validation fails
  for:
  - evidence-1
  - what
- id: team
  source: '0x8c4496ba340afe5ac4148cfea9ccbbcd54093143'
  file: src/modular-etherspot-wallet/modules/validators/MultipleOwnerECDSAValidator.sol
  line: 8
  has: import {ModularEtherspotWallet} from "../../wallet/ModularEtherspotWallet.sol";
  says: the module is written for Etherspot's modular wallet
  for:
  - project
- id: addowner-src
  source: '0x8c4496ba340afe5ac4148cfea9ccbbcd54093143'
  file: src/modular-etherspot-wallet/access/AccessController.sol
  line: 54
  has: function addOwner(address _newOwner) external onlyOwnerOrSelf {
  says: addOwner is open to an owner or the wallet itself
  for:
  - action
  - evidence-3
  - what
- id: installed
  call: '0x8c4496ba340afe5ac4148cfea9ccbbcd54093143'
  fn: isInitialized(address)(bool)
  args:
  - '0x48deabed3f471f825346fd713a13064b7535a4e1'
  is: true
  says: the module is initialized for wallet 0x48deabed
  for:
  - what
- id: walletmod
  call: '0x48deabed3f471f825346fd713a13064b7535a4e1'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0x8c4496ba340afe5ac4148cfea9ccbbcd54093143'
  - 0x
  is: true
  says: wallet 0x48deabed has this module installed as a validator
  for:
  - notes
- id: ownercount
  call: '0x48deabed3f471f825346fd713a13064b7535a4e1'
  fn: ownerCount()(uint256)
  is: 1
  says: the wallet has one owner
  for:
  - notes
- id: owner
  call: '0x48deabed3f471f825346fd713a13064b7535a4e1'
  fn: isOwner(address)(bool)
  args:
  - '0xe2a4e1ba32cfdeeba17eef95125b3ed7ec3c2a61'
  is: true
  says: 0xe2a4e1ba, the signer recovered from the wallet's operation, is its owner
  for:
  - notes
- id: ownercode
  code: '0xe2a4e1ba32cfdeeba17eef95125b3ed7ec3c2a61'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: ep
  call: '0x48deabed3f471f825346fd713a13064b7535a4e1'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the wallet trusts EntryPoint v0.7
  for:
  - notes
  - what
  - justification
- id: addowner
  call: '0x48deabed3f471f825346fd713a13064b7535a4e1'
  data: '0x7065cb48000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe2a4e1ba32cfdeeba17eef95125b3ed7ec3c2a61'
  is: 0x
  says: a direct addOwner call from the owner succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: addowner-other
  call: '0x48deabed3f471f825346fd713a13064b7535a4e1'
  data: '0x7065cb48000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x77162eb08a150e126c20e6e8d0601a3b451a5e7b'
  reverts_with: '0x11d9f091'
  says: the same call from a non-owner reverts with OnlyOwnerOrSelf
  for:
  - evidence-3
- id: tx
  tx: '0x69cd11e29927a94148296093293e9ec427f448d647ec8028cb2100e74458a0f2'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a handleOps transaction to EntryPoint v0.7 succeeded
  for:
  - evidence-2
- id: logs
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 24428646
  to: 24428646
  has: 8c4496ba340afe5ac4148cfea9ccbbcd54093143
  says: a UserOperationEvent in that block carries a nonce keyed to this module
  for:
  - evidence-2
- id: exec-direct
  call: '0x48deabed3f471f825346fd713a13064b7535a4e1'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe2a4e1ba32cfdeeba17eef95125b3ed7ec3c2a61'
  reverts_with: '0xac52ccbe'
  says: the owner's direct call to execute reverts with AccountAccessUnauthorized
  for:
  - evidence-3
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction
  for:
  - justification
  - what

- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.7 handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c4496ba, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the card should say no-vouch: the recovery runs in ERC-4337 validation, reachable only
    from the EntryPoint, before the owner''s code can vouch (ruling on ERC-4337 validation); pattern/justification:
    the addOwner replacement is on the wallet, not at this address, so it does not make this module covered (#4265);
    keep PQ-17 INFORMATIONAL with unfixed no-vouch (the card was edited after this answer)'
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Etherspot validator module; re-labelled from fixed signers to owners a wallet can replace, PQ-17,
    INFORMATIONAL, unfixed: no-vouch. The recovery runs in ERC-4337 validation. The owner can add a key by a direct
    call, but on the wallet, not at this module. I first corrected the draft to covered on that ground; the refuter
    objected, and I restored no-vouch, as the confirmed card of the sibling module 0x0ea25bf9 says. The lead is
    asked on the task whether #4302 reaches this case.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers with ECDSA and asks the wallet's isOwner (44-71); only the EntryPoint reaches it; the owner's direct addOwner passes and execute reverts."
  claims: "8a13aa84870f1579f44779ce196106e7864995ccce081d3223548f572ee6575b"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself (check handleops-open), so its wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner sends its own operation to EntryPoint v0.7 handleOps (check handleops-open); a coded owner wallet runs first and vouches; self-bundling is covered under the owner's 12-23 ruling"
  claims: "51ae47efde537b689690daafc29116198583b702db05fb92b64971c112e1d92f"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner sends its own operation to EntryPoint v0.7 handleOps (check handleops-open); a coded owner wallet runs first and vouches; self-bundling is covered under the owner's 12-23 ruling"
  claims: "6feee41992b06dc81c2665dbc2cf48ba4a4d4989796e193e33d5ebe6abc70697"

related: []
---

## What happens

This module approves operations of the Etherspot wallets that install it when ECDSA recovers an owner. An owner whose account takes real code can bundle its own operation on EntryPoint v0.7, so its wallet runs first and vouches; it can also add a key by a direct call.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x8c4496ba340afe5ac4148cfea9ccbbcd54093143#code) recovers the signer with ECDSA and passes only if the calling wallet's isOwner returns true.
- [An operation](https://etherscan.io/tx/0x69cd11e29927a94148296093293e9ec427f448d647ec8028cb2100e74458a0f2) of wallet 0x48deabed passed this module's check through the EntryPoint.
- On [wallet 0x48deabed](https://etherscan.io/address/0x48deabed3f471f825346fd713a13064b7535a4e1#code) its owner's direct addOwner call succeeds, while its direct execute call reverts.

## Reviewer notes

### Mechanism

The wallet (ERC-7579, EntryPoint v0.7) picks the validator from the top 20 bytes of the operation's nonce and calls this module's validateUserOp. It recovers the signer of the userOpHash with Solady ECDSA (line 49) and asks the calling wallet isOwner(signer) (line 52); no code-size branch and no ERC-1271 call. The wallet 0x48deabed has this module installed and initialized, one owner (0xe2a4e1ba, no code at the block) and three guardians; it holds about 0.011 ETH and 9.7 USDC. execute is open only to the EntryPoint or the wallet itself (a direct call from the owner reverts AccountAccessUnauthorized), so the owner acts by user operations, whose signature is recovered in ERC-4337 validation; the owner can bundle its own operation on EntryPoint v0.7 (check handleops-open), so its coded wallet runs first and vouches for the signature. The owner set is stored in the wallet: addOwner and removeOwner sit behind onlyOwnerOrSelf, a plain msg.sender check, and a simulated addOwner from the owner succeeds while one from the bundler reverts; so an owner that migrated unprepared adds a new ECDSA key directly and nothing locks (impact liveness). That key is replaced on the wallet, not at this module, and the owner can also bundle its own operation on EntryPoint v0.7: covered by the amended text. The path is live: an operation of that wallet passed this module in block 24,428,646.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed-shortcut card (direct call open): the owner's direct execute call reverts, so wallet actions need a validated operation; only the key management (addOwner) is open by a direct call.
- Covered by the amended text: an owner can bundle its own operation on EntryPoint v0.7 (check handleops-open), so its coded wallet runs first and vouches for its signature.
- Ruled out: an ERC-1271 path for owners with code: validateUserOp (lines 44-71) and isValidSignatureWithSender (line 79) recover with ECDSA only; a counterparty checking the wallet's own signature is a separate issue, not filed here.
- Ruled out: a fixed signer set: owners are stored in the wallet and replaceable by addOwner/removeOwner and by a guardian proposal reaching 60% of three guardians.
- Ruled out: an implementation never used: this module is called directly (not behind a proxy) and is installed in wallet 0x48deabed, whose operation it validated in block 24,428,646.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the owner can bundle its own ERC-4337 operation on EntryPoint v0.7, so its wallet vouches; covered by the amended text, moves to fixed/.
