---
id: airdrop-7db5511f-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can rotate the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7db5511f4f8e7cef497569d48b00b210624f6257'
  name: AirDrop
  code: verified
  code_url: https://etherscan.io/address/0xcace336c465e4b70e1352a330a5bda39c033b87f#code
  proxy_of: '0xcace336c465e4b70e1352a330a5bda39c033b87f'
  copies: 2
  family: 88c6fc4fe56f621c930885d26f625b0a
  upgradeable: 'yes'
  admin: '0x2d248a022204d3ca163ec8abe89ee79f5a12a425'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSinger before the signer's account takes real code.
evidence_level: source
checks:
- id: signer
  call: '0x7db5511f4f8e7cef497569d48b00b210624f6257'
  fn: getSinger()(address)
  is: '0x2aa490f3a261653ca27e2039d215f094ee3999ac'
  says: getSinger returns the stored signer account at the block
  for:
  - what
- id: owner
  call: '0x7db5511f4f8e7cef497569d48b00b210624f6257'
  fn: owner()(address)
  is: '0x2d248a022204d3ca163ec8abe89ee79f5a12a425'
  says: the owner that can call setSinger at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xcace336c465e4b70e1352a330a5bda39c033b87f'
  file: AirDrop.sol
  line: 1983
  has: 'require(_singer == orderSigHash.recover(_orderInfo.adminSignature), "ERROR: invalid admin signature");'
  says: claim requires the order signature to recover to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xcace336c465e4b70e1352a330a5bda39c033b87f'
  file: AirDrop.sol
  line: 1767
  has: address signer = ecrecover(hash, v, r, s);
  says: the order signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: empty-recovery
  source: '0xcace336c465e4b70e1352a330a5bda39c033b87f'
  file: AirDrop.sol
  lines:
  - 1768
  - 1770
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is rejected as an invalid signature
  for:
  - evidence-3
  - what
