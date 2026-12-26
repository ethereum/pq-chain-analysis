---
id: reviewerdistributor-bf7a865e-fixed-signer
format: 2
title: "New reviewers cannot register if the fixed TEE signer's account takes real code"
status: confirmed
severity: CRITICAL
justification: "Breaks only if the TEE signer's account takes real code; the signer can be set once and never replaced."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-22
block: 26684592
contract:
  address: "0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9"
  name: "ReviewerDistributor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6b46fee7daa0611c20fd454850178b59320b99fa"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Before setting the TEE signer, choose an account that will stay without real code; it cannot be replaced later."
evidence_level: source
checks:
- id: immutables
  source: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  file: src/ReviewerDistributor.sol
  lines:
  - 17
  - 22
  has: address public immutable owner;
  says: the collection, owner, N and the windows are immutable
  for:
  - what
  - justification
  - action
- id: no-withdrawal
  source: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  file: src/ReviewerDistributor.sol
  line: 11
  has: 'Production version: no withdrawal, upgrades, or approvals. Unclaimed tokens stay here.'
  says: the source says the contract has no withdrawal or upgrade and keeps unclaimed tokens
  for:
  - evidence-3
  - justification
- id: tee-once
  source: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  file: src/ReviewerDistributor.sol
  lines:
  - 81
  - 89
  has: require(teeSigner == address(0), "Signer already initialized");
  says: the owner can set the TEE signer only once
  for:
  - evidence-3
  - justification
  - action
  - notes
- id: register-recover
  source: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  file: src/ReviewerDistributor.sol
  lines:
  - 115
  - 116
  has: ECDSA.tryRecover(registrationDigest(msg.sender), r, vs);
  says: registration recovers the TEE signer's signature over the caller's address
  for:
  - what
  - evidence-1
