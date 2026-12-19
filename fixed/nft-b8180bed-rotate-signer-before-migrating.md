---
id: nft-b8180bed-rotate-signer-before-migrating
format: 2
title: Poker Face mints stop if its operator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the operator account moves to real code; the owner can set a new operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9090205380d2d37d5bebaca4d74f42c098ec71bc'
value:
  usd: 2454
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setOperator with a new signing key before the operator's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  file: NFT.sol
  line: 1774
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: mint recovers the signer of the mint permission with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  file: NFT.sol
  line: 1775
  has: require(signer == operator, "NFT:invalid signer");
  says: the recovered address must be the stored operator
  for:
  - evidence-1
  - justification
  - what
- id: setop
  source: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  file: NFT.sol
  lines:
  - 1739
  - 1741
  has: function setOperator(address _operator) public onlyOwner {
  says: the owner can replace the operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  file: NFT.sol
  lines:
  - 1784
  - 1786
  has: to.transfer(address(this).balance);
  says: the owner can send the whole balance, the mint proceeds, to an address it names
  for:
  - whose
- id: owner
  call: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  fn: owner()(address)
  is: '0x9090205380d2d37d5bebaca4d74f42c098ec71bc'
  says: the owner that can set the operator and claim the balance
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0x9090205380d2d37d5bebaca4d74f42c098ec71bc'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x9090205380d2d37d5bebaca4d74f42c098ec71bc'
  is: 48
  says: the owner has sent 48 transactions
  for:
  - notes
- id: operator
  call: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  fn: operator()(address)
  is: '0x9dba31861997aea27098e0cb40c2641f83634f25'
  says: the stored operator key that must sign each mint
  for:
  - evidence-1
- id: opcode
  code: '0x9dba31861997aea27098e0cb40c2641f83634f25'
  is: empty
  says: the operator account has no code at the block
  for:
  - notes
- id: price
  call: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  fn: price()(uint256)
  is: 40000000000000000
  says: a mint costs 0.04 ETH
  for:
  - what
- id: supply
  call: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  fn: totalSupply()(uint256)
  is: 334
  says: 334 tokens are minted
  for:
  - what
- id: cap
  call: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  fn: cap()(uint256)
  is: 10000
  says: the cap is 10,000 tokens
  for:
  - what
- id: pastmint
  tx: '0xa5731b559833f5e92e7f23af449903c0718b92b10526f5ff8d07b34fbd23ca80'
  to: '0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03'
  ok: true
  says: a mint that went through in 2022
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8180bed, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Poker Face NFT (verified): mints only when the stored operator key signs, ECDSA only; the owner,
    a live EOA, can replace it with setOperator: migration notice, INFORMATIONAL (PQ-17), down from the study''s
    LOW. 334 of 10,000 minted, so minting is open; the 1.36 ETH is mint proceeds the owner withdraws (whose: operator).
    The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA.recover == operator (NFT.sol 1774-1775); owner (no code, nonce 48) can setOperator; 334/10000 minted, price 0.04 ETH"
  claims: "52d56487670da921b6bf7ec035a8c844b44e569a44a20bcae29690e64b00802f"
related: []
---

## What happens

Poker Face mints a token for 0.04 ETH only with a signature from its stored operator key; 334 of 10,000 are minted. If the operator's account moves to real code, every mint fails until the owner sets a new operator. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03#code) recovers the signer with ECDSA and requires it to equal the stored operator.
- [setOperator](https://etherscan.io/address/0xb8180bed5a2980f31a65ef4ce2ead0025fef0a03#code) lets the owner, an account with no code, replace the operator.

## Reviewer notes

### Mechanism

mint (NFT.sol, lines 1766-1782) requires a caller without code and msg.value == price, builds the EIP-712 hash of Mint(avatarId), recovers it with OpenZeppelin ECDSA (line 1774) and requires the result to equal the stored operator (line 1775). Under EIP-8151 ecrecover returns nothing for an operator account with real code, ECDSA.recover reverts, and no mint goes through. setOperator (lines 1739-1741, onlyOwner) replaces the operator. At the block the owner is 0x9090...71bc, an account with no code and nonce 48; the operator is 0x9dba...4f25, an account with no code and nonce 0 (it signs off chain). claim (lines 1784-1786, onlyOwner) sends the whole balance, mint proceeds, to an address the owner names.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or second mint path: mint is the only function that mints, and it compares the recovered address only with operator (lines 1766-1782).
- Ruled out: path closed: 334 of 10,000 tokens are minted and the owner is an account that has sent 48 transactions, so the mint and setOperator stay open.
- Ruled out: the 2,300-gas transfer in claim: the owner names the recipient, so it can pick an account that accepts it; the owner's own key is not checked by signature.
- Ruled out: the isContract check on the minter rejects callers with any code, a 7702 delegation included, today already; that is not an EIP-8151 effect.
- Ruled out: a rated issue: OpenZeppelin ECDSA calls ecrecover with all gas, and nobody's held signature is rechecked later; the operator signs mint permissions that buyers use at once.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
