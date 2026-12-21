---
id: mintabletoken-a13a962e-rotate-signer-before-migrating
format: 2
title: Unique Fans NFT minting stops if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa13a962ed48756874d2eafc24f5521a257c6823a'
  name: MintableToken
  code: verified
  code_url: https://etherscan.io/address/0xa13a962ed48756874d2eafc24f5521a257c6823a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x561751f3970de1b0b0fed282ff7463ec66f9bb0b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: mint
  source: '0xa13a962ed48756874d2eafc24f5521a257c6823a'
  file: D/Projects/Blockchain/UniqueFans/ufans_smartcontracts/Truffle_Deployment_Setup/1_ERC721MintableToken/contracts/MintableToken.sol
  line: 1389
  has: require(owner() == StringLibrary.getAddress(abi.encodePacked(this, tokenId, userWallet), v, r, s), "owner
    should sign tokenId");
  says: mint requires the recovered signer to equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa13a962ed48756874d2eafc24f5521a257c6823a'
  file: D/Projects/Blockchain/UniqueFans/ufans_smartcontracts/Truffle_Deployment_Setup/1_ERC721MintableToken/contracts/MintableToken.sol
  line: 1174
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: getAddress recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xa13a962ed48756874d2eafc24f5521a257c6823a'
  file: D/Projects/Blockchain/UniqueFans/ufans_smartcontracts/Truffle_Deployment_Setup/1_ERC721MintableToken/contracts/MintableToken.sol
  lines:
  - 91
  - 92
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner can hand ownership to a new address by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  call: '0xa13a962ed48756874d2eafc24f5521a257c6823a'
  fn: owner()(address)
  is: '0x561751f3970de1b0b0fed282ff7463ec66f9bb0b'
  says: the owner at the block is a set address
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x561751f3970de1b0b0fed282ff7463ec66f9bb0b'
  is: empty
  says: the owner's account has no code at the block
  for:
  - justification
- id: name
  call: '0xa13a962ed48756874d2eafc24f5521a257c6823a'
  fn: name()(string)
  is: Unique Fans
  says: the token is named Unique Fans
  for:
  - what
- id: supply
  call: '0xa13a962ed48756874d2eafc24f5521a257c6823a'
  fn: totalSupply()(uint256)
  is: '46'
  says: 46 tokens exist at the block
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
- who: r-a13a962e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: Unique Fans'' mint accepts only a plain ECDSA signature from owner() (no
    ERC-1271, no unsigned mint); the owner can hand the role to a new key with transferOwnership.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (MintableToken.sol:1388-1393) needs ecrecover to equal owner(), with no ERC-1271 or other mint path; transferOwnership (91-93) rotates; owner has no code, nonce 0"
  claims: "2c93c34a5ee68966aada9e86f49aea81610abeb34c7842a82ee8f5ac98bb46a4"
related: []
---

## What happens

This Unique Fans NFT contract lets a user mint a token when the contract's owner has signed it, checked with ECDSA. If the owner's account moves to real code, its signatures stop counting and minting stops; an EIP-7702 delegation keeps working. It has 46 tokens.

## Evidence

- [mint](https://etherscan.io/address/0xa13a962ed48756874d2eafc24f5521a257c6823a#code) requires that the owner's ECDSA signature recover to owner().
- [transferOwnership](https://etherscan.io/address/0xa13a962ed48756874d2eafc24f5521a257c6823a#code) lets the owner hand ownership, and the signing role, to a new address.

## Reviewer notes

### Mechanism

mint (lines 1388-1393) requires owner() == StringLibrary.getAddress(abi.encodePacked(this, tokenId, userWallet), v, r, s), and userWallet == msg.sender. getAddress (lines 1166-1175) hashes the message with the Ethereum signed message prefix and calls ecrecover. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the comparison fails and mint reverts. transferOwnership (lines 91-93) is onlyOwner, a direct call that still works from an account with code, and installs a new owner whose key then signs. owner() at the block is 0x561751f3970de1b0b0fed282ff7463ec66f9bb0b, an account with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: mint compares the ecrecover result with owner() and has none (lines 1388-1390, 1166-1175).
- Ruled out: another public mint path: _mint is reached from mint (line 1391); no other public function mints.
- Ruled out: an owner that is unset or already a contract: owner() returns 0x561751f3970de1b0b0fed282ff7463ec66f9bb0b, which holds no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
