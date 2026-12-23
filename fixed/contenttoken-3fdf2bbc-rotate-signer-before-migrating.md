---
id: contenttoken-3fdf2bbc-rotate-signer-before-migrating
format: 2
title: MediaReward minting stops if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  name: ContentToken
  code: verified
  code_url: https://etherscan.io/address/0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b#code
  copies: 3
  family: 33608f121631b695713c9a2c76fa8c66
  upgradeable: 'no'
  admin: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the relayer signer with setRelayerSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  file: contracts/ContentToken.sol
  line: 46
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: mintReward recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  file: contracts/ContentToken.sol
  line: 47
  has: require(recoveredSigner == relayerSigner, "Invalid server signature");
  says: the recovered address must equal the stored relayer signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  file: contracts/ContentToken.sol
  line: 51
  has: _mint(to, amount);
  says: a matching signature mints the reward
  for:
  - evidence-1
  - what
- id: oz-zero
  source: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature, which recover turns into a revert
  for:
  - what
- id: setter
  source: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  file: contracts/ContentToken.sol
  lines:
  - 29
  - 31
  has: function setRelayerSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the relayer signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  fn: owner()(address)
  is: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  fn: relayerSigner()(address)
  is: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  says: the stored relayer signer at the block, the same account as the owner
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer holds an EIP-7702 delegation, not real code, at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xce547b1090c004be2e5f45e0908eff01745f9d3d'
  is: 15
  says: the owner and signer account has sent transactions, so it is live
  for:
  - justification
- id: supply
  call: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: tokname
  call: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  fn: name()(string)
  is: MediaReward
  says: the token's name
  for:
  - what
- id: symbol
  call: '0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b'
  fn: symbol()(string)
  is: MDR
  says: the token's symbol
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
- who: r-3fdf2bbc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: ContentToken mintReward needs the stored relayer signer; owner can setRelayerSigner.
    Dormant. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "6216117ff7663c928db97615d8301c9928fbf4d78169566bd1dede7cbd4efefc"
related: []
---

## What happens

This MediaReward (MDR) token mints rewards only when ECDSA recovers its one stored relayer signer; no tokens have been minted at the block. If the signer's account moves to real code, minting stops; its EIP-7702 delegation today keeps working.

## Evidence

- [mintReward](https://etherscan.io/address/0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b#code) requires the recovered address to equal the stored relayer signer before it mints.
- [setRelayerSigner](https://etherscan.io/address/0x3fdf2bbc9579d737e699fc9aeb0adfa96f37eb9b#code) lets the owner replace the signer; the owner and the signer are the same account.

## Reviewer notes

### Mechanism

mintReward (ContentToken.sol lines 33-53) requires an unused fileHash, hashes (to, amount, fileHash, fileStats) as an eth-signed message, recovers the signer with OpenZeppelin ECDSA.recover (line 46) and requires it to equal the stored relayerSigner (line 47), then records the hash and mints. ECDSA.recover calls Solidity's ecrecover (ECDSA.sol line 190), which forwards all gas, and reverts when it returns address(0) (lines 191-192, 276-277), so under EIP-8151 a signer with real code is refused. setRelayerSigner (lines 29-31) is onlyOwner. At the block the owner and relayerSigner are both 0xce547b1090c004be2e5f45e0908eff01745f9d3d, an account with an EIP-7702 delegation and nonce 15; totalSupply is 0. The owner check uses msg.sender, so the owner can still rotate the signer after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: mintReward has none (lines 46-47).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a direct mint path: the contract exposes no other function that mints; ERC20 _mint is internal and is called only at line 51.
- Ruled out: path closed: the signer is set and non-zero, the owner is a live account (nonce 15) and there is no pause.
- Ruled out: a rated signature-rechecked issue: a signature is checked once when the reward is minted; nobody holds a signed reward the signer could void, as no tokens have been minted.
- Ruled out: copies of this code: the dossier lists none; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
