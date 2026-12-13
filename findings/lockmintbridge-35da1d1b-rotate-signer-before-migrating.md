---
id: lockmintbridge-35da1d1b-rotate-signer-before-migrating
format: 2
title: Bridge minting stops if its one signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the admin can add a new signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  name: lockmintbridge
  code: verified
  code_url: https://etherscan.io/address/0x35da1d1b55c358104eedca9d656b5e5c6bad9044#code
  copies: 5
  family: 8de85189f52cceb14d208643bda3cf1c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner, then remove the old one with removeSigner, before the signer account moves
  to real code.
evidence_level: bytecode
checks:
- id: mintfn
  selector: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: mintFromLock(uint256,uint256,address,address,uint256,bytes[])
  says: the bridge has the signed mint function
  for:
  - what
- id: ecdsa
  bytecode: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code carries OpenZeppelin ECDSA's 'invalid signature' check, so it recovers signers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  has: 1626ba7e
  absent: true
  says: there is no ERC-1271 path for a signer with code
  for:
  - evidence-1
  - what
- id: mintok
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  data: '0xe571b5630000000000000000000000000000000000000000000000000000000000001e610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e7f1725e7734ce288f8367e1bb143e90bb3f0512000000000000000000000000438372206ce93f3d7a7e7ef9eb1b635d14b435240000000000000000000000000000000000000000000000000000005a3ec2a40000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041339ceda8e4e6e3fd1f4460db52a3010260c788e2ea7c9569398c80180aea3d2863bd162e64251b82ebb7b9de237ee5d87bb408a44553841117b23b8afec373c41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  at: 25309649
  is: ''
  says: the real mint with its one signature succeeds at the block before it
  for:
  - evidence-2
  - what
- id: badsig
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  data: '0xe571b5630000000000000000000000000000000000000000000000000000000000001e610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e7f1725e7734ce288f8367e1bb143e90bb3f0512000000000000000000000000438372206ce93f3d7a7e7ef9eb1b635d14b435240000000000000000000000000000000000000000000000000000005a3ec2a40100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041339ceda8e4e6e3fd1f4460db52a3010260c788e2ea7c9569398c80180aea3d2863bd162e64251b82ebb7b9de237ee5d87bb408a44553841117b23b8afec373c41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  at: 25309649
  reverts_with: 'lmb: bad-signer'
  says: the same signature over a changed amount recovers a non-signer and the mint is refused
  for:
  - evidence-1
  - justification
  - what
- id: minttx
  tx: '0xb8b757136ec2257a51009cbfd97acd8944ea3d9da17e10d731af1b0a00db8160'
  to: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  ok: true
  says: the real mint succeeded
  for:
  - evidence-2
- id: minted
  logs: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  topic: '0xa57e0b3c99355390dfcc7a80691e203403fbaa4be6f2ef2e6a63eea0eb0edd1a'
  from: 25309650
  to: 25309650
  count: 1
  has: 144319b2c2c150dc1702086ec591c171bcd487bb
  says: the mint event names token 0x1443...87bb as the token minted
  for:
  - evidence-2
  - what
- id: kkusd
  call: '0x144319b2c2c150dc1702086ec591c171bcd487bb'
  fn: symbol()(string)
  is: kKUSD
  says: the minted token is kKUSD
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: threshold()(uint256)
  is: 1
  says: one signature is needed
  for:
  - what
- id: count
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: signerCount()(uint256)
  is: 1
  says: the bridge counts one signer
  for:
  - justification
  - what
- id: role
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  is: true
  says: 0xf20c...ffc4 holds the signer role
  for:
  - what
- id: admin
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  is: true
  says: the same account holds the admin role
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  is: empty
  says: the signer is an ordinary account with no code
  for:
  - what
- id: signernonce
  nonce: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  min: 173
  says: the signer account is in use
  for:
  - what
- id: add
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  is: []
  says: the admin can add a signer at the block
  for:
  - action
  - justification
  - what
- id: addnobody
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: is missing role
  says: an account without the admin role cannot add a signer
  for:
  - action
