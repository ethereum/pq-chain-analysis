---
id: destinations-b20700ba-fixed-signer
format: 2
title: Destinations allowlist mint stops if a signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  name: Destinations
  label: 'deployed by The Everyones: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xb20700ba8001e94948cfc21fa024eb6eb65ec45c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Reopen any sale as the public mint, which needs no signature, if an allowlist signer key moves to real code.
evidence_level: source
checks:
- id: const1
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  line: 33
  has: address public constant PHASE_1_SIGNER = 0x7E3734637DCB3a1Ae4019f46db57B33a3d96b096;
  says: the phase 1 signer is a constant
  for:
  - evidence-1
  - justification
  - what
- id: const2
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  line: 34
  has: address public constant PHASE_2_SIGNER = 0x4BBFB4B577dad0eAF72B44E869Aa09c34CF3E6aF;
  says: the phase 2 signer is a constant
  for:
  - evidence-1
  - justification
  - what
- id: rec1
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  lines:
  - 88
  - 103
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the allowlist checks recover the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  line: 97
  has: return recoverSigner(ethSignedMessageHash, signature) == PHASE_2_SIGNER;
  says: the recovered address must equal the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: mint1
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  line: 196
  has: require(isAllowlistedPhase1(msg.sender, signature)
  says: the phase 1 allowlist mint requires the signature
  for:
  - what
- id: mint2
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  line: 200
  has: require(isAllowlistedPhase2(msg.sender, signature)
  says: the phase 2 allowlist mint requires the signature
  for:
  - what
- id: public
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  lines:
  - 175
  - 181
  has: require(phase == 3 && block.timestamp >= saleStartTime
  says: the public mint in phase 3 needs no signature
  for:
  - action
- id: setphase
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  line: 143
  has: function setPhase(uint256 _phase) public onlyOwner {
  says: the owner sets the phase
  for:
  - action
  - what
- id: setmax
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: Destinations.sol
  line: 253
  has: function setMaxSupply(uint256 _newMaxSupply) public onlyOwner {
  says: the owner can raise the supply cap
  for:
  - what
- id: owner
  call: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  fn: owner()(address)
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: the owner at the block
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  min: 1
  says: the owner key has sent transactions
  for:
  - action
- id: phase
  call: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  fn: phase()(uint256)
  is: '2'
  says: the contract is in phase 2
  for:
  - what
- id: minted
  call: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  fn: totalMinted()(uint256)
  is: '100'
  says: 100 tokens are minted
  for:
  - what
- id: max
  call: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  fn: maxSupply()(uint256)
  is: '100'
  says: the supply cap is 100, so the sale is sold out
  for:
  - what
- id: s1code
  code: '0x7e3734637dcb3a1ae4019f46db57b33a3d96b096'
  is: empty
  says: the phase 1 signer has no code
  for:
  - notes
- id: s2code
  code: '0x4bbfb4b577dad0eaf72b44e869aa09c34cf3e6af'
  is: empty
  says: the phase 2 signer has no code
  for:
  - notes
- id: who-sends
  source: '0xb20700ba8001e94948cfc21fa024eb6eb65ec45c'
  file: 'Destinations.sol'
  line: 209
  has: '_mint(msg.sender, numberOfNfts);'
  says: 'allowlistMintNFT gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-b20700ba, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Destinations (verified): the allowlist mint checks two signer constants (PHASE_1_SIGNER, PHASE_2_SIGNER;
    lines 91, 97) with plain ecrecover, no setter, no ERC-1271 path; the public mint needs no signature. Re-rated
    from MEDIUM to INFORMATIONAL PQ-17. Sold out (100 of 100) at the block; the live owner can raise the cap and
    reopen. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allowlist mints (Destinations.sol:196,200) require ecrecover to equal constants PHASE_1/2_SIGNER (33-34); no setter or ERC-1271; node confirms phase 2, 100/100"
  claims: "68402609f7e803033edac71a52c4c7495eb7a4ceec4876d8413bb26cf162594e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "81669f60922d720acdf4dfb27286d0799e310f08f5623d882fce8d1f4f1a2dd9"
related: []
---

## What happens

The Destinations allowlist mint accepts a buyer only with an ECDSA signature from two signers fixed in the code. If a signer's account takes real code its signature stops counting. The sale is sold out in phase 2; the owner can raise the cap and change phase. Minters can't make the key vouch.

## Evidence

- [Destinations](https://etherscan.io/address/0xb20700ba8001e94948cfc21fa024eb6eb65ec45c#code) compares the recovered signer with the constants PHASE_1_SIGNER and PHASE_2_SIGNER.

## Reviewer notes

### Mechanism

allowlistMintNFT (Destinations.sol 188-213) requires isAllowlistedPhase1 or isAllowlistedPhase2 for msg.sender. Both (88-98) recover an eth_sign signature over keccak(user) with ecrecover (100-103) and compare it with the constants PHASE_1_SIGNER and PHASE_2_SIGNER (33-34). No function can change a constant and the contract is not upgradeable. mintNFT (175-183) is a public mint in phase 3 with no signature; setPhase and setMaxSupply are onlyOwner, and the owner is an account with no code that has sent 872 transactions. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the comparison is a plain equality (lines 91, 97).
- Ruled out: a setter for the signers: both are declared constant (lines 33-34).
- Ruled out: locked funds: the contract holds no ETH and withdraw is owner-only by a direct call (lines 308-316).
- Ruled out: a signer that already has code: both signer addresses have empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
