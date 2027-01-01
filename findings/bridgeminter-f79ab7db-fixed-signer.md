---
id: bridgeminter-f79ab7db-fixed-signer
format: 2
title: "ELMT sent to Ethereum is lost if either bridge key takes real code"
status: confirmed
severity: HIGH
justification: "If either key takes real code, tokens bridged here are never minted, unless ELMT's owner sets a new minter."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  name: BridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913#code
  copies: 9
  family: 1736fa207032db0ef435f641743baa99
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 84
impact: funds-locked
unfixed: third-party
action: "Deploy a new minter with other keys and make it ELMT's issuer before either key holder's account takes real code."
evidence_level: source
checks:
- id: approver-sig
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 51
  has: require(checkEncoding(approvedMessage,messageHash,hashToVerify,approver));
  says: the call requires a signature that recovers to the stored approver
  for:
  - evidence-1
  - what
- id: notary-sig
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 52
  has: require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));
  says: the call requires a second signature that recovers to the stored notary
  for:
  - evidence-1
  - what
- id: keys-set
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  lines:
  - 23
  - 24
  has: approver = _approver; notary = _notary;
  says: both keys are written once, in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: only-fn
  bytecode: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  has: 639e07f0db14610030575b600080fd5b
  says: the dispatcher compares one selector, bridge, and reverts for any other call
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  has: 1626ba7e
  absent: true
  says: 'the code has no ERC-1271 isValidSignature selector: a signer with real code is not asked another way'
  for:
  - what
- id: recover
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 108
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ECDSA precompile
  for:
  - justification
  - what
- id: compare
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 67
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: a signature that does not recover to the stored key makes the check false
  for:
  - what
- id: notary-slot
  storage: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  slot: 0
  is: '0x2f62c8df48a9b8ac5204f6befe20a6313f7adb64'
  says: the stored notary is this address at the block
  for:
  - what
- id: approver-slot
  storage: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  slot: 1
  is: '0xf2e706f3f563209b24237d0279233a1ca0adf8cb'
  says: the stored approver is this address at the block
  for:
  - what
- id: notary-eoa
  code: '0x2f62c8df48a9b8ac5204f6befe20a6313f7adb64'
  is: empty
  says: the notary account has no code at the block, so its ECDSA signature works today
  for:
  - evidence-3
  - what
- id: approver-eoa
  code: '0xf2e706f3f563209b24237d0279233a1ca0adf8cb'
  is: empty
  says: the approver account has no code at the block, so its ECDSA signature works today
  for:
  - evidence-3
  - what
- id: in-use
  tx: '0x52766b22c0ffc41eb5b2b09d330c9976b62ee3c6ddb9727ebef3258d5bede0ff'
  to: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  ok: true
  says: a real call to the bridge succeeded in the 90 days before the block
  for:
  - evidence-2
  - whose
- id: bridged-event
  logs: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  topic: '0x48b87fc02925b37a6aefac60c14fa9d8e9988d7dfadf262d4bd845872ca40730'
  from: 26345299
  to: 26345299
  count: 1
  says: that call emitted the bridge's Bridged event
  for:
  - evidence-2
- id: elmt-mint
  logs: '0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26345299
  to: 26345299
  min: 1
  has: 3f39ed0abf4a4467fe0841b55c373c7c89cd9eed
  says: ELMT minted tokens to the bridged address in that block
  for:
  - evidence-2
- id: mint-to-sender
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 55
  has: IMinter(tokenAddress).mint(sender, bridgedAmount);
  says: the minted tokens go to the address named in the call, not to the caller
  for:
  - what
  - whose
- id: elmt-symbol
  call: '0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f'
  fn: symbol()(string)
  is: ELMT
  says: the token this minter mints is ELMT
  for:
  - evidence-3
  - what
- id: issuer-slot
  storage: '0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f'
  slot: 2
  is: '0x000000000000000000000008f79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  says: ELMT stores this contract as its issuer, packed with its 8 decimals in one slot
  for:
  - what
- id: token-owner
  storage: '0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f'
  slot: 0
  is: '0x762157037a7d8c45ada39905fdce1d458c035725'
  says: ELMT's owner is this address at the block
  for:
  - evidence-3
  - what
- id: safe-version
  call: '0x762157037a7d8c45ada39905fdce1d458c035725'
  fn: VERSION()(string)
  is: 1.3.0
  says: ELMT's owner is a Safe 1.3.0
  for:
  - evidence-3
- id: safe-threshold
  call: '0x762157037a7d8c45ada39905fdce1d458c035725'
  fn: getThreshold()(uint256)
  is: 2
  says: it needs two of its owners to act
  for:
  - evidence-3
- id: safe-owners
  call: '0x762157037a7d8c45ada39905fdce1d458c035725'
  fn: getOwners()(address[])
  is:
  - '0xcd1e39d28842233c626aa6262bec90ca957e4291'
  - '0xde2114d60540b7234501764dca6a0b3a8e4bc80c'
  says: it has two owners
  for:
  - evidence-3
