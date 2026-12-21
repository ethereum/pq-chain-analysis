---
id: gridgang-3ead1a2a-rotate-signer-before-migrating
format: 2
title: Grid Gang presale stops if its allowance signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  name: GridGang
  code: verified
  code_url: https://etherscan.io/address/0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8557ccab66f6fca667d3268de28700889f4d28a6'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the allowance signer with setAllowancesSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  file: contracts/SignedAllowance.sol
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the recovered address must equal the signer passed in, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  file: contracts/GridGang.sol
  lines:
  - 148
  - 158
  has: _useAllowance(msg.sender, nonce, signature);
  says: mintPresale checks the allowance signature before minting
  for:
  - evidence-1
  - what
- id: signer
  call: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  fn: allowancesSigner()(address)
  is: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
  says: the stored allowance signer at the block
  for:
  - what
- id: rotate
  source: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  file: contracts/GridGang.sol
  lines:
  - 237
  - 239
  has: function setAllowancesSigner(address newSigner) external onlyOwner {
  says: the owner can replace the allowance signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  file: contracts/GridGang.sol
  lines:
  - 227
  - 229
  has: function setIsSignedSaleActive(bool _isSignedSaleActive) external onlyOwner {
  says: the owner can open or close the presale
  for:
  - evidence-2
  - what
- id: signed-off
  call: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  fn: isSignedSaleActive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: public-on
  call: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  fn: isPublicSaleActive()(bool)
  is: true
  says: the public sale is open at the block
  for:
  - what
- id: grid-on
  call: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  fn: isGridSaleActive()(bool)
  is: true
  says: the Infinite Grid holder sale is open at the block
  for:
  - what
- id: owner
  call: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  fn: owner()(address)
  is: '0x8557ccab66f6fca667d3268de28700889f4d28a6'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x8557ccab66f6fca667d3268de28700889f4d28a6'
  is: 71
  says: the owner is a live account that has sent 71 transactions
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  file: contracts/GridGang.sol
  lines:
  - 218
  - 221
  has: function withdraw() public onlyOwner {
  says: the ETH held is sale proceeds only the owner withdraws
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5'
  is: 80000000000000000
  says: the contract holds 0.08 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ead1a2a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GridGang (verified): the presale accepts ECDSA allowances only from one stored signer (no code, 173
    txs), no ERC-1271. Dormant: isSignedSaleActive false, about 2,520 of 3,333 still mintable; the live owner (71
    txs) can reopen with setIsSignedSaleActive and replace the signer with setAllowancesSigner. 0.08 ETH owner-withdrawn
    (operator). PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GridGang (verified): the presale accepts ECDSA allowances only from one stored signer (no code, 173 txs), no ERC-1271. Dormant: isSignedSaleActive false, about 2,520 of 3,333 still mintable; the li..."
  claims: "e94c6f0a5e4993fed652e7f33c879455f7c16af5f5abe88c02863a58a3effb92"
related: []
---

## What happens

The presale mint needs an allowance signed with ECDSA by one stored signer key. The presale is closed; the owner can reopen it, and the public and holder sales are open. If the signer account takes real code, presale mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x3ead1a2adfe8a30f5314054d9fb3eae136e144a5#code) requires the recovered address to equal the stored allowance signer.
- The [owner](https://etherscan.io/address/0x8557ccab66f6fca667d3268de28700889f4d28a6) can replace the signer with setAllowancesSigner and reopen the presale.

## Reviewer notes

### Mechanism

mintPresale (GridGang.sol 148-158) requires isSignedSaleActive, then _useAllowance -> validateSignature -> _validateSignature (SignedAllowance.sol 76-92), which recovers the EIP-191 hash of (account, nonce, contract) with OpenZeppelin ECDSA and requires it to equal _allowancesSigner, then marks the message used. setAllowancesSigner (onlyOwner, GridGang.sol 237-239) replaces the signer; setIsSignedSaleActive (onlyOwner, 227-229) opens or closes the presale. At block 26,438,999 the presale flag is false, the public and Grid sales are true, 810 tokens of 3,333 are minted, and the signer 0xd0bd…13c7 and owner 0x8557…28a6 are accounts without code (nonces 173 and 71). The 0.08 ETH held leaves only through withdraw (onlyOwner, transfer to the owner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature has none (SignedAllowance.sol 86).
- Ruled out: path closed for good: the presale flag is false, but the owner, an account without code with nonce 71, can set it again with setIsSignedSaleActive.
- Ruled out: a rated issue under EIP-8151 alone: the recovery uses OpenZeppelin ECDSA through the precompile with all gas; no replay is listed for this code, and the three calls in the last 90 days were setApprovalForAll, not presale mints.
- Ruled out: project: the only @author line names the author of the SignedAllowance helper, not a team; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
