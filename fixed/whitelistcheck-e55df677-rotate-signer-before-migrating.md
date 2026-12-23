---
id: whitelistcheck-e55df677-rotate-signer-before-migrating
format: 2
title: Whitelist sale signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Passes fail only once the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe55df677c44d0c82f652668e743a004dedcea941'
  name: whitelistCheck
  code: verified
  code_url: https://etherscan.io/address/0xe55df677c44d0c82f652668e743a004dedcea941#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38d5085b3452b164512061219d0c1793259bcf32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe55df677c44d0c82f652668e743a004dedcea941'
  file: whitelistCheck.sol
  line: 462
  has: return ECDSA.recover(digest, whitelist.signature);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe55df677c44d0c82f652668e743a004dedcea941'
  file: whitelistCheck.sol
  line: 442
  has: require(getSigner(whitelist) == designatedSigner,"Signer doesn't match");
  says: buy requires the recovered signer to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: forward
  source: '0xe55df677c44d0c82f652668e743a004dedcea941'
  file: whitelistCheck.sol
  line: 444
  has: nftFactory.buyAndStake{value:msg.value}
  says: buy forwards the payment to the NFT contract's buyAndStake
  for:
  - what
- id: rotate
  source: '0xe55df677c44d0c82f652668e743a004dedcea941'
  file: whitelistCheck.sol
  lines:
  - 437
  - 439
  has: function setSigner(address _newSigner) external onlyOwner{
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: setcontract
  source: '0xe55df677c44d0c82f652668e743a004dedcea941'
  file: whitelistCheck.sol
  lines:
  - 433
  - 435
  has: function setContract(address _nftAddress) external onlyOwner{
  says: the owner can repoint the NFT contract
  for:
  - what
- id: owner
  call: '0xe55df677c44d0c82f652668e743a004dedcea941'
  fn: owner()(address)
  is: '0x38d5085b3452b164512061219d0c1793259bcf32'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x38d5085b3452b164512061219d0c1793259bcf32'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x38d5085b3452b164512061219d0c1793259bcf32'
  is: 109
  says: the owner has sent 109 transactions, so its key is live
  for:
  - justification
- id: signer
  storage: '0xe55df677c44d0c82f652668e743a004dedcea941'
  slot: '0x2'
  is: '0x000000000000000000000000430a5a354cfcc6b5807754208389724d2d0c59d3'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0x430a5a354cfcc6b5807754208389724d2d0c59d3'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: nft
  storage: '0xe55df677c44d0c82f652668e743a004dedcea941'
  slot: '0x1'
  is: '0x000000000000000000000000b0b748190f46ddade510b08798171235766c4d30'
  says: buy forwards to this NFT contract
  for:
  - evidence-2
  - what
- id: nftname
  call: '0xb0b748190f46ddade510b08798171235766c4d30'
  fn: name()(string)
  is: HungerBrainz
  says: the NFT contract is HungerBrainz
  for:
  - what
- id: rejects
  call: '0xb0b748190f46ddade510b08798171235766c4d30'
  fn: buyAndStake(bool,uint8,uint256,address)
  args:
  - false
  - 0
  - 1
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xe55df677c44d0c82f652668e743a004dedcea941'
  reverts_with: Not whitelisted
  says: the NFT contract rejects calls from this contract at the block
  for:
  - evidence-2
  - what
- id: admin
  storage: '0xb0b748190f46ddade510b08798171235766c4d30'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000038d5085b3452b164512061219d0c1793259bcf32'
  says: this contract's owner is also the NFT proxy's admin
  for:
  - what
- id: upgrade
  call: '0xb0b748190f46ddade510b08798171235766c4d30'
  data: '0xd784d4260000000000000000000000003516dc15fccdc61f257ebb6db112c5fb38aa2fd1'
  from: '0x38d5085b3452b164512061219d0c1793259bcf32'
  is: 0x
  says: the admin can call setImplementation on the NFT proxy
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e55df677, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WhitelistCheck sale for HungerBrainz: buy accepts a whitelist pass only if its ECDSA signer is
    the one stored key, which the live owner can replace with setSigner. Dormant at the block: the NFT contract
    refuses this contract''s calls, but the same owner can repoint or upgrade it. PQ-17 migration notice, re-rated
    from LOW to INFORMATIONAL. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires ECDSA.recover (line 462) to equal designatedSigner (line 442), replaceable by onlyOwner setSigner (437-439); dormant state shown by the Not whitelisted revert and read slots"
  claims: "f60665d07ce33f71408e0907442f4229482f51c9502f3ce8a5cff78e8ae8aa8a"
related: []
---

## What happens

This contract sells HungerBrainz NFTs: buy needs a pass signed with ECDSA by one stored signer key. At the block the NFT contract rejects its calls, so sales are dormant until the owner repoints it. If the signer's account takes real code, every pass fails; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0xe55df677c44d0c82f652668e743a004dedcea941#code) requires the ECDSA signer of the pass to equal the stored signer; the owner can replace it with setSigner.
- The [NFT contract](https://etherscan.io/address/0xb0b748190f46ddade510b08798171235766c4d30) rejects buyAndStake calls from this contract with "Not whitelisted" at the block.

## Reviewer notes

### Mechanism

buy (lines 441-445) recovers the signer of an EIP-712 Whitelist pass with OpenZeppelin-style ECDSA.recover (line 462, ecrecover at line 267, reverting on a zero result), requires it to equal designatedSigner (storage slot 2, 0x430a5a35...59d3, an account with no code and nonce 8), requires the pass's userAddress to be the caller, and forwards msg.value to nftFactory.buyAndStake (slot 1, 0xb0b74819...4d30, the HungerBrainz NFT proxy). setSigner (lines 437-439) and setContract (lines 433-435) are onlyOwner; owner() is 0x38d5085b...cf32, an account with no code and nonce 109. The NFT implementation's buyAndStake, read from bytecode, checks a flag in slot 10 (set to 1) and then requires the caller to equal the address in slot 18, which is zero; so a call from this contract reverts with Not whitelisted. The same 0x38d5 address is the NFT proxy's EIP-1967 admin and can call setImplementation; the NFT's own owner() is 0x6a418cd0...1a87. So the signed path is dormant but can be reopened. Under EIP-8151 ecrecover returns nothing for a signer with real code, ECDSA.recover reverts, and every buy fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: buy and _verify (lines 441-463) only call ECDSA.recover; there is no isValidSignature call.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas (line 267).
- Ruled out: path closed for good: the NFT rejects this contract at the block, but the owner can repoint nftFactory with setContract and, as the NFT proxy's admin, change the NFT's code with setImplementation.
- Ruled out: funds at stake here: buy forwards msg.value to the NFT contract; this address holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