- id: issuer-set
  call: '0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f'
  fn: setIssuer(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x762157037a7d8c45ada39905fdce1d458c035725'
  is: ''
  says: ELMT's owner can set a new issuer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: issuer-guard
  call: '0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f'
  fn: setIssuer(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000000ff'
  reverts: true
  says: any other sender cannot set the issuer
  for:
  - action
- id: mint-guard
  call: '0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f'
  fn: mint(address,uint256)()
  args:
  - '0x00000000000000000000000000000000000000ff'
  - '1'
  from: '0x00000000000000000000000000000000000000ff'
  reverts: true
  says: only the issuer can mint ELMT
  for:
  - action
  - what
- id: setter
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  lines:
  - 23
  - 24
  has: approver = _approver; notary = _notary;
  says: approver and notary are written only in the constructor
  for:
  - notes
- id: open-submit
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  lines:
  - 43
  - 44
  has: external checkNonce(nonce){
  says: bridge has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-f79ab7db, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: a sender-gas-limits (PQ-18, LOW) row for 0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913
    is missing beside this notice - its real bridge calls (limits 93,327 and 93,310) pass today with 773 and 772
    gas to spare while its two cold recoveries add 6,200, so as sent they fail under EIP-8151 with nobody migrating;
    the PQ-17 notice itself holds as written.'
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeMinter (ELMT), verified. bridge() mints only when two signatures recover to the approver and
    notary, both written in the constructor and never replaced; the two keys are plain accounts at the block. PQ-17,
    INFORMATIONAL: if either account takes real code, every bridge call reverts until ELMT''s owner, a 2-of-2 Safe
    at 0x7621, calls setIssuer to make a new minter the issuer (shown by simulation from that address, no past transaction).
    The refuter''s objection is resolved: its finding that two real bridge calls also fail under EIP-8151 with nobody
    migrating is a separate PQ-18 issue on this address, so I added a sender-gas-limits row for 0xf79ab7db rather
    than folding it into this notice.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified BridgeMinter (ELMT): both signing keys are constructor-written and replaced by no function, so a key taking real code stops bridge() until the token's 2-of-2 Safe owner makes a new minter the issuer. INFORMATIONAL PQ-17; the missing gas finding on this address got its own row."
  claims: "e22a858cde09c74aac6b2fc0de432f9141fbbfef2f4aaf7ea1ac1f30086c39b8"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge has no caller check (bridge_minter.sol:43-44), keys written only in the constructor (:23-24), and ELMT's 2-of-2 Safe owner can setIssuer, named as the repair path"
  claims: "5d566c92a01eae5f48c6d2bc9cfd1ae042ee489558f79483053956612c9865b6"
- who: "skylenet:T-01a2bf91-a1bd-751a-b94e-e060b4bf555c, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge needs ecrecover to the stored approver and notary; constructor-only keys; ELMT owner Safe can set issuer; all checks match."
  claims: "f8377f076b0baa7c1c5b0e7f357dfdb41b07264a742fab7fdeaa892e3ba44890"
---

## What happens

This bridge mints ELMT to users who gave theirs up on another chain, when its two fixed keys both sign. If either key's account takes real code, those users get nothing and can't make it vouch. No function here replaces a key; ELMT's owner, a 2-of-2 Safe, can set another issuer.

## Evidence

- The [verified source](https://etherscan.io/address/0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913#code) needs one signature to recover to the stored approver and one to the stored notary.
- A [real call](https://etherscan.io/tx/0x52766b22c0ffc41eb5b2b09d330c9976b62ee3c6ddb9727ebef3258d5bede0ff) minted ELMT to the bridged address, so the bridge works today.
- Both stored keys are plain accounts, and [ELMT](https://etherscan.io/address/0x600d601d8b9eb5de5ac90fefc68d0d08801bfd3f#code)'s owner, a 2-of-2 Safe, can set another address as its issuer.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol, lines 43-59) is the contract's only external function. It rebuilds the signed hash from the nonce, the receiver and the amount (lines 47-49) and then requires checkEncoding twice, once against approver (line 51) and once against notary (line 52); both are storage values the constructor wrote (lines 23-24) and no other function writes. checkEncoding (lines 61-68) compares the recovered address with the stored key, and recoverSigner/tryRecover (lines 86-114) call ecrecover (line 108). Under EIP-8151 a key whose account has real code recovers nothing, so the comparison fails and the call reverts before the mint (line 55). There is no setter, no proxy and no upgrade, so the only repair is a new deployment: ELMT's issuer is this contract at the block, and its owner (a 2-of-2 Safe at 0x762157037a7d8c45ada39905fdce1d458c035725) can point the issuer at a new minter. Amended text: bridge takes any caller (open-submit); the key's code never runs there to vouch, and only the constructor (setter) writes the keys.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): the mint pays for tokens users already gave up on the other chain, and nothing gives those back. ELMT's owner can install another minter: an update path, not a way out users can take.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: No ERC-1271 path: the runtime code holds no isValidSignature selector (0x1626ba7e) and checkEncoding compares the recovered ECDSA address with the stored key, so a signer whose account has real code has no second way in.
- Ruled out: No fixed gas: the recovery is a plain ecrecover call that forwards all gas (line 108); senders' gas limits are a separate card.
- Ruled out: The address is in use: a real call at block 26,345,299 minted ELMT, so it is not an unused implementation.
- Ruled out: No signature re-checked later: both signatures are checked in the call that mints and no later step depends on them, so no party holds a signature that a later check could void.
- Ruled out: No direct path: the contract has one external function and no other way to mint, so nothing mints without both signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
