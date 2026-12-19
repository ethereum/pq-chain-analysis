---
id: mov3-m2-20f72fa3-rotate-signer-before-migrating
format: 2
title: MOV3 M2 whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the whitelist signer moves its account to real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  name: MOV3_M2
  code: verified
  code_url: https://etherscan.io/address/0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb457dd3e6d006289c24d086f7d683d25ca30138d'
value:
  usd: 722
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new whitelist signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: wl
  source: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  file: MOV3_M2.sol
  line: 97
  has: require(verifySignature(abi.encodePacked(msg.sender), signature, signer), "Invalid signature provided");
  says: whitelistMint mints only when the signature over the buyer's address recovers to the stored signer
  for:
  - evidence-1
  - what
- id: verify
  source: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  file: MOV3_M2.sol
  line: 117
  has: return (keccak256(data).toEthSignedMessageHash().recover(signature) == _signer);
  says: the check is an ECDSA recovery compared with the signer, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: setsigner
  source: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  file: MOV3_M2.sol
  lines:
  - 143
  - 145
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  slot: '0xb'
  is: '0x0000000000000000000000001d8b3d24c46a8f32c72d251529cfd138f8c6fd7a'
  says: the stored signer at the block is 0x1d8b...fd7a
  for:
  - justification
  - what
- id: signer-code
  code: '0x1d8b3d24c46a8f32c72d251529cfd138f8c6fd7a'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: owner
  call: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  fn: owner()(address)
  is: '0xb457dd3e6d006289c24d086f7d683d25ca30138d'
  says: the owner that can call setSigner
  for:
  - action
  - justification
- id: owner-code
  nonce: '0xb457dd3e6d006289c24d086f7d683d25ca30138d'
  is: 41
  says: the owner is a live account that has sent 41 transactions
  for:
  - action
- id: state
  call: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  fn: currentSaleState()(uint8)
  is: 4
  says: the sale is in its PUBLIC phase at the block
  for:
  - what
- id: public
  source: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  file: MOV3_M2.sol
  lines:
  - 79
  - 88
  has: function publicMint() external payable mintChecks() {
  says: publicMint mints without a signature unless the phase is WHITELIST
  for:
  - what
- id: withdraw
  source: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  file: MOV3_M2.sol
  lines:
  - 151
  - 157
  has: function withdraw(address to) external onlyOwner {
  says: only the owner withdraws the sale's ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  is: 400000000000000000
  says: the contract holds 0.4 ETH of mint proceeds
  for:
  - whose
- id: tx
  tx: '0xda59b166736ad1e08464f736ea3dbd9cd298577f8ba16de5662538115b56d11f'
  to: '0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc'
  ok: true
  says: a whitelistMint call (selector 0x37bc4c0b) to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20f72fa3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MOV3_M2 (verified NFT): whitelistMint needs an ECDSA signature recovering the stored signer (no
    ERC-1271), and the owner (no code, nonce 41) can replace it with setSigner. A signer that takes real code stops
    whitelist mints until then: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness.
    The sale is in its public phase, where publicMint needs no signature, and far below its cap; the 0.4 ETH is
    withdrawable by the owner only (operator). The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint compares an ECDSA recovery with stored signer (MOV3_M2.sol:97,117); owner-only setSigner (143-145) by live EOA owner; sale state 4 and 39 minted, path open"
  claims: "6aa702e92b3028029259c79245b81a8ccbd56f4a01b5261cc86a78353403bc12"
related: []
---

## What happens

Whitelist mints need an ECDSA signature from one stored signer key, which the owner can replace. If that signer's account takes real code, whitelist signatures fail; an EIP-7702 delegation still works. The sale is now in its public phase, where anyone can mint with no signature.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x20f72fa33a2b87ebc2461c2df4624bf6edc14abc#code) requires a signature that recovers to the stored signer; setSigner (owner only) replaces it.
- A [whitelist mint](https://etherscan.io/tx/0xda59b166736ad1e08464f736ea3dbd9cd298577f8ba16de5662538115b56d11f) that the signer's key approved succeeded.

## Reviewer notes

### Mechanism

whitelistMint (MOV3_M2.sol, lines 90-101) requires verifySignature(abi.encodePacked(msg.sender), signature, signer); verifySignature (line 117) recovers the signer of the eth-signed hash with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 169) and compares it with the stored `signer` (storage slot 11, set to 0x1d8b...fd7a at line 54). setSigner (lines 143-145) is onlyOwner; the owner at the block is the EOA 0xb457...138d (nonce 41). The signer is an EOA with no code and nonce 0. currentSaleState is 4 (PUBLIC): mintChecks lets both publicMint and whitelistMint run, and publicMint takes the same 0.2 ETH with no signature. The owner can return the sale to WHITELIST (setSaleState, line 139), where only whitelistMint mints. The contract holds 0.4 ETH of mint proceeds that only the owner can withdraw (lines 151-157); no signature is involved in withdrawing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature only compares the ECDSA result (line 117).
- Ruled out: a break with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: a closed path: the owner is a live EOA (nonce 41) and the sale is open (state 4), so whitelistMint still runs and the owner can switch phases.
- Ruled out: PQ-19: no direct call by the signer itself authorizes a whitelist mint; buyers can use publicMint only while the owner keeps the public phase.
- Ruled out: copies: the family has this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
