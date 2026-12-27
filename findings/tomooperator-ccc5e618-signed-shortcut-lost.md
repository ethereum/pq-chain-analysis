---
id: tomooperator-ccc5e618-signed-shortcut-lost
format: 2
title: Dolomite users whose accounts take real code lose transfers sent by a relayer
status: confirmed
severity: INFORMATIONAL
justification: 'Only listed relayers send the signed calls, for no pay, so a user with real code cannot vouch; Dolomite pays directly.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  name: TomoOperator
  code: verified
  code_url: https://etherscan.io/address/0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2#code
  proxy_of: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x81f424b4c0ac497f028553db94ac3a90978df2a0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Before users' accounts take real code, upgrade to accept ERC-1271 signatures, or tell users to withdraw
  at Dolomite directly.
evidence_level: source
checks:
- id: verify
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 662
  - 665
  has: if (recoveredSigner != expectedSigner) {
  says: the ECDSA-recovered address must equal the named user, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 77
  - 79
  has: if (!authorizedRelayers[msg.sender]) {
  says: a caller that is not a listed relayer is refused
  for:
  - evidence-1
  - justification
  - what
- id: p2p
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 117
  - 127
  has: external override onlyRelayer whenNotPaused nonReentrant
  says: p2pTransfer can be sent only by a relayer, while the contract is not paused
  for:
  - evidence-1
  - what
- id: batch
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 172
  - 181
  has: external override onlyRelayer whenNotPaused nonReentrant
  says: so can batchP2pTransfer
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 243
  - 252
  has: external override onlyRelayer whenNotPaused nonReentrant
  says: so can depositFor
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 292
  - 301
  has: external override onlyRelayer whenNotPaused nonReentrant
  says: so can withdrawFor
  for:
  - evidence-1
  - what
- id: zap
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 341
  - 347
  has: external override onlyRelayer whenNotPaused nonReentrant
  says: so can zapFor
  for:
  - notes
- id: p2psig
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  line: 554
  has: _verifySigner(from, structHash, signature);
  says: a transfer needs the sender's own signature
  for:
  - evidence-1
  - evidence-2
  - what
- id: batchsig
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  line: 580
  has: _verifySigner(from, structHash, signature);
  says: a batch transfer needs the sender's own signature
  for:
  - evidence-1
  - what
- id: wdsig
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  line: 606
  has: _verifySigner(account, structHash, signature);
  says: a withdrawal needs the account's own signature
  for:
  - evidence-1
  - what
  - whose
- id: depsig
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  line: 632
  has: _verifySigner(account, structHash, signature);
  says: a deposit needs the account's own signature
  for:
  - evidence-1
  - what
- id: zapsig
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  line: 653
  has: _verifySigner(account, structHash, signature);
  says: a swap needs the account's own signature
  for:
  - notes
- id: moves
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 325
  - 336
  has: 'owner: account,'
  says: withdrawFor acts on the user's own Dolomite account; this contract is only its operator
  for:
  - what
  - whose
- id: setrelayer
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 399
  - 404
  has: ) external override onlyOwner {
  says: only the owner lists relayers
  for:
  - notes
- id: upgrade
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  line: 434
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - action
- id: impl
  storage: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  says: the proxy runs this implementation at the block
  for:
  - notes
- id: owner
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  fn: owner()(address)
  is: '0x81f424b4c0ac497f028553db94ac3a90978df2a0'
  says: the owner at the block
  for:
  - action
- id: ownerkey
  code: '0x81f424b4c0ac497f028553db94ac3a90978df2a0'
  is: empty
  says: the owner, also a relayer, is a key without code
  for:
  - action
- id: unpaused
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: relayer
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  fn: authorizedRelayers(address)(bool)
  args:
  - '0x81f424b4c0ac497f028553db94ac3a90978df2a0'
  is: true
  says: that key is a listed relayer at the block
  for:
  - what
- id: usernot
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  fn: authorizedRelayers(address)(bool)
  args:
  - '0x37ebb13f31bc8c2e07c8329f52f0866be55628ac'
  is: false
  says: the user of the last signed transfer found is not a relayer
  for:
  - evidence-2
  - what
- id: margin
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  fn: DOLOMITE_MARGIN()(address)
  is: '0x003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d'
  says: the Dolomite contract that holds the balances
  for:
  - what
- id: approved
  call: '0x003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d'
  fn: getIsLocalOperator(address,address)(bool)
  args:
  - '0x37ebb13f31bc8c2e07c8329f52f0866be55628ac'
  - '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  is: true
  says: that user still approves this contract as operator of its Dolomite account
  for:
  - notes
- id: relayer-reaches
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  data: '0xcbcb0f9000000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac000000000000000000000000d5a69e9fd3b6ed2ef45aed36e6b9ae4de5a25b4a47474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x81f424b4c0ac497f028553db94ac3a90978df2a0'
  reverts_with: '0xf645eedf'
  says: a transfer for that user sent by the relayer gets as far as the signature check, where an empty recovery
    reverts (ECDSAInvalidSignature)
  for:
  - what
- id: user-refused
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  data: '0xcbcb0f9000000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac000000000000000000000000d5a69e9fd3b6ed2ef45aed36e6b9ae4de5a25b4a47474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747474747000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x37ebb13f31bc8c2e07c8329f52f0866be55628ac'
  reverts_with: '0x17fb2066'
  says: the same call sent by the user itself is refused (NotAuthorizedRelayer)
  for:
  - justification
  - what
- id: direct
  call: '0x003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d'
  data: '0xa67a6a45000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac4747474747474747474747474747474747474747474747474747474747474747000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x37ebb13f31bc8c2e07c8329f52f0866be55628ac'
  is: 0x
  says: the user can withdraw from its Dolomite balance by calling Dolomite itself at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-other
  call: '0x003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d'
  data: '0xa67a6a45000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac47474747474747474747474747474747474747474747474747474747474747470000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d5a69e9fd3b6ed2ef45aed36e6b9ae4de5a25b4a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x37ebb13f31bc8c2e07c8329f52f0866be55628ac'
  is: 0x
  says: the user can also withdraw to the recipient's wallet by calling Dolomite itself
  for:
  - notes
- id: direct-stranger
  call: '0x003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d'
  data: '0xa67a6a45000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac4747474747474747474747474747474747474747474747474747474747474747000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Unpermissioned operator
  says: the same withdrawal from an unrelated caller is refused, so the user passes as the account owner
  for:
  - evidence-3
  - what
- id: direct-transfer
  call: '0x003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d'
  data: '0xa67a6a45000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac4747474747474747474747474747474747474747474747474747474747474747000000000000000000000000d5a69e9fd3b6ed2ef45aed36e6b9ae4de5a25b4a474747474747474747474747474747474747474747474747474747474747474700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x37ebb13f31bc8c2e07c8329f52f0866be55628ac'
  reverts_with: Unpermissioned operator
  says: a direct transfer into the recipient's Dolomite account is refused, as the recipient has not approved the
    user
  for:
  - what
- id: tx
  tx: '0xdf24bcc12b885fe6b7aecce3d631989d7129402ec99b0d6d79f0220c2672d50a'
  to: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  ok: true
  says: a signed transfer sent by the relayer for that user, of March 2026
  for:
  - evidence-2
- id: no1271
  bytecode: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - action
- id: nonce
  nonce: '0x81f424b4c0ac497f028553db94ac3a90978df2a0'
  is: 98
  says: the relayer has sent 98 transactions; the cited transfer was its number 97 counting from 0, so it has sent
    none since
  for:
  - notes
- id: r-zapproxy
  call: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  fn: DOLOMITE_ZAP_PROXY()(address)
  is: '0xb50bcdfc914e0afb484dee621f49010862fb928d'
  says: the contract zapFor calls at the block
  for:
  - notes
- id: r-zapabsent
  bytecode: '0xb50bcdfc914e0afb484dee621f49010862fb928d'
  has: f5f713dc
  absent: true
  says: the swap proxy set at the block does not have that function
  for:
  - notes
- id: r-zapfails
  call: '0xb50bcdfc914e0afb484dee621f49010862fb928d'
  data: '0xf5f713dc00000000000000000000000037ebb13f31bc8c2e07c8329f52f0866be55628ac'
  from: '0xccc5e61881fbda5adbd97104fec3ddd9d7026bc1'
  reverts: true
  says: the call zapFor would make reverts at the swap proxy
  for:
  - notes
- id: r-setzap
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 408
  - 412
  has: onlyOwner
  says: the owner can set another swap proxy
  for:
  - notes
- id: r-zaponly
  source: '0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2'
  file: contracts/TomoOperator.sol
  lines:
  - 357
  - 360
  has: if (selector != ZAP_SWAP_FOR_DIFFERENT_ACCOUNT_SELECTOR) {
  says: zapFor accepts that one function only
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ccc5e618, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: swaps cannot run for anyone at the block, because the swap proxy that is set lacks
    the only function zapFor accepts; drop ''swaps'' from the bullet (say ''Transfers, deposits and withdrawals'')
    or say swaps are dormant until the owner sets another proxy, with a check (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TomoOperator, a relay for Dolomite balances: a user signs a transfer, deposit or withdrawal, only
    a listed relayer can send it, and the user can withdraw at Dolomite directly: PQ-19, INFORMATIONAL, liveness,
    no-vouch for users who are not relayers. The path is open. A direct transfer into another account needs that
    account''s approval, and the card says so. Mine after the refuter''s objection: signed swaps left the evidence,
    because none can run until the owner sets another swap proxy, which the notes say with checks.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. TomoOperator, a relay for Dolomite balances: a user signs a transfer, deposit or withdrawal, only a listed relayer can send it, and the user can withdr"
  claims: "ee0d2ee22321981df7a2306bbc8c0ee6e2b31d07806bee668b40515ccdcc4ec7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A listed relayer sends the call and earns nothing: the contract has no fee, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "c73a447f54d83a07344140c4743f2781dffe7378fc3239ddb0f0aa4d38f72f6d"
related: []
---

## What happens

This contract moves users' Dolomite balances on their ECDSA signatures; it is not paused. Only listed relayers can send these calls, and none of them pays the relayer, so a user with real code cannot vouch there. It can still withdraw at Dolomite directly.

## Evidence

- [Transfers, deposits and withdrawals](https://etherscan.io/address/0x1dd4d97047697fa7b37ad872c8ecde3837b0faf2#code) need a listed relayer as sender and a signature that recovers to the user.
- [A relayer's transaction](https://etherscan.io/tx/0xdf24bcc12b885fe6b7aecce3d631989d7129402ec99b0d6d79f0220c2672d50a) moved a user's balance on its signature in March 2026.
- [Dolomite](https://etherscan.io/address/0x003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d) lets that same user withdraw by its own call, without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of TomoOperator. p2pTransfer (117-170), batchP2pTransfer (172-241), depositFor (243-290), withdrawFor (292-339), zapFor (341-377) and cancelNonce (379-397) are onlyRelayer and whenNotPaused. Each calls _verifySigner (656-667), which requires ECDSA.recover to give the named user. With real code at that user's account the recovery is empty and the library reverts. Only a listed relayer can send these calls, and the contract has no fee, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. A user that is itself a listed relayer could send its own call; the owner lists relayers with setRelayer (399-406) and is one itself. After the check the contract calls operate on Dolomite, or the zap proxy, for the user's account. The user can call operate itself: a withdrawal passes at the block, to its own wallet or to the recipient's. A direct transfer into another user's Dolomite account passes only if that user approved the sender, so the signed transfer has no exact direct twin for this pair. Use: the last signed transfer found is of 19 March 2026 (block 24,689,446); its sender has sent nothing since, but is still a listed relayer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: _verifySigner has none and the selector is absent from the code.
- Ruled out: locked funds: the balances sit in Dolomite, and the user's own withdrawal there passes at the block.
- Ruled out: a closed path: the contract is not paused, a relayer is listed, and the user of the last transfer still approves this contract.
- Ruled out: a third party that loses: a refused call moves nothing, and the named user keeps its balance.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover call, which forwards all gas.
- Ruled out: cancelNonce as an issue of its own: it has no direct call, but it only cancels signatures of the same account, which no longer recover either.
- Ruled out: swaps as a live path: zapFor accepts one function only, and the swap proxy set at the block does not have it, so no swap can run for anyone until the owner sets another proxy (setZapProxy).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: a listed relayer sends the call and earns nothing: the contract has no fee, so it stays no-vouch.
