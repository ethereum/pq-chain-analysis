---
id: bridge-e8b0d501-rotate-signer-before-migrating
format: 2
title: Bridge stops if two of its three oracles take real code
status: confirmed
severity: CRITICAL
justification: "If two oracles' accounts take real code, users' tokens lock for good; only the oracles can vote in new keys first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65#code
  copies: 1
  admin: '0x77f70325050c611c79f0710bfb8cf9561a52549a'
  upgradeable: "no"
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Rotate an oracle with voteForNewOracleSet before its account takes real code, while two oracles still sign.
evidence_level: source
checks:
- id: quorum
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 123
  has: signatures.length >= (2 * oracleSet.length + 2) / 3,
  says: a vote needs at least (2n+2)/3 signatures, two of three oracles
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-enough
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 124
  has: '"Not enough signatures"'
  says: the vote reverts when there are too few signatures
  for:
  - what
- id: isoracle
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 131
  has: require(isOracle[signer], "Unauthorized signer");
  says: each signer must be a member of the oracle set
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/SignatureChecker.sol
  line: 36
  has: ecrecover(prefixedHash, v, r, s) == sig.signer,
  says: each signature is recovered with ecrecover and must equal its signer
  for:
  - justification
  - what
- id: pure
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/SignatureChecker.sol
  line: 7
  has: function checkSignature(bytes32 digest, Signature memory sig) public pure {
  says: the signature check is a pure function, so it makes no call to the signer
  for:
  - justification
  - what
- id: lock-open
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 143
  has: ) external payable nonReentrant {
  says: lock has no owner or signature gate
  for:
  - what
- id: lock-take
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 151
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: lock takes the sender's tokens into the bridge
  for:
  - what
- id: unlock
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 177
  has: IERC20(data.token).safeTransfer(data.receiver, data.amount);
  says: unlock sends the tokens out, after the vote in line 175
  for:
  - what
- id: set
  call: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  fn: getFullOracleSet()(address[])
  is:
  - '0x77f70325050c611c79f0710bfb8cf9561a52549a'
  - '0xd9eecf2a096409b25b815d0bbf42c5f6db4bbbf4'
  - '0x8c824b6ac8092da135f225e7870ee1e59e1de563'
  says: the oracle set is these three addresses at the block
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  fn: owner()(address)
  is: '0x77f70325050c611c79f0710bfb8cf9561a52549a'
  says: the owner is the first oracle
  for:
  - evidence-2
- id: code-owner
  code: '0x77f70325050c611c79f0710bfb8cf9561a52549a'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - evidence-2
  - justification
- id: code-2
  code: '0xd9eecf2a096409b25b815d0bbf42c5f6db4bbbf4'
  is: empty
  says: the second oracle holds no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: code-3
  code: '0x8c824b6ac8092da135f225e7870ee1e59e1de563'
  is: empty
  says: the third oracle holds no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: vote
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 250
  has: function voteForNewOracleSet(
  says: the oracle set is replaced by voteForNewOracleSet
  for:
  - action
  - evidence-3
- id: vote-quorum
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 256
  has: _generalVote(_id, signatures);
  says: the new set needs the same quorum of current oracles
  for:
  - action
  - evidence-3
  - what
- id: vote-apply
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 258
  has: _updateOracleSet(oracleSetHash, newOracles);
  says: after the vote the new set is installed
  for:
  - evidence-3
- id: set-write
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 296
  has: oracleSet = newOracles;
  says: the stored oracle set is written in _updateOracleSet
  for:
  - evidence-3
- id: ctor
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 77
  has: _updateOracleSet(0, initialSet);
  says: the constructor sets the first oracle set
  for:
  - evidence-3
- id: fee-owner
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 91
  has: function setFeeParams(uint256 _tonFee, uint256 _tonGas, uint256 _multiplierFactor) external onlyOwner {
  says: the owner sets fee parameters, not the oracle set
  for:
  - notes
- id: admin-owner
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 113
  has: function changeAdmin(address newOwner) external onlyOwner {
  says: the owner can only hand over ownership
  for:
  - notes
- id: fee-eth
  source: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  file: contracts/Bridge.sol
  line: 108
  has: 'recipient.call{value: amount}'
  says: collectFees pays out ETH fees only
  for:
  - notes
- id: no-1271
  bytecode: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: no-upgrade
  bytecode: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  has: 3659cfe6
  absent: true
  says: no upgradeTo(address) selector is in the code
  for:
  - notes
  - upgradeable
- id: no-upgrade2
  bytecode: '0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65'
  has: 4f1ef286
  absent: true
  says: no upgradeToAndCall selector is in the code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8b0d501, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Bridge (verified, not a proxy): unlock and oracle-set votes require two of three ECDSA signatures
    checked by a pure SignatureChecker (no signer call, no ERC-1271); voteForNewOracleSet is the only way the set
    changes and needs the current quorum; owner functions set fees, collect ETH fees and change admin only. At the
    block the three oracles are EOAs, quorum 2, lock takes tokens with no signature, contract holds 0.000041 ETH
    and no priced tokens. Users submit oracle signatures and cannot make an oracle vouch: unfixed third-party, INFORMATIONAL,
    impact funds-locked. Issue moved from fixed-signer to rotate-signer-before-migrating because the set is stored
    and replaced by signatures of the current set. Refuter agreed with non-blocking notes; settled moved.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: unlock and oracle-set votes require two of three ECDSA signatures checked by a pure SignatureChecker (no signer call, no ERC-1271); the set changes only by a vote of the current oracles, so users lose and cannot make an oracle vouch: unfixed: third-party is right; lock takes tokens with no signature so impact funds-locked."
  claims: "0a99e8d953bb7967a5c59e7c0c129f6fd011411ee628d0c1531b032fe7923098"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only the oracles, who govern the set by vote, can vote a key out in time. The checks were re-read at the card's block."
  claims: "e044a8e23c8110349f4e0d649332b94b9f427e55e5cd79650e5826a65d2cae81"
- who: "skylenet:T-01a2ae8f-308b-7764-ae7c-b03047272fe1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' tokens lock if two of three oracles migrate; the oracles can vote in a new set first; checks re-ran at the block."
  claims: "e044a8e23c8110349f4e0d649332b94b9f427e55e5cd79650e5826a65d2cae81"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 24 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the oracles' own two-of-three vote changes the oracle set; the owner cannot write it and is itself an oracle, and the contract has no upgrade. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "f3b8564fc2aed6470e281515697db1d8eda9f6fc01553e5460aa1ad815083a4e"
related: []
---

## What happens

Tokens leave only by an unlock that two of the three oracles sign. Users lock tokens with lock(), which needs no signature. If two oracles take real code, no unlock or oracle vote reaches two signatures. Users submit the oracles' signatures, and they cannot make an oracle's account confirm them.

## Evidence

- [The verified source](https://etherscan.io/address/0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65#code) needs two oracle signatures (line 123) and checks each against the oracle set (line 131).
- [The owner's account](https://etherscan.io/address/0x77f70325050c611c79f0710bfb8cf9561a52549a) is one of the three oracles; all three hold no code at the block.
- [Only a vote of its oracles changes the set](https://etherscan.io/address/0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65#code): voteForNewOracleSet checks the quorum (line 256) before replacing it (line 258).

## Reviewer notes

### Mechanism

unlock (171-180) and mintERC20Jetton (182-221) run _generalVote (118-137) first. It needs at least (2n+2)/3 signatures, here two of three with n = 3 (line 123). It requires each signer to be in oracleSet through isOracle (line 131) and signers in ascending order (line 133), then calls checkSignature (SignatureChecker.sol 7-39). That function is pure: it runs ecrecover on the Ethereum-signed digest (line 36) and requires the result to equal the signer, so the signer's account is never called and cannot approve anything. ecrecover gets all remaining gas, so no fixed gas amount applies. voteForNewOracleSet (250-259) replaces oracleSet through _updateOracleSet (296) after the same vote (256); the constructor (77) is the only other caller. The owner (0x77f7, also an oracle, nonce 74) has setFeeParams (91), collectFees (105, ETH from totalCollectedFees, line 108) and changeAdmin (113); none writes oracleSet. The contract is not a proxy and has no upgrade selector. lock (139-169) takes tokens in with transferFrom and no signature (line 151); unlock is the only token transfer out (line 177). At the block the three oracles have no code, so two signatures pass. If two take real code, at most one signature recovers, and the vote reverts with Not enough signatures (line 124). Unfixed, third-party: the caller supplies the signature, and the signer's code never runs, so the user cannot make the oracle vouch.

### Checks

- Ruled out: An ERC-1271 path for oracles with code: checkSignature only calls ecrecover, and the runtime code has no isValidSignature selector (bytecode check).
- Ruled out: A fixed-gas recovery: ecrecover is called with all remaining gas (line 36), so the amended 3,000-gas price does not break it.
- Ruled out: A direct twin of the release: unlock is the only token transfer out (line 177) and it needs the vote (line 175); the owner's functions move fees and the admin, not tokens or the set (91-116, line 108).
- Ruled out: A later upgrade or owner path that reopens the set: the contract is not a proxy, has no upgrade selector (bytecode checks), and the owner cannot write oracleSet (line 296 is reached only from lines 77 and 258).
- Ruled out: The owner is itself an oracle (nonce 74): the owner's key is one of the three signers, not a separate way to change the set.
- Ruled out: Unpriced holdings: the scaffold priced no token at the block and cannot list the others without logs, so the funds-locked impact rests on lock (line 151) taking tokens with no signature; the card says nothing about the amount held.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only the oracles, who govern the set by vote, can vote a key out in time.
- 2026-12-26: HIGH to CRITICAL by the owner's answer on R4.