- id: register-check
  source: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  file: src/ReviewerDistributor.sol
  line: 117
  has: if (err != ECDSA.RecoverError.NoError || signer != teeSigner) {
  says: registration requires the recovered signer to equal the TEE signer
  for:
  - what
  - evidence-1
  - justification
- id: challenge-check
  source: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  file: src/ReviewerDistributor.sol
  lines:
  - 141
  - 146
  has: signer != teeSigner
  says: a challenge also requires the TEE signer's signature
  for:
  - what
  - evidence-2
- id: ping-transfer
  source: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  file: src/ReviewerDistributor.sol
  line: 164
  has: collection.safeTransferFrom(address(this), recipient, TOKEN_ID, 1, "");
  says: distribution sends one token to each registered recipient
  for:
  - what
  - evidence-2
  - justification
- id: tee-signer
  call: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  fn: teeSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner has not configured the TEE signer at the block; only the owner can configure it, once
  for:
  - what
  - action
  - notes
- id: owner
  call: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  fn: owner()(address)
  is: '0x6b46fee7daa0611c20fd454850178b59320b99fa'
  says: the owner who can set the TEE signer
  for:
  - notes
- id: owner-code
  code: '0x6b46fee7daa0611c20fd454850178b59320b99fa'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x6b46fee7daa0611c20fd454850178b59320b99fa'
  min: 9
  says: the owner account has sent transactions
  for:
  - notes
- id: funded
  call: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  fn: funded()(uint256)
  is: 5
  says: the round is fully funded with five tokens
  for:
  - notes
- id: slots
  call: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  fn: slotIndex()(uint256)
  is: 0
  says: no reviewer has registered yet
  for:
  - notes
- id: reg-end
  call: '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  fn: registrationEnd()(uint256)
  is: 1802386800
  says: registration stays open until 2027-02-12
  for:
  - notes
- id: held
  call: '0x7b8334591fc6327b77fd1621663346868b8be1fb'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9'
  - 1
  is: 5
  says: the contract holds five of token 1 of its collection
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for real code; only that account's own code can vouch
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a29cb2-094a-7603-9266-753365b6586c, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Registration needs the TEE signer's ECDSA signature, set once and not yet set; reviewers lose when it cannot vouch and tokens stay locked; third-party."
  claims: "88e5fa39d9c5d3dee555df2e7461a662cf9c0d0de1eaf395a8d4f4b59f7575e6"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: the verified source says there is no withdrawal or upgrade, so the owner cannot take the tokens back, and registration needs the TEE signer's signature, which cannot be replaced; reviewers' places stay locked, so CRITICAL under R3/R4 (the owner, 2026-12-25). The liveness premise of the 2026-12-26 ruling does not hold here, as skylenet noted on #5393."
  claims: "0d28352aa30a012821feb877e25f63c39ebbc4bee5ce574a4a480798e43ff73b"
related:
- reviewerdistributor-d58db8d9-fixed-signer
- reviewerdistributor-b7d2580d-fixed-signer
---

## What happens

Reviewers register with a signature from one trusted key. The owner has not set it yet and can set it only once. If that key's account then takes real code, nobody can register, and the tokens of the free places stay in the contract, which cannot withdraw them.

## Evidence

- [register](https://etherscan.io/address/0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9#code) requires a signature from the TEE signer before it adds the caller to the recipients.
- [challenge](https://etherscan.io/address/0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9#code) also needs the TEE signer's signature; ping then sends one token to each registered reviewer.
- [initializeTeeSigner](https://etherscan.io/address/0xbf7a865e8dbd1b8c97dc34e99efe3d779c671cf9#code) sets the signer once; the contract has no withdrawal or upgrade.

## Reviewer notes

### Mechanism

The constructor (54-79) sets immutable collection, owner, N and the registration and challenge windows (17-22). initializeTeeSigner (81-89) lets the owner set teeSigner once (84). register (108-124) requires a TEE signer, an open registration window, full funding and a free slot, then ECDSA.tryRecover(registrationDigest(msg.sender), r, vs) (115-116) and err == NoError and signer == teeSigner (117); it adds msg.sender to recipients. challenge (127-150) needs the TEE signer's signature over a fixed message (138-146) and, once set, blocks distribution. ping (153-169) needs no signature: after challengeEnd, if not challenged, it sends one token of id 1 to each registered recipient (164). With real code at teeSigner, tryRecover fails, register reverts InvalidSignature and challenge cannot be made. Registered reviewers are still paid by ping, but no new one can register; tokens of slots nobody fills stay in the contract (11: no withdrawal or upgrade). The reviewers lose, and they cannot make the signer's code vouch in their own registration.

### Checks

- Header facts from the scaffold at block 26,684,592: verified ReviewerDistributor; 6,468 bytes; proxy slots empty; owner() 0x6b46fee7 (no code, nonce 9).
- State: teeSigner() is the zero address, funded 5 of N = 5, slotIndex 0, registrationEnd 1802386800 (2027-02-12), challengeEnd 1810677600; collection 0x7b833459 balanceOf(this, 1) = 5.
- The owner has not configured the TEE signer; only the owner can configure it, once, and the owner is live, so the signed path is dormant, not closed. Until it is configured, ping reverts NoTEEInitialized and no token moves.
- Ruled out: PQ-15: no reviewer holds a payout signature before ping; registration and challenge each check a signature in the call that uses it.
- Ruled out: ERC-1271; ECDSA.tryRecover calls ecrecover only. Fixed gas: tryRecover forwards all gas.
- Use: Xatu shows no transaction to it since its deployment at block 26,399,367.
- Same owner and team as reviewerdistributor-d58db8d9 and -b7d2580d, which pay by the TEE signer's accept or reject signature; this earlier version pays by ping and takes the signer only for registration and challenges.
- Who holds the TEE key does not decide the reason: the reviewers lose by a failed registration, and the key's holder loses nothing (third-party).
- Not shown to be retired: the owner funded this round, registration is open until 2027-02-12, and no contract state points to a successor.

### History

- 2026-12-22: found for #4480 among the deployments of the owner of reviewerdistributor-d58db8d9; scaffolded by tools/new_finding.py at block 26684592.
- 2026-12-22: #4511: corrected: the TEE signer is not set yet at the block, so the action is about choosing it.
- 2026-12-22: #4511: confirmed by a session other than its finder (the lead's ruling); the question on who holds the key is answered.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
