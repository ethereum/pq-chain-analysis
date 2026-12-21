---
id: kettofactory-b4aff864-rotate-signer-before-migrating
format: 2
title: KettoFactory stops launching tokens if its quote signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code, and the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  name: KettoFactory
  code: verified
  code_url: https://etherscan.io/address/0xb4aff864f27784c1362fcd3c11a81e8dd405a751#code
  copies: 1
  upgradeable: 'no'
  admin: '0x533785cf4a15a9ce632300b17de2b6172f16266c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the quote signer with setSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: launchfn
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  lines:
  - 501
  - 512
  has: _verify(lh, p.creator, creatorSig, startTick, signerSig);
  says: launch, callable only by the relayer, verifies the creator's and the signer's signatures before deploying
    the token
  for:
  - evidence-1
  - what
- id: verify
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  line: 563
  has: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
  says: the quote signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: platform
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  line: 431
  has: /// @notice The digest the platform signer signs for ONE chain (domain includes this chain id and this factory)
  says: the quote is signed by the platform's signer, per chain
  for:
  - action
  - what
- id: setsigner
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  line: 301
  has: function setSigner(address s) external onlyOwner {
  says: the owner can set the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setwrite
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  lines:
  - 302
  - 303
  has: signer = s;
  says: setSigner writes any non-zero address to the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: creatorpath
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 23
  has: if (signer.code.length == 0) {
  says: the creator's signature is recovered only for an account without code; an account with code is asked through
    ERC-1271
  for:
  - notes
- id: cancel
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  lines:
  - 466
  - 471
  has: if (msg.sender != e.creator) revert NotCreator();
  says: the creator cancels a pending deposit and is refunded, with no signature
  for:
  - what
- id: reclaim
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  lines:
  - 487
  - 493
  has: if (block.timestamp <= e.deadline) revert TooEarly();
  says: the creator reclaims a deposit in processing after its deadline, with no signature
  for:
  - what
- id: escrow
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  lines:
  - 454
  - 461
  has: 'creator: msg.sender,'
  says: the escrow holds the creators' launch fees and first-buy tokens
  for:
  - whose
- id: pausedguard
  source: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  file: src/KettoFactory.sol
  line: 507
  has: if (paused) revert Paused();
  says: launch is closed while the factory is paused
  for:
  - evidence-3
- id: owner
  call: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  fn: owner()(address)
  is: '0x533785cf4a15a9ce632300b17de2b6172f16266c'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  fn: signer()(address)
  is: '0x533785cf4a15a9ce632300b17de2b6172f16266c'
  says: the quote signer the factory trusts is the owner's account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keycode
  code: '0x533785cf4a15a9ce632300b17de2b6172f16266c'
  is: empty
  says: the owner, quote signer and relayer account has no code at the block
  for:
  - what
- id: paused
  call: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  fn: paused()(bool)
  is: false
  says: launches are not paused at the block
  for:
  - evidence-3
- id: relayer
  call: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  fn: relayer()(address)
  is: '0x533785cf4a15a9ce632300b17de2b6172f16266c'
  says: the relayer that may call launch is the same account as the owner
  for:
  - evidence-2
- id: lasttx
  tx: '0x9852418ab4983a7dd53213f01430cdf1905ef90b81675c178c4cf09bf45ae691'
  to: '0xb4aff864f27784c1362fcd3c11a81e8dd405a751'
  ok: true
  says: a launch (selector 0x696b2e57) to this factory succeeded at block 26,329,389
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4aff864, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KettoFactory launches tokens only when the stored quote signer signed the quote with ECDSA; one
    account with no code is owner, signer and relayer, and the factory is not paused. Re-rated from LOW to INFORMATIONAL
    (PQ-17), a migration notice; creators keep cancel and reclaim. Which pairs are enabled needs logs and stays
    a question. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: launch requires the stored signer's ECDSA quote (launchfn, verify); setSigner owner-only (setsigner, setwrite); cancel and reclaim need no signature (cancel, reclaim)"
  claims: "0ae8d7c58ceee01dd6cd8559ed1d1026beba7865578bd43a254b4a63ac48b53a"
related: []
---

## What happens

KettoFactory launches a token only with an ECDSA quote signature of its stored signer, the owner's account, which has no code. If that account takes real code, launches stop until a new signer is set; an EIP-7702 delegation keeps working. Creators can still cancel or reclaim deposits.

## Evidence

- [launch](https://etherscan.io/address/0xb4aff864f27784c1362fcd3c11a81e8dd405a751#code) recovers the quote signature with ECDSA and requires the stored signer, with no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x533785cf4a15a9ce632300b17de2b6172f16266c), also the quote signer and relayer, can replace the signer with setSigner at any time.
- A [launch](https://etherscan.io/tx/0x9852418ab4983a7dd53213f01430cdf1905ef90b81675c178c4cf09bf45ae691) went through at block 26,329,389, and the factory is not paused.

## Reviewer notes

### Mechanism

launch (relayer only, not paused) validates the signed parameters, then _verify checks two signatures. The creator's goes through SignatureChecker.isValidSignatureNow, which asks an account with code through ERC-1271 and recovers only accounts without code. The platform signer's quote (launch hash and opening tick, EIP-712 domain with this chain and this factory) is recovered with ECDSA.recover and must equal the stored `signer`; there is no ERC-1271 branch. Under EIP-8151 a signer account with real code recovers nothing, so recover reverts and no launch can go through. setSigner (onlyOwner) writes any non-zero address to `signer`, so the owner can rotate the key before the holder migrates. At the block one account without code is owner, signer and relayer, and launch is not paused. Other guards on the path: paused (setPaused, owner), the relayer (setRelayer, owner), the per-pair enabled flag and tick bounds (addPair, setPairEnabled, setPairBounds, owner), and remotesLocked and allChainsMask, which setRemotes sets once and nothing unsets. Deposits held in escrow leave by cancel (pending) or reclaim (after the signed deadline), both called by the creator with no signature check, or through a completed launch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the quote signer: _verify uses ECDSA.recover against the stored signer, with no code check (line 563).
- Ruled out: The creator's signature: SignatureChecker asks an account with code through ERC-1271 and recovers only accounts without code (SignatureChecker.sol line 23), so EIP-8151 does not change that path.
- Ruled out: A gas amount fixed in the code: OpenZeppelin ECDSA calls the precompile through Solidity's ecrecover with all gas; the scan records no gas constant and no replays fail.
- Ruled out: Implementation not in use: the address is not a proxy and was called in 10 transactions in the 90 days to the block; the latest traced launch recovered 0x533785cf4a15a9ce632300b17de2b6172f16266c twice (creator and quote signer).
- Ruled out: A signature another party relies on later (rated): the quote is checked in the same call that uses it; a creator's escrow stays refundable by cancel or reclaim without the signer.
- Ruled out: Other contracts of the source (KettoHook, KettoToken, KettoTokenDeployer) contain no signature recovery.

### Questions

- Which pairs are enabled at block 26,438,999 needs the PairAdded and PairEnabledChanged logs of this address; the card only relies on the factory not being paused and a launch 15 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
