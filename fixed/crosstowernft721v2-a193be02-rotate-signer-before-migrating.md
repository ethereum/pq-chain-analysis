---
id: crosstowernft721v2-a193be02-rotate-signer-before-migrating
format: 2
title: NFT signed minting stops if its owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code, and the owner can name a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa193be02399028d7428458762fe216ef15d636fa'
  name: CrossTowerNFT721V2
  code: verified
  code_url: https://etherscan.io/address/0xa193be02399028d7428458762fe216ef15d636fa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a key without real code with transferOwnership before moving the owner's account to real
  code.
evidence_level: source
checks:
- id: verify
  source: '0xa193be02399028d7428458762fe216ef15d636fa'
  file: ERC721.sol
  line: 759
  has: require(owner == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v,
    sign.r, sign.s), "Owner sign verification failed");
  says: the mint signature must recover with ECDSA to the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0xa193be02399028d7428458762fe216ef15d636fa'
  file: ERC721.sol
  lines:
  - 771
  - 776
  has: verifySign(tokenURI, msg.sender, sign);
  says: createCollectible checks an unused nonce and the owner's signature, then mints to the caller
  for:
  - what
- id: rotate
  source: '0xa193be02399028d7428458762fe216ef15d636fa'
  file: ERC721.sol
  lines:
  - 750
  - 753
  has: owner = newOwner;
  says: transferOwnership, onlyOwner, replaces the owner that verifySign trusts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-sim
  call: '0xa193be02399028d7428458762fe216ef15d636fa'
  fn: transferOwnership(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x3f4b7bce967c668813dab8bcb20581d010c6a6f7'
  is: true
  says: the owner 0x3f4b...a6f7 can call transferOwnership at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xa193be02399028d7428458762fe216ef15d636fa'
  fn: transferOwnership(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot change the owner
  for:
  - evidence-2
- id: owner-slot
  storage: '0xa193be02399028d7428458762fe216ef15d636fa'
  slot: '0xf'
  is: '0x0000000000000000000000003f4b7bce967c668813dab8bcb20581d010c6a6f7'
  says: the derived contract's owner, the signer verifySign trusts
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x3f4b7bce967c668813dab8bcb20581d010c6a6f7'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x3f4b7bce967c668813dab8bcb20581d010c6a6f7'
  is: 41
  says: the owner key has sent 41 transactions
  for:
  - evidence-2
- id: live-sim
  call: '0xa193be02399028d7428458762fe216ef15d636fa'
  data: '0xd1c58bdd00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000db4da5f7ef412b100000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: Owner sign verification failed
  says: a mint with a fresh nonce and a wrong signature fails only at the owner's signature check
  for:
  - what
- id: proxy-mint
  source: '0xa193be02399028d7428458762fe216ef15d636fa'
  file: ERC721.sol
  lines:
  - 716
  - 719
  has: 'require(msg.sender == transferProxy,"ERC721: caller is not Approved");'
  says: mintAndTransfer mints without a signature when the transfer proxy calls it
  for:
  - what
- id: proxy-addr
  call: '0xa193be02399028d7428458762fe216ef15d636fa'
  fn: transferProxy()(address)
  is: '0x3ee7fd3f5c3f93273d7afa49abe75c61695d068a'
  says: the transfer proxy at the block
  for:
  - what
- id: proxy-code
  code: '0x3ee7fd3f5c3f93273d7afa49abe75c61695d068a'
  is: contract
  says: the transfer proxy is a contract
  for:
  - what
- id: proxy-sim
  call: '0xa193be02399028d7428458762fe216ef15d636fa'
  fn: mintAndTransfer(address,address,uint256,uint256,string,bytes)(uint256)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000a2'
  - 0
  - 0
  - x
  - 0x
  from: '0x3ee7fd3f5c3f93273d7afa49abe75c61695d068a'
  is: 7
  says: a call from the transfer proxy mints token 7 without a signature
  for:
  - what
- id: mint-tx
  tx: '0x1562211a79c92f35c8de0f1c95290ab1453e4d101a74b069365e32a9b7aeaca1'
  to: '0xa193be02399028d7428458762fe216ef15d636fa'
  ok: true
  says: a createCollectible transaction to this contract succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a193be02, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; transferOwnership writes slot 15, the owner the signature check reads; transfer proxy''s
    mint is another party, so not PQ-19; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign (ERC721.sol:759) compares owner (slot 15, codeless EOA) to ecrecover only; live-sim reaches that check; owner can rotate via transferOwnership (rotate-sim true)"
  claims: "c58a355132b9f7835c9ddde477d4da45c5d5662b96ea106d2d639c93511c00d0"
related: []
---

## What happens

Callers mint here with the stored owner's ECDSA signature and a fresh nonce; nothing else gates it, so the path is live. If the owner's account takes real code, these mints stop until it names a new owner with transferOwnership. Its transfer proxy contract can still mint without a signature.

## Evidence

- [verifySign](https://etherscan.io/address/0xa193be02399028d7428458762fe216ef15d636fa#code) requires the stored owner to equal the address recovered with ECDSA.
- [transferOwnership](https://etherscan.io/address/0xa193be02399028d7428458762fe216ef15d636fa#code) lets the owner, an account without code at the block, name a new owner.
- A [signed mint](https://etherscan.io/tx/0x1562211a79c92f35c8de0f1c95290ab1453e4d101a74b069365e32a9b7aeaca1) went through on this contract.

## Reviewer notes

### Mechanism

createCollectible (lines 771-780) marks the nonce used, then verifySign (lines 757-760) hashes this contract, the caller, the token URI and the nonce, and requires the derived contract's private owner (storage slot 15, 0x3f4b7bce967c668813dab8bcb20581d010c6a6f7 at the block) to equal the ECDSA-recovered address. A call with a fresh nonce and a wrong signature reverts with 'Owner sign verification failed', so no other guard stops it at the block. transferOwnership (lines 750-755) is onlyOwner; a simulated call from the owner returns true and one from another address reverts. mintAndTransfer (lines 716-724) mints without a signature when called by transferProxy, 0x3ee7fd3f5c3f93273d7afa49abe75c61695d068a, a contract; a simulated call from it returns token id 7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: verifySign compares only the ecrecover result (line 759).
- Ruled out: an unset or code-holding key: the owner in slot 15 has no code and nonce 41 at the block.
- Ruled out: the path being closed: a fresh-nonce call reaches the signature check and fails only there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
