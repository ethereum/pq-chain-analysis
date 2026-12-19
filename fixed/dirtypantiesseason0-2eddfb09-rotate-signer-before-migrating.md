---
id: dirtypantiesseason0-2eddfb09-rotate-signer-before-migrating
format: 2
title: NFT claims stop if the mint signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  name: DirtyPantiesSeason0
  code: verified
  code_url: https://etherscan.io/address/0x2eddfb094f9a1acd98f2cd069bd6648a752735e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcfc9dcaae853b34cba91412ef355f47c13170883'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddr before the signer's account moves to real code.
evidence_level: source
checks:
- id: claimfn
  source: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  file: /Users/patrick/Documents/TRON/DIRTYPANTIES/smart-contracts/contracts/DirtyPantiesSeason0.sol
  line: 115
  has: function claimSeason0(uint256 _tokenId,bytes memory signature) external nonReentrant {
  says: claimSeason0 is the claim function
  for:
  - evidence-1
  - what
- id: rec
  source: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  file: /Users/patrick/Documents/TRON/DIRTYPANTIES/smart-contracts/contracts/DirtyPantiesSeason0.sol
  line: 57
  has: signer = digest.recover(signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  file: /Users/patrick/Documents/TRON/DIRTYPANTIES/smart-contracts/contracts/DirtyPantiesSeason0.sol
  line: 123
  has: require( recoverAddr == signerAddress && recoverAddr != address(0),"Bad Signer Address");
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  file: /Users/patrick/Documents/TRON/DIRTYPANTIES/smart-contracts/contracts/DirtyPantiesSeason0.sol
  lines:
  - 76
  - 79
  has: signerAddress = _signerAddress;
  says: setSignerAddr, onlyOwner, stores a new signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setreq
  source: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  file: /Users/patrick/Documents/TRON/DIRTYPANTIES/smart-contracts/contracts/DirtyPantiesSeason0.sol
  line: 77
  has: require(signerAddress != address(0),  "Na you can't change the signer");
  says: setSignerAddr requires the current signer to be non-zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  fn: owner()(address)
  is: '0xcfc9dcaae853b34cba91412ef355f47c13170883'
  says: owner() returns 0xcfc9dcaae853b34cba91412ef355f47c13170883
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xcfc9dcaae853b34cba91412ef355f47c13170883'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xcfc9dcaae853b34cba91412ef355f47c13170883'
  is: 31
  says: the owner has sent 31 transactions
  for:
  - action
  - justification
- id: signer
  call: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  fn: signerAddress()(address)
  is: '0xe425da24b4b5f6f6951bdda490d2fec594b58adb'
  says: signerAddress() returns 0xe425da24b4b5f6f6951bdda490d2fec594b58adb, a non-zero signer
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0xe425da24b4b5f6f6951bdda490d2fec594b58adb'
  is: empty
  says: the signer has no code yet
  for:
  - notes
- id: active
  call: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  fn: active()(bool)
  is: 'true'
  says: claims are active
  for:
  - what
- id: claimed
  call: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  fn: claimedPanties()(uint256)
  is: '77'
  says: 77 tokens have been claimed
  for:
  - what
- id: max
  call: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  fn: maxPanties()(uint256)
  is: '1000'
  says: the cap is 1,000
  for:
  - what
- id: name
  call: '0x2eddfb094f9a1acd98f2cd069bd6648a752735e7'
  fn: name()(string)
  is: DirtyPantiesSeason0
  says: name() returns DirtyPantiesSeason0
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
- who: r-2eddfb09, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: DirtyPantiesSeason0 claim checks one stored signer; owner can setSignerAddr.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4f13b469cb0bf0abfa3796a6e3b13d04c6084c58419696cec07c728afa435e02"
related: []
---

## What happens

Claiming a DirtyPantiesSeason0 NFT needs an ECDSA signature from one stored signer; at this block claims are open, 77 of 1,000 minted. If the signer's account takes real code, every claim fails; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [claimSeason0](https://etherscan.io/address/0x2eddfb094f9a1acd98f2cd069bd6648a752735e7#code) recovers the signature with ECDSA and requires it to equal the stored signerAddress.
- [setSignerAddr](https://etherscan.io/address/0x2eddfb094f9a1acd98f2cd069bd6648a752735e7#code) lets the owner store a new signer address.

## Reviewer notes

### Mechanism

claimSeason0 (line 115, nonReentrant) requires active (116), that the token does not exist (118), and claimedPanties+1 <= maxPanties (119-120). It calls submitConfirmation (54-58), which hashes the typehash, msg.sender and tokenId with the eth_sign prefix and recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover builtin, all gas forwarded). Line 123 requires the recovered address to equal signerAddress and be non-zero, then mints. setSignerAddr (76-79) is onlyOwner and requires the current signerAddress to be non-zero, which holds: signerAddress is 0xe425da24b4b5f6f6951bdda490d2fec594b58adb (an account with no code and nonce 0). owner() is 0xcfc9dcaae853b34cba91412ef355f47c13170883, an account with no code and nonce 31, so the owner can rotate the signer. At the block active() is true, claimedPanties 77, maxPanties 1000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 123 only compares the recovered address with signerAddress.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a mint path without a signature: the only call to _mint is in claimSeason0 (line 125); the owner has no mint function.
- Ruled out: a dead owner or an unset signer: owner and signerAddress are non-zero accounts without code at the block.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
