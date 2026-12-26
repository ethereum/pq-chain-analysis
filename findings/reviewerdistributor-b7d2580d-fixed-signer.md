---
id: reviewerdistributor-b7d2580d-fixed-signer
format: 2
title: "Reviewers are not paid if the fixed TEE signer's account takes real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the TEE signer's account takes real code; the owner can still set it and the contract holds no tokens."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db"
  name: "ReviewerDistributor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6b46fee7daa0611c20fd454850178b59320b99fa"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
unfixed: third-party
action: "Set the TEE signer only on an EOA account, or deploy a distributor whose payout check accepts ERC-1271."
evidence_level: source
checks:
- id: immutables
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 18
  - 23
  has: address public immutable owner;
  says: the collection, owner, N and the windows are immutable
  for:
  - what
  - justification
  - action
- id: tee-once
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 77
  - 85
  has: 'require(teeSigner == address(0), "Signer already initialized");'
  says: the owner can set the TEE signer only once
  for:
  - notes
  - action
  - justification
- id: register-recover
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 136
  - 140
  has: ECDSA.tryRecover(registrationDigest(msg.sender), r, vs);
  says: registration recovers the TEE signer's signature over the caller's address
  for:
  - what
  - evidence-1
- id: register-check
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 136
  - 140
  has: if (err != ECDSA.RecoverError.NoError || signer != teeSigner) {
  says: registration requires the recovered signer to equal the TEE signer
  for:
  - what
  - evidence-1
  - justification
- id: isaccepted
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 114
  - 119
  has: return err == ECDSA.RecoverError.NoError && signer == teeSigner;
  says: acceptance requires the TEE signer's signature over the accept digest
  for:
  - what
  - evidence-2
  - justification
- id: isrejected
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 121
  - 126
  has: return err == ECDSA.RecoverError.NoError && signer == teeSigner;
  says: rejection requires the TEE signer's signature over the reject digest
  for:
  - what
  - evidence-2
- id: payout-recover
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 148
  - 167
  has: '} else if(isRejected(r, vs)) {'
  says: payout picks the token from the TEE signer's accept or reject signature
  for:
  - what
  - evidence-2
  - justification
- id: payout-revert
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 148
  - 167
  has: revert InvalidSignature();
  says: payout reverts when neither signature recovers the TEE signer
  for:
  - what
  - justification
- id: payout-funded
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  line: 157
  has: if (!isFullyFunded()) revert NotFunded();
  says: payout also requires both token ids funded to N
  for:
  - what
  - notes
- id: payout-transfer
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 170
  - 190
  has: collection.safeTransferFrom(
  says: payout sends one token to each registered recipient
  for:
  - what
  - evidence-2
  - evidence-3
- id: funded-check
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: src/ReviewerDistributor.sol
  lines:
  - 216
  - 221
  has: collection.balanceOf(address(this), TOKEN_ID_1) >= N &&
  says: registration requires both token ids funded to N
  for:
  - what
  - notes
- id: ecdsa-ecrecover
  source: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 122
  - 147
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls ecrecover only, with no ERC-1271 branch
  for:
  - what
  - justification
  - action
- id: no-proxy
  storage: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - justification
- id: no-upgrade
  selector: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
  - justification
- id: owner-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: owner()(address)
  is: '0x6b46fee7daa0611c20fd454850178b59320b99fa'
  says: the owner address at the block
  for:
  - admin
  - notes
  - justification
- id: owner-code
  code: '0x6b46fee7daa0611c20fd454850178b59320b99fa'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
  - justification
- id: owner-nonce
  nonce: '0x6b46fee7daa0611c20fd454850178b59320b99fa'
  is: 9
  says: the owner has sent transactions
  for:
  - notes
  - action
  - justification
- id: tee-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: teeSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the TEE signer field holds the zero address at the block
  for:
  - what
  - notes
  - justification
- id: collection-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: collection()(address)
  is: '0xf168670e314b148e14fde84793f43a80f264c1b8'
  says: the collection address at the block
  for:
  - what
  - notes
- id: n-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: N()(uint256)
  is: '5'
  says: five reviewer slots
  for:
  - notes
- id: regend-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: registrationEnd()(uint256)
  is: '1802386800'
  says: registration ends on 2027-02-11
  for:
  - notes
- id: payoutstart-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: payoutStart()(uint256)
  is: '1810418400'
  says: payout starts on 2027-05-15
  for:
  - notes
- id: payoutend-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: payoutEnd()(uint256)
  is: '1810677600'
  says: payout ends on 2027-05-18
  for:
  - notes
- id: slotindex-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: slotIndex()(uint256)
  is: '0'
  says: no reviewer has registered at the block
  for:
  - notes
- id: distributed-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: distributed()(bool)
  is: false
  says: payout has not run at the block
  for:
  - notes
- id: tokenid-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: payoutTokenId()(uint256)
  is: '0'
  says: no payout token is chosen at the block
  for:
  - notes
- id: funded-call
  call: '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  fn: isFullyFunded()(bool)
  is: false
  says: the contract holds no tokens at the block
  for:
  - notes
  - justification
- id: token1-balance
  call: '0xf168670e314b148e14fde84793f43a80f264c1b8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  - '1'
  is: '0'
  says: the contract holds none of token id 1 at the block
  for:
  - notes
  - justification
- id: token2-balance
  call: '0xf168670e314b148e14fde84793f43a80f264c1b8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db'
  - '2'
  is: '0'
  says: the contract holds none of token id 2 at the block
  for:
  - notes
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a298e2-bad3-7189-8dca-79bfd13b40cd"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Reviewers register with a signature from one trusted key the owner sets once; later that key signs whether the paper was accepted, and each reviewer gets a token. The key is not set yet and no tokens are held. If its account takes real code, both steps fail; the owner can still set a fresh signer.

## Evidence

- [register](https://etherscan.io/address/0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db#code) requires a signature from the TEE signer and adds the caller to the recipient list.
- [payout](https://etherscan.io/address/0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db#code) recovers the TEE signer's accept or reject signature with ECDSA.tryRecover before sending one token to each registered reviewer.
- [initializeTeeSigner](https://etherscan.io/address/0xb7d2580d5dfa0dbd42605e8045db025dc3a3b2db#code) sets the signer once; the contract has no owner rescue or upgrade function.

## Reviewer notes

### Mechanism

The constructor (51-75) sets immutable collection, owner, N and the windows. initializeTeeSigner (77-85) lets the owner set teeSigner once (teeSigner must be zero at 80; zero rejected at 81). register (129-145) requires not distributed, a TEE signer, before registrationEnd, isFullyFunded (216-221), slotIndex < N, not already registered, then ECDSA.tryRecover(registrationDigest(msg.sender), r, vs) at 136-137 and requires err == NoError and signer == teeSigner at 138; it adds msg.sender to recipients (141-143). isAccepted (114-119) and isRejected (121-126) call ECDSA.tryRecover and require NoError and signer == teeSigner. payout (148-190) requires not distributed, a TEE signer, the payout window and isFullyFunded (157); if payoutTokenId == 0 it picks 1 for isAccepted, 2 for isRejected, and reverts InvalidSignature otherwise (159-166); then sets distributed = true and sends one token to each registered recipient with collection.safeTransferFrom (171-187). With real code at teeSigner, tryRecover fails, isAccepted and isRejected return false, payout reverts InvalidSignature at 165, and register reverts InvalidSignature at 138-139. No rescue, upgrade or setter after initializeTeeSigner (18-23).

### Checks

- Header facts at block 26,438,999: verified source; 6,307 bytes; proxy slots empty; no upgrade selector; owner() = 0x6b46fee7daa0611c20fd454850178b59320b99fa; collection() = 0xf168670e314b148e14fde84793f43a80f264c1b8; N = 5; slotIndex 0; distributed false; payoutTokenId 0; isFullyFunded false; value 0.
- Signer and owner: teeSigner() is the zero address; the owner has no code and nonce 9.
- Held: collection.balanceOf(this, 1) = 0 and collection.balanceOf(this, 2) = 0.
- Ruled out: ERC-1271; ECDSA.tryRecover calls ecrecover only.
- Ruled out: update path; no rescue or upgrade, only initializeTeeSigner once, immutable collection and windows.
- Ruled out: PQ-15; payout and register each check a signature in the call that uses it, and no payout signature is published before it. A migrating signer does no more than one that never signs: a notice about a fixed key.
- Ruled out: fixed gas; tryRecover forwards all gas.
- Who loses (R4, the owner, 2026-12-26): nobody's money is locked; the contract holds no tokens and the owner can still set the TEE signer once, so the function dies but nothing is locked: liveness, INFORMATIONAL.
- Related: reviewerdistributor-d58db8d9-fixed-signer is the same distributor without isFullyFunded; its teeSigner() is 0xfd718d7f94db102fff0056733ead3280c42dbd6c and it holds five of each token.

### History

- 2026-12-22: reported for #4355 by the escrow-shape scan; scaffolded at block 26438999.
- 2026-12-22: #4393: re-patterned from PQ-15 (HIGH) to PQ-17: no party relies on a payout signature before the call that checks it.
- 2026-12-26: #5535: `impact` was funds-locked; no tokens are held and the owner can still set the signer, so liveness and INFORMATIONAL stay (R4: the function dies, nothing locked).
