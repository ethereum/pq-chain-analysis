---
id: boblcarepackage-e9f5cd35-rotate-signer-before-migrating
format: 2
title: Care package claims fail for a signer key whose account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  name: BOBLCarePackage
  code: verified
  code_url: https://etherscan.io/address/0xe9f5cd35e6d87ffadf8459795b6c28d437772628#code
  copies: 1
  upgradeable: 'no'
  admin: '0x894cce3c3e0318e1b3e9809a89610df2f24a23a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer key with setSigners before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  file: contracts/BOBLCarePackage.sol
  line: 143
  has: return ECDSA.recover(messageDigest, _signature);
  says: the signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  file: contracts/BOBLCarePackage.sol
  lines:
  - 105
  - 114
  has: '} else if(signer == royalSigner){'
  says: the recovered address is compared with the three stored signer keys
  for:
  - evidence-1
  - what
- id: tiers
  source: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  file: contracts/BOBLCarePackage.sol
  lines:
  - 116
  - 124
  has: reward *= royalEpochYield;
  says: the reward is the epochs times the yield of the signer's tier
  for:
  - what
- id: mint
  source: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  file: contracts/BOBLCarePackage.sol
  line: 88
  has: erc20Token.mint(msg.sender, reward);
  says: the reward is minted in the configured ERC-20 token
  for:
  - what
- id: bobl
  call: '0x2af3cc814b0a10abed25c62b9bb679da667e4bda'
  fn: symbol()(string)
  is: BOBL
  says: the reward token configured at erc20Token is BOBL
  for:
  - what
- id: bobladdr
  call: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  fn: erc20Token()(address)
  is: '0x2af3cc814b0a10abed25c62b9bb679da667e4bda'
  says: the configured reward token
  for:
  - what
- id: roos
  call: '0xca49b939ad0b0b148fa61641d799e7777ad2e5db'
  fn: name()(string)
  is: Rowdy Roos
  says: the NFT whose holders claim is Rowdy Roos
  for:
  - what
- id: roosaddr
  call: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  fn: erc721Token()(address)
  is: '0xca49b939ad0b0b148fa61641d799e7777ad2e5db'
  says: the configured NFT
  for:
  - what
- id: ecdsa0
  source: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: if (signer == address(0)) {
  says: a zero result from ecrecover is an invalid signature
  for:
  - justification
  - what
- id: ecdsarevert
  source: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: rotate
  source: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  file: contracts/BOBLCarePackage.sol
  lines:
  - 66
  - 70
  has: function setSigners(address[] calldata signers) public onlyOwner{
  says: the owner replaces the three signer keys
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  fn: owner()(address)
  is: '0x894cce3c3e0318e1b3e9809a89610df2f24a23a4'
  says: the owner that can call setSigners
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x894cce3c3e0318e1b3e9809a89610df2f24a23a4'
  is: 535
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x894cce3c3e0318e1b3e9809a89610df2f24a23a4'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: s8
  storage: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  slot: 8
  is: '0x000000000000000000000000fc2c0b389a8fbdaa8731ec005166a14cd92c4156'
  says: rowdySigner is set
  for:
  - evidence-1
- id: s9
  storage: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  slot: 9
  is: '0x00000000000000000000000003109abdc742d8fb83dcae397ace93304abc56b6'
  says: ragingSigner is set
  for:
  - evidence-1
- id: s10
  storage: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  slot: 10
  is: '0x000000000000000000000000cb9e57ad39819f0d4d227017a70df1dfd5d33e91'
  says: royalSigner is set
  for:
  - evidence-1
- id: c100
  call: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  fn: isClaimed(uint16)(bool)
  args:
  - 100
  is: false
  says: token 100 has not claimed its care package
  for:
  - justification
- id: c500
  call: '0xe9f5cd35e6d87ffadf8459795b6c28d437772628'
  fn: isClaimed(uint16)(bool)
  args:
  - 500
  is: false
  says: token 500 has not claimed its care package
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e9f5cd35, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: BOBL care package claims check three stored signer keys; the live owner can setSigners.
    LOW -> INFORMATIONAL. Refuter agrees. Settled normally per the lead''s ruling.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "32e06200fe80b06aba8d980635d4cb3d00c7c0c5fef7e9db37bc054dd81a7c06"
related: []
---

## What happens

This contract mints BOBL care packages to Rowdy Roos holders, sized by which of three stored signer keys signed for the token. If a signer moves its account to real code, its signatures recover nothing and the claim reverts; an EIP-7702 delegation keeps working.

## Evidence

- [claimCarePackage](https://etherscan.io/address/0xe9f5cd35e6d87ffadf8459795b6c28d437772628#code) recovers each signature with ECDSA and compares it with three stored signer keys.
- [setSigners](https://etherscan.io/address/0xe9f5cd35e6d87ffadf8459795b6c28d437772628#code) lets the owner, an account that has sent transactions, replace all three keys.

## Reviewer notes

### Mechanism

claimCarePackage (lines 73-90) requires msg.sender to be the named owner and, per token, to own it or have it staked, then calls _claimCarePackage and mints the summed reward in BOBL. _claimCarePackage (lines 103-129) refuses a token already claimed, recovers the signer of the eth-signed hash with OpenZeppelin ECDSA.recover (line 143), compares it with rowdySigner, ragingSigner and royalSigner (lines 108-114), and sets the reward as 16 epochs times that tier's yield. ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol lines 169-171 and 26-27), which is what EIP-8151 returns for a signer whose account holds real code, so a claim carrying that signer's signature reverts. setSigners (lines 66-70) is onlyOwner and replaces all three keys. At the block the owner is 0x894cce3c3e0318e1b3e9809a89610df2f24a23a4, an account without code with nonce 535; the three signer slots 8-10 hold accounts without code and nonce 0. Tokens 100 and 500 are not yet claimed. The contract has no pause flag or deadline on the claim path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the contract only calls ECDSA.recover (line 143), and the source has no isValidSignature call.
- Ruled out: a proxy or upgrade path: the tool read no proxy slots and no DELEGATECALL; the signer keys change only through setSigners.
- Ruled out: an unset key: storage slots 8, 9 and 10 hold the three signer addresses at the block.
- Ruled out: a dead owner: owner() is an account without code with nonce 535 at the block.
- Ruled out: a closed path: isClaimed is false for tokens 100 and 500 at the block, and Rowdy Roos has 9,999 tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