- id: rmguard
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: removeSigner(address)()
  args:
  - '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  from: '0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4'
  reverts_with: 'lmb: threshold>signerCount'
  says: the last signer cannot be removed before another is added
  for:
  - action
- id: addtx
  tx: '0xc7430c0b7098dd67c0cb57d8c77116d76cd0102365d8d4b528a499b5f6f5ca90'
  to: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  ok: true
  says: the signer was added by an addSigner transaction
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
- id: kkusdbal
  call: '0x144319b2c2c150dc1702086ec591c171bcd487bb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  is: 0
  says: the bridge holds no kKUSD
  for:
  - notes
- id: kethbal
  call: '0xeec6f8e8e653993880b80a530abcb66f39b613ea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  is: 0
  says: the bridge holds no kETH
  for:
  - notes
- id: notpaused
  call: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: cname
  source: '0x35da1d1b55c358104eedca9d656b5e5c6bad9044'
  file: contracts/bridge/LockMintBridge.sol
  line: 28
  has: contract LockMintBridge is AccessControl, Pausable, ReentrancyGuard {
  says: the verified source names the contract LockMintBridge
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35da1d1b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LockMintBridge (kKUSD bridge): mints on one ECDSA signature from its single signer, which has
    no code and also holds the admin role; the admin can add a new signer with addSigner before the old one migrates
    (removeSigner keeps at least one). A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17).
    Refuter agreed. Reader''s correction: verify_card found the contract name empty; the source is verified on Routescan,
    so I added a source check naming LockMintBridge (the refuter''s answer on the unchanged claims stands). Candidate;
    the project is open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f8370a9a54ed8218d5e46bfce98d78d1e8091d95453366ab417c60a166b6c986"
related: []
---

## What happens

This bridge mints tokens such as kKUSD when its signers approve a lock with ECDSA signatures. It needs one signature and has one signer, an ordinary account that is also its admin. If that account moves to real code, minting stops until a new signer is added; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x35da1d1b55c358104eedca9d656b5e5c6bad9044#code) recovers signers with ECDSA and refuses a mint when the signature does not come from a signer.
- A [mint](https://etherscan.io/tx/0xb8b757136ec2257a51009cbfd97acd8944ea3d9da17e10d731af1b0a00db8160) of kKUSD went through on one signature; the signer was added by [addSigner](https://etherscan.io/tx/0xc7430c0b7098dd67c0cb57d8c77116d76cd0102365d8d4b528a499b5f6f5ca90).

## Reviewer notes

### Mechanism

Unverified code (judged from a decompiler's reading and from calls). mintFromLock(srcChainId, lockNonce, srcToken, to, amount, bytes[] sigs) builds a digest of the lock, recovers each signature with OpenZeppelin ECDSA (its revert strings are in the bytecode), rejects duplicates and addresses that are not signers ('lmb: bad-signer'), and needs at least threshold signatures before it calls the registered local token to mint to the recipient. At block 26,438,999 threshold() and signerCount() are 1 and the contract is not paused. Account 0xf20c...ffc4 holds DEFAULT_ADMIN_ROLE, SIGNER_ROLE, RELAYER_ROLE and PAUSER_ROLE, has no code and has sent 173 transactions. addSigner (admin role) grants the signer role and emits SignerAdded, as its transaction 0xc7430c0b... shows; removeSigner refuses to drop below threshold, so a new signer is added first. If the signer account takes real code, ecrecover returns nothing for it and mints stop; the same account can still call addSigner directly as admin, since a direct call does not need its signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount for the recovery: the study's scan finds no constant gas on the ecrecover call, and the real mint replays at its block without error.
- Ruled out: funds locked here: the contract holds no ETH, no kKUSD and no kETH at the block; burnForUnlock needs no signature.
- Ruled out: copies: 4 other addresses run this code; this card covers this address only, which is initialized and was used for a mint.

### Questions

- Which project runs this bridge? The code is unverified and nothing on chain read here names the team; the source chain id in its mint is 7777.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
