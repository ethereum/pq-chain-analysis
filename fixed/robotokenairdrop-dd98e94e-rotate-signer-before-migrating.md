---
id: robotokenairdrop-dd98e94e-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if the trusted signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  name: RoboTokenAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d#code
  copies: 3
  family: efe90b292312d8d827a9d5a657d205c3
  upgradeable: 'no'
  admin: '0x53e25a0123da7c5ed4fb8874c891211da1186181'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with updateTrustedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  file: src/RoboTokenAirdrop.sol
  line: 89
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: claim recovers the signer of the claim with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - justification
  - what
- id: compare
  source: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  file: src/RoboTokenAirdrop.sol
  line: 91
  has: if (recoveredSigner != trustedSigner) revert InvalidSignature();
  says: claim reverts unless the recovered address is the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  fn: trustedSigner()(address)
  is: '0x10f0ccfdcf78a4cbbe7580e0427c23b7c8abcf19'
  says: the stored trusted signer is 0x10f0ccfdcf78a4cbbe7580e0427c23b7c8abcf19
  for:
  - what
- id: signer-code
  code: '0x10f0ccfdcf78a4cbbe7580e0427c23b7c8abcf19'
  is: empty
  says: the trusted signer's account has no code
  for:
  - what
- id: rotate-src
  source: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  file: src/RoboTokenAirdrop.sol
  lines:
  - 132
  - 137
  has: function updateTrustedSigner(address newSigner) external onlyOwner {
  says: updateTrustedSigner is owner-only and stores a new trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-ok
  call: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  data: '0x7530625f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x53e25a0123da7c5ed4fb8874c891211da1186181'
  is: 0x
  says: updateTrustedSigner(0x…dead) called from the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-others
  call: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  data: '0x7530625f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: updateTrustedSigner called from another address reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  fn: owner()(address)
  is: '0x53e25a0123da7c5ed4fb8874c891211da1186181'
  says: the owner is 0x53e25a0123da7c5ed4fb8874c891211da1186181
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x53e25a0123da7c5ed4fb8874c891211da1186181'
  is: 26
  says: the owner account has sent 26 transactions
  for:
  - what
- id: token
  call: '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  fn: token()(address)
  is: '0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e'
  says: the airdrop's token is 0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e
  for:
  - what
- id: robo
  call: '0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e'
  fn: symbol()(string)
  is: ROBO
  says: the token's symbol is ROBO
  for:
  - what
- id: robo-bal
  call: '0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  is: 0
  says: the airdrop holds 0 ROBO
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d'
  is: 0
  says: the airdrop's ETH balance is 0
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
- who: r-dd98e94e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (past claims not established): RoboTokenAirdrop claims need the stored
    trustedSigner; the live owner can updateTrustedSigner; empty (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "a364a6d36636f9b0f9ca776cd188401f124e4de9e6ab593e49efa6cfe101ac41"
related: []
---

## What happens

This airdrop pays a claim only when one stored trusted signer has signed it with ECDSA; if that account takes real code, every claim fails. An EIP-7702 delegation keeps working. Its owner can replace the signer. It holds no ROBO tokens and no ETH at the block.

## Evidence

- [claim](https://etherscan.io/address/0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d#code) recovers the signer with ECDSA and reverts unless it equals the stored trustedSigner.
- [updateTrustedSigner](https://etherscan.io/address/0xdd98e94e69fa46ea4ed70c357f9d3fce7a17aa9d#code) replaces the signer when the owner 0x53e25a0123da7c5ed4fb8874c891211da1186181 calls it, and reverts for anyone else.

## Reviewer notes

### Mechanism

claim (RoboTokenAirdrop.sol lines 69-101) is called by the claimant; it checks a non-zero recipient and hasClaimed, builds a hash of the caller, hashedAddress, amount, recipient and chain id, turns it into an eth_sign hash and recovers the signer with OpenZeppelin ECDSA.recover (line 89), which calls the ecrecover precompile (ECDSA.sol line 190) and reverts on a zero result. Line 91 reverts with InvalidSignature unless the recovered address equals trustedSigner (storage, 0x10f0ccfdcf78a4cbbe7580e0427c23b7c8abcf19 at the block, an account with no code and nonce 0). Then a Merkle proof against the immutable root is checked and the token (ROBO, 0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e) is transferred. The guards on the path are nonReentrant, the recipient check, hasClaimed, the signature and the proof; there is no pause or deadline. updateTrustedSigner (lines 132-137) is onlyOwner and writes any non-zero address; an eth_call from the owner 0x53e25a0123da7c5ed4fb8874c891211da1186181 (no code, nonce 26) succeeds at the block, and one from another address reverts with OwnableUnauthorizedAccount. The owner can also take out the token (withdrawRemainingTokens, lines 143-148) or any ERC-20 (emergencyWithdraw, lines 155-164), so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: claim compares the ECDSA result with trustedSigner directly (line 91) and never calls the signer.
- Ruled out: Fixed gas: ECDSA.recover uses the ecrecover builtin, which forwards all gas, so nothing breaks under EIP-8151 without a migration.
- Ruled out: Funds locked: the owner can withdraw the token and any ERC-20 without the signer (lines 143-164).
- Ruled out: A direct path for claimants: none; claim always needs the signer's signature (line 91).
- Ruled out: Other copies of this code (2 more addresses in the study's family) are not judged here.

### Questions

- Has anyone claimed from this airdrop, and is it still meant to run? The study shows no call in the 90 days to the block, and the token balance is 0.
- Does it hold any ERC-20 other than ROBO? Only ROBO and ETH were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