- id: claim
  source: '0xcace336c465e4b70e1352a330a5bda39c033b87f'
  file: AirDrop.sol
  line: 2023
  has: function claim(ClaimInfo memory orderInfo) external nonReentrant whenNotPaused {
  says: claim uses the signed order and is gated by the pause flag
  for:
  - evidence-3
  - what
- id: rotate
  source: '0xcace336c465e4b70e1352a330a5bda39c033b87f'
  file: AirDrop.sol
  lines:
  - 1938
  - 1940
  has: function setSinger(address __singer) external onlyOwner {
  says: setSinger replaces the stored signer and is onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xcace336c465e4b70e1352a330a5bda39c033b87f'
  file: AirDrop.sol
  line: 516
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x2aa490f3a261653ca27e2039d215f094ee3999ac'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: pause-slot
  storage: '0x7db5511f4f8e7cef497569d48b00b210624f6257'
  slot: 251
  is: '0x0000000000000000000000002aa490f3a261653ca27e2039d215f094ee3999ac'
  says: slot 251 packs the signer with the pause flag false
  for:
  - evidence-3
  - what
- id: claim-reverts
  call: '0x7db5511f4f8e7cef497569d48b00b210624f6257'
  data: '0xf8a16b2c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a claim with an all-zero signature reverts in ECDSA recovery, not on the pause flag
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x2d248a022204d3ca163ec8abe89ee79f5a12a425'
  is: contract
  says: the owner is a contract at the block
  for:
  - evidence-2
- id: owner-safe
  call: '0x2d248a022204d3ca163ec8abe89ee79f5a12a425'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner Safe has threshold 1 at the block
  for:
  - evidence-2
- id: owner-owners
  call: '0x2d248a022204d3ca163ec8abe89ee79f5a12a425'
  fn: getOwners()(address[])
  is:
  - '0x1905e01739B6e9926bcBbD74Fed3B644DD9A4Cec'
  says: the owner Safe has one listed owner at the block
  for:
  - evidence-2
- id: owner-version
  call: '0x2d248a022204d3ca163ec8abe89ee79f5a12a425'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner contract answers as Safe 1.3.0 at the block
  for:
  - evidence-2
- id: proxy-impl
  storage: '0x7db5511f4f8e7cef497569d48b00b210624f6257'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cace336c465e4b70e1352a330a5bda39c033b87f'
  says: the proxy delegates to the AirDrop implementation at the block
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7db5511f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the proxy 0x7db5511f4f8e7cef497569d48b00b210624f6257 runs AirDrop, whose
    claim requires ECDSA.recover == stored signer (AirDrop.sol 1983, 1767); setSinger is onlyOwner and the owner
    is a 1-of-1 Safe 1.3.0 at 0x2d248a...a425 that can call it. The signer 0x2aa490...99ac has no code and the pause
    flag is false at the block, so the signed path is live. An empty or invalid recovery reverts ''ECDSA: invalid
    signature''; an EIP-7702 delegation keeps working. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: claim requires _singer == adminSignature recovery via ecrecover (AirDrop.sol:1983, 1767), signer has no code, setSinger onlyOwner (1938) with a 1-of-1 Safe owner; pause flag false."
  claims: "a0b30f58e882a727e9ae8e2a21e5680b4026b66f633b72bfa6e15f804b0959c8"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: claim requires _singer == adminSignature recovery via ecrecover (AirDrop.sol:1983, 1767), signer has no code, setSinger onlyOwner (1938) with a 1-of-1 Safe owner; pause flag false."
  claims: "a0b30f58e882a727e9ae8e2a21e5680b4026b66f633b72bfa6e15f804b0959c8"
related: []
---

## What happens

Users claim airdrop tokens or ETH with an order signed by the stored signer, checked with ECDSA. The signer holds no code and claims are not paused at the block. If the signer takes real code without rotating, claims revert until the owner sets a new signer; an EIP-7702 delegation still works.

## Evidence

- The [verified implementation source](https://etherscan.io/address/0xcace336c465e4b70e1352a330a5bda39c033b87f#code) recovers the order signature with ECDSA and requires the stored signer.
- `setSinger` replaces the signer and only the owner can call it; the [owner](https://etherscan.io/address/0x2D248A022204d3Ca163Ec8aBE89EE79F5a12a425) is a 1-of-1 Safe at the block.
- A [claim](https://etherscan.io/address/0xcace336c465e4b70e1352a330a5bda39c033b87f#code) with an invalid signature reverts in ECDSA recovery, not on the pause flag, so the claim path is live at the block.

## Reviewer notes

### Mechanism

claim (AirDrop.sol line 2023) calls _checkOrder (lines 1979-1990), which hashes the order fields with chainid, eth-signs the hash (line 1981) and requires ECDSAUpgradeable.recover of adminSignature to equal the stored _singer (line 1983). recover calls tryRecover (line 1752), which calls ecrecover (line 1767) and reverts on address(0) (lines 1768-1770 and 1655). _singer is written in initialize (line 1932) and by setSinger (lines 1938-1940), which is onlyOwner (lines 500-503, 515-517); _authorizeUpgrade is onlyOwner too (line 1925). At block 26,438,999 getSinger() returns 0x2aa490f3a261653ca27e2039d215f094ee3999ac with no code, owner() returns 0x2d248a022204d3ca163ec8abe89ee79f5a12a425 (Safe 1.3.0, threshold 1, one owner), and storage slot 251 packs the signer with the pause flag false; a claim with an all-zero 65-byte signature reverts "ECDSA: invalid signature", not "Pausable: paused".

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Fixed gas (PQ-14): ecrecover is the Solidity builtin called from ECDSAUpgradeable.tryRecover (line 1767) with no stipend in the source or runtime code, so it forwards all gas; the dossier has no transaction replay or gas-limit failure (scan and use are empty), so no PQ-18 either.
- Ruled out: PQ-15: the admin signature is checked in the same claim call that uses it, not a signature another party already acted on; the recovered address is compared with the stored signer.
- Ruled out: ERC-1271: the source never calls isValidSignature; it compares the ECDSA recovery directly with _singer, so a signer with code has no other path.
- Ruled out: PQ-16 and PQ-19: the recovered address is the stored signer, not the caller or the order's userAddress, and a user has no direct-call path to claim without the signer.
- Ruled out: The implementation 0xcace336c465e4b70e1352a330a5bda39c033b87f is not used on its own; its proxy runs it: 0x7db5511f4f8e7cef497569d48b00b210624f6257. The proxy's EIP-1967 implementation slot is already set, so initProxy cannot run again.
- Ruled out: The pause flag is false at the block (slot 251 and the dummy claim call); the breaker can still pause later and the owner can replace the signer, so the claim path is live rather than closed for good.
- Ruled out: Other addresses in the row's code family are not examined here; this card covers this proxy's own state at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
