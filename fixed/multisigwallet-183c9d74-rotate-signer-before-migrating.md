---
id: multisigwallet-183c9d74-rotate-signer-before-migrating
format: 2
title: B2BINPAY wallet locks if its only owner moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code unrotated; it can first sign a setConfig naming a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x183c9d74380d5001632833eae749d01d362ec626'
  name: MultiSigWallet
  project: b2binpay
  code: verified
  code_url: https://etherscan.io/address/0xbb7b38744e6d1802554872e355e34c1d5c7f67a2#code
  proxy_of: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  copies: 9
  family: a23eedce53c742f04a0bcbd118ddff0d
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Replace the owner key through setConfig, signed by the current owner, before that account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  file: project/contracts/MultiSigWallet.sol
  line: 276
  has: address recovered = ECDSA.recover(hash, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  file: project/contracts/MultiSigWallet.sol
  lines:
  - 276
  - 280
  has: address recovered = ECDSA.recover(hash, signature); if (!_owners.contains(recovered)) { revert InvalidSignature(recovered);
    }
  says: a recovered address that is not a stored owner reverts at once; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: execute
  source: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  file: project/contracts/MultiSigWallet.sol
  lines:
  - 382
  - 392
  has: this.checkSignatures(digest, signatures);
  says: execute checks the owners' signatures before it makes any call
  for:
  - action
  - evidence-2
  - what
- id: setconfig
  source: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  file: project/contracts/MultiSigWallet.sol
  lines:
  - 302
  - 304
  has: function setConfig(address[] calldata owners_, uint256 threshold_) external onlyFactory { _setConfig(owners_,
    threshold_);
  says: setConfig replaces the owner set and threshold
  for:
  - action
  - evidence-2
  - justification
- id: selfonly
  source: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  file: project/contracts/MultiSigWallet.sol
  lines:
  - 103
  - 106
  has: modifier onlyFactory() { if (msg.sender != address(this)) { revert UnauthorizedAccount(msg.sender);
  says: onlyFactory admits only the wallet itself, so setConfig and claimTo run only inside a signed batch
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claimself
  source: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  file: project/contracts/MultiSigWallet.sol
  lines:
  - 325
  - 327
  has: _claim(erc20, address(this), accountIds[i]);
  says: the open claim function sweeps deposit accounts into the wallet itself, not elsewhere
  for:
  - what
  - whose
- id: team
  source: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  file: project/contracts/MultiSigWallet.sol
  line: 2
  has: B2BINPAY https://b2binpay.com
  says: the verified source names B2BINPAY as its author
  for:
  - project
- id: owners
  call: '0x183c9d74380d5001632833eae749d01d362ec626'
  fn: isOwner(address)(bool)
  args:
  - '0x8fd2d7132e4253ff1903ba484283c12ea6ea71ed'
  is: true
  says: 0x8fd2...71ed is an owner of this wallet
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: count
  storage: '0x183c9d74380d5001632833eae749d01d362ec626'
  slot: 5
  is: 1
  says: the owner set's array (slot 5 after the name and version fallbacks, the reentrancy status, recipient and
    token) holds one address
  for:
  - what
- id: threshold
  call: '0x183c9d74380d5001632833eae749d01d362ec626'
  fn: threshold()(uint256)
  is: 1
  says: one signature is enough
  for:
  - evidence-2
  - what
  - whose
- id: ownercode
  code: '0x8fd2d7132e4253ff1903ba484283c12ea6ea71ed'
  is: empty
  says: the owner is an account without code today
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x8fd2d7132e4253ff1903ba484283c12ea6ea71ed'
  is: 8
  says: the owner account has sent 8 transactions, so it is live
  for:
  - action
- id: setupshut
  call: '0x183c9d74380d5001632833eae749d01d362ec626'
  fn: setup(address[],uint256)()
  args:
  - - '0x0000000000000000000000000000000000000001'
  - 1
  reverts: true
  says: setup cannot install new owners now that owners are set
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x183c9d74380d5001632833eae749d01d362ec626'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: nonce
  call: '0x183c9d74380d5001632833eae749d01d362ec626'
  fn: nonce()(uint256)
  is: 0
  says: execute raises this nonce on each batch, so no batch has ever run
  for:
  - what
- id: acctnonce
  nonce: '0x183c9d74380d5001632833eae749d01d362ec626'
  is: 1
  says: the wallet has created no deposit account, so nothing was ever swept through it
  for:
  - what
- id: implowners
  call: '0xbb7b38744e6d1802554872e355e34c1d5c7f67a2'
  fn: owners()(address[])
  is: []
  says: the implementation itself has no owners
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
- who: r-183c9d74, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: B2BINPAY multisig clone, 1-of-1: checkSignatures accepts only an ECDSA-recovered stored owner;
    setConfig runs only inside a signed batch. Idle and empty at the block; any later funds would lock if the owner
    moved to real code without rotating. The owner is live. INFORMATIONAL PQ-17 migration notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures reverts unless ECDSA.recover returns a stored owner (MultiSigWallet.sol:276-280); setConfig is onlyFactory (msg.sender == this, line 104); one EOA owner, threshold 1."
  claims: "35c07564fb5df00313cd32174db8d2f2a140ec62ab8e083c0acc7dc2d733779c"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses and can send the transaction itself, since execute has no caller check (project/contracts/MultiSigWallet.sol:338); its wallet vouches first for the signature checkSignatures recovers with ECDSA.recover (lines 276-280), called in the same transaction (line 384). Value leaves by Address.sendValue or functionCallWithValue with all gas (lines 389-393), so nothing else locks."
related: []
---

## What happens

This B2BINPAY wallet pays out only on ECDSA signatures of its owners: one account without code, with a threshold of one. If that owner moves to real code first, nothing can leave the wallet; an EIP-7702 delegation keeps working. It holds no ETH and has never executed a batch.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xbb7b38744e6d1802554872e355e34c1d5c7f67a2#code) recovers each signature with ECDSA and reverts unless it recovers an owner.
- setConfig replaces the owners only in a signed batch; the one [owner](https://etherscan.io/address/0x8fd2d7132e4253ff1903ba484283c12ea6ea71ed) signs alone.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of MultiSigWallet 0xbb7b...7a2. execute builds an EIP-712 digest over the calls and the nonce, then calls this.checkSignatures, which splits the packed 65-byte signatures, recovers each with ECDSA.recover, reverts with InvalidSignature unless the recovered address is in the stored owner set, requires ascending signers and stops once the threshold is met. Only then does execute make the calls. setConfig (owner set and threshold) and claimTo are onlyFactory, which means msg.sender must be the wallet itself, so they run only inside a signed batch. claim is open to anyone but sweeps deposit accounts into the wallet itself. setup is shut once owners are set. At the block the owner set holds one EOA (nonce 8) and the threshold is 1, so that key alone signs every batch and every rotation. Under EIP-8151 ecrecover returns nothing for an account with real code, ECDSA.recover reverts, and no batch can run: the wallet and anything swept into it are locked. Rotating first (a batch calling setConfig with a new key) avoids it.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: checkSignatures reverts as soon as a recovered address is not an owner (lines 276-280); the wallet's own isValidSignature only wraps checkSignatures.
- Ruled out: a direct call by the owner: setConfig and claimTo require msg.sender to be the wallet (line 104), and setup reverts because owners are set.
- Ruled out: the unused-implementation case: this clone is set up with one owner; the implementation 0xbb7b...7a2 itself has no owners and threshold 1 from its constructor, so it is not used alone.
- Ruled out: a break with nobody migrating: ecrecover is reached through ECDSA.recover with all gas, and no gas amount is fixed on the path.
- Ruled out: 8 other addresses run this code per the row; their state was not read and they are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
