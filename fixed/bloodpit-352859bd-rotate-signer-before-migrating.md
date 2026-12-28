---
id: bloodpit-352859bd-rotate-signer-before-migrating
format: 2
title: Blood Pit stops resolving fights if its fate signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fate signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  name: BloodPit
  code: verified
  code_url: https://etherscan.io/address/0x352859bdabe5fb5809067013e9e56db5f4b32256#code
  copies: 1
  upgradeable: 'no'
  admin: '0x62c9b2cc27c0ab2aaa134def6645dce4ee9a0ad5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new key with setFateSigner before the oath server's signing account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  file: src/BloodPit.sol
  line: 65
  has: require(ECDSA.recover(digest, sig) == fateSigner, "bad signature");
  says: resolve accepts a fate only when the ECDSA-recovered address equals the stored fateSigner
  for:
  - evidence-1
  - justification
  - what
- id: outcome
  source: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  file: src/BloodPit.sol
  lines:
  - 68
  - 72
  has: nft.safeTransferFrom(address(this), s.keeper, tokenId);
  says: a signed fate burns the dweller or sends it back to its keeper
  for:
  - what
- id: server
  source: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  file: src/BloodPit.sol
  line: 17
  has: the oath server signs a Fate voucher
  says: the source says the fate voucher is signed by the project's oath server
  for:
  - action
  - what
- id: setter
  source: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  file: src/BloodPit.sol
  lines:
  - 87
  - 91
  has: function setFateSigner(address newSigner) external onlyOwner
  says: the owner replaces the fate signer on a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rescue
  source: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  file: src/BloodPit.sol
  lines:
  - 78
  - 83
  has: require(block.timestamp >= s.since + 7 days, "too soon");
  says: the owner can return a stake to its keeper 7 days after it was sworn, without a signature
  for:
  - evidence-2
- id: owner
  call: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  fn: owner()(address)
  is: '0x62c9b2cc27c0ab2aaa134def6645dce4ee9a0ad5'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eoa
  nonce: '0x62c9b2cc27c0ab2aaa134def6645dce4ee9a0ad5'
  min: 24
  says: the owner account has sent transactions; it is live
  for:
  - justification
- id: signer
  call: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  fn: fateSigner()(address)
  is: '0xf115d6a1e7f9bad991bb1f67649bdb1468472e69'
  says: the fate signer at the block
  for:
  - evidence-3
- id: signer-code
  code: '0xf115d6a1e7f9bad991bb1f67649bdb1468472e69'
  is: empty
  says: the fate signer has no code at the block
  for:
  - notes
- id: signer-then
  call: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  fn: fateSigner()(address)
  is: '0xf115d6a1e7f9bad991bb1f67649bdb1468472e69'
  at: 25300232
  says: the same signer was set just before the real resolve
  for:
  - evidence-3
- id: tx-resolve
  tx: '0x8c6a3cf44582731dd033db62c36948f786026c08321f6f512694a9dbd2009953'
  to: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  ok: true
  says: a direct resolve call succeeded
  for:
  - evidence-3
- id: held
  call: '0x27991368e6ade2aa02fe25e4c630b40e3811745f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  is: 4
  says: the contract holds 4 dwellers
  for:
  - evidence-2
  - whose
- id: nft-name
  call: '0x27991368e6ade2aa02fe25e4c630b40e3811745f'
  fn: name()(string)
  is: Dungeons and Dwellers
  says: the escrowed token is Dungeons and Dwellers
  for:
  - evidence-2
- id: nft
  call: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  fn: nft()(address)
  is: '0x27991368e6ade2aa02fe25e4c630b40e3811745f'
  says: the token this contract escrows
  for:
  - notes
- id: stake-449
  call: '0x352859bdabe5fb5809067013e9e56db5f4b32256'
  fn: stakes(uint256)(address,uint64)
  args:
  - 449
  is:
  - '0xaf29ab7418516cc3f22e609dc783d75864ab545a'
  - 1781203511
  says: an open stake whose keeper is a user
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-352859bd, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BloodPit resolves a staked NFT''s fate on one stored signer''s ECDSA signature; the live owner can
    replace the key and return any stake after 7 days without a signature. PQ-17, INFORMATIONAL. The refuter agreed:
    four stakes are open, and none can be lost by the signer''s migration.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolve requires the recovered signer to equal fateSigner; the live owner replaces it, or returns a stake after 7 days without a signature: PQ-17."
  claims: "7cff32361868e814f1b3f4b42d40f369562a0c4bb550563e5c4d980b00152d30"
related: []
---

## What happens

Blood Pit holds dwellers staked for oath fights and returns or burns each one when the stored fate signer signs the outcome with ECDSA. If that account takes real code, fates stop resolving until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [resolve](https://etherscan.io/address/0x352859bdabe5fb5809067013e9e56db5f4b32256#code) recovers the fate with ECDSA and compares it with the stored signer, which the owner replaces with setFateSigner.
- The contract holds 4 staked [Dungeons and Dwellers](https://etherscan.io/token/0x27991368e6ade2aa02fe25e4c630b40e3811745f) NFTs; the owner can return a stake to its keeper after 7 days.
- [A real resolve](https://etherscan.io/tx/0x8c6a3cf44582731dd033db62c36948f786026c08321f6f512694a9dbd2009953) returned a dweller on the current signer's signature.

## Reviewer notes

### Mechanism

resolve (src/BloodPit.sol, lines 57-74) rebuilds the EIP-712 Fate digest from the stake's keeper, token, outcome and expiry, refuses a used digest, and requires ECDSA.recover(digest, sig) to equal the stored fateSigner (line 65). On a match it burns the dweller or sends it back to its keeper. OpenZeppelin's ECDSA calls ecrecover with all remaining gas and reverts on an empty answer, so under EIP-8151 a fateSigner whose account has real code makes every resolve revert. setFateSigner (lines 87-91, onlyOwner) replaces the signer on a direct call. rescueStake (lines 78-85, onlyOwner) returns a stake to its keeper once 7 days have passed since it was sworn, without any signature. At block 26,438,999 the owner is an EOA with 24 transactions, the fate signer 0xf115d6a1e7f9bad991bb1f67649bdb1468472e69 is an EOA with no code, and four dwellers sit in escrow (stakes for tokens 449, 5721, 7020 and 276, all older than 7 days).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: resolve has none (line 65).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover as a plain Solidity call with all gas (ECDSA.sol line 190).
- Ruled out: a rechecked signature (rated): the keeper swears the oath before any fate is signed and acts on no voucher it cannot undo; the owner can already return any stake after 7 days without a signature, so a signer migrating takes nothing a keeper relies on.
- Ruled out: the path closed: the signer is set, the owner is a live EOA, and 4 stakes are open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
