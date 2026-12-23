---
id: tdjsyntheticnft-b295531d-rotate-signer-before-migrating
format: 2
title: TopDJ NFT whitelist mints stop if the executor key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the executor key's account takes real code; the owner can set a new executor first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  name: TDJSyntheticNft
  code: verified
  code_url: https://etherscan.io/address/0xb295531decfb26e98b963e9256ea61fb4baea22d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb91119e119fb87a3284641ba0f592ebb9172b773'
value:
  usd: 632
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new executor with setExecutorAddress before moving the executor key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  file: TDJSyntheticNft.sol
  line: 1698
  has: return ECDSA.recover(keccak256(abi.encode(to, code, _timestamp)), _signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  file: TDJSyntheticNft.sol
  line: 1665
  has: require(signerOwner == executorAddress, "Not authorized to mint");
  says: the recovered signer must equal the stored executor
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  file: TDJSyntheticNft.sol
  lines:
  - 1646
  - 1648
  has: function setExecutorAddress(address _executorAddress) public onlyOwner {
  says: the owner replaces the executor key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  fn: owner()(address)
  is: '0xb91119e119fb87a3284641ba0f592ebb9172b773'
  says: the owner that can set a new executor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb91119e119fb87a3284641ba0f592ebb9172b773'
  is: 24
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
  - justification
- id: executor
  call: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  fn: executorAddress()(address)
  is: '0x375ab956c847b7b79bad08b349e59121f3d709c0'
  says: the executor key is set
  for:
  - what
- id: execcode
  code: '0x375ab956c847b7b79bad08b349e59121f3d709c0'
  is: empty
  says: the executor account has no code yet
  for:
  - notes
- id: pause
  storage: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  slot: 13
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'PAUSE is false: whitelist mints are open'
  for:
  - what
- id: lastmint
  tx: '0x29683705ea7043fd8c1d4991898c38784a7b1c7c86260afba5dc54e99fb7a727'
  to: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  ok: true
  says: the latest whitelist mint, June 2022
  for:
  - evidence-3
  - what
- id: withdraw
  source: '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  file: TDJSyntheticNft.sol
  lines:
  - 1705
  - 1706
  has: function withDrawAll(address payable to) public onlyOwner{
  says: the ETH from sales is the owner's to withdraw
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb295531decfb26e98b963e9256ea61fb4baea22d'
  is: 350000000000000000
  says: the contract holds 0.35 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b295531d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TopDJ''s TDJSyntheticNft (verified): free whitelist mints need an ECDSA signature from the stored
    executor key (an account with no code that never sent a transaction, presumed live); no ERC-1271 path. The owner,
    a live account, can set a new executor with setExecutorAddress. An executor that takes real code stops whitelist
    mints until then: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. Not
    paused, but dormant: the last whitelist mint was in June 2022 (supply 81 then and at the block; one later paid
    mint). The 0.35 ETH is the owner''s to withdraw. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintByWhitelist requires ECDSA.recover == executorAddress (TDJSyntheticNft.sol:1665,1698); owner-only setExecutorAddress (1646) rotates it; PAUSE slot 13 is 0 at the block"
  claims: "b8906206dc35da9901faf63757c6983d7f6876ebc5bd4e1748c8472a09f56161"
related: []
---

## What happens

Free whitelist mints need an ECDSA signature from the stored executor key. If that account takes real code, they stop until the owner sets a new executor; an EIP-7702 delegation keeps working. Sales are not paused, but the last whitelist mint was in June 2022.

## Evidence

- [mintByWhitelist](https://etherscan.io/address/0xb295531decfb26e98b963e9256ea61fb4baea22d#code) recovers the signer with ECDSA and requires it to equal executorAddress.
- The [owner](https://etherscan.io/address/0xb91119e119fb87a3284641ba0f592ebb9172b773) can replace the executor with setExecutorAddress.
- The [last whitelist mint](https://etherscan.io/tx/0x29683705ea7043fd8c1d4991898c38784a7b1c7c86260afba5dc54e99fb7a727) succeeded in block 14,991,358.

## Reviewer notes

### Mechanism

mintByWhitelist(to, timestamp, code, signature) recovers the signer of keccak256(abi.encode(to, code, timestamp)) with OpenZeppelin ECDSA (line 1698) and requires it to equal the stored executorAddress (line 1665); it then marks the code and the recipient as used and mints one token for free. setExecutorAddress (lines 1646-1649, onlyOwner) replaces the executor. At block 26,438,999 the executor is 0x375a...09c0 (no code, nonce 0: a signing key that never sent a transaction), the owner is 0xb911...b773 (no code, nonce 24), PAUSE (slot 13) is false, 81 of 8,888 tokens exist. The executor gates nothing else; withDrawAll and setPause are the owner's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for an executor with code: signatureWallet calls ECDSA.recover only (line 1698).
- Ruled out: a direct path for the same act: mint() sells a token at nftPrice to the caller and mintToAdmin mints to the owner; neither gives a whitelisted address its free mint.
- Ruled out: path closed: the sale is not paused (slot 13 is zero), the executor key is set and has no code, and a live owner can replace it.
- Ruled out: a rated issue: the recovery goes through Solidity's ecrecover with all gas forwarded, and no other party holds a signature the contract checks later; nothing breaks with nobody migrating.
- Ruled out: no other address runs this code (family of one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
