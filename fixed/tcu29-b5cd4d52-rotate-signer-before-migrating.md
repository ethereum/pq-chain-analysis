---
id: tcu29-b5cd4d52-rotate-signer-before-migrating
format: 2
title: Claims for assets locked on BSC stop if the relayer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The relayer's signature path stops only if its account takes real code, and the owner can replace
  the key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  name: TCu29
  code: verified
  code_url: https://etherscan.io/address/0xb5cd4d52279a1535b8262cf7acd64a13e6248e11#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f3c1705b5299175fa94638752840425f31ce506'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 55
impact: liveness
action: Replace the relayer key with setRelayer before that account takes real code, and keep the new key's account
  free of real code.
evidence_level: source
checks:
- id: claim-doc
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  line: 20
  has: the off-chain relayer signs EIP-712
  says: the token's comments say the relayer signs attestations for lock events on BSC
  for:
  - what
- id: claim-recover
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  line: 145
  has: address signer = ECDSA.recoverCalldata(digest, signature);
  says: the claim recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: claim-compare
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  line: 146
  has: if (signer != relayer) revert InvalidSignature();
  says: the recovered address must equal the stored relayer or the claim reverts
  for:
  - evidence-1
  - what
- id: claim-mint
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  line: 153
  has: _mint(user, amount);
  says: a claim mints the tokens to the user it names
  for:
  - what
- id: relayer-slot
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  line: 42
  has: address public relayer;
  says: the trusted key is a storage address
  for:
  - notes
- id: setter
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  lines:
  - 173
  - 178
  has: function setRelayer(address newRelayer) external onlyOwner
  says: the owner replaces the relayer key with setRelayer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-renounce
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  lines:
  - 204
  - 206
  has: 'revert("TCu29: renounce disabled");'
  says: the owner cannot renounce ownership, so a live owner keeps the rotation power
  for:
  - notes
- id: claim-open
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  line: 131
  has: external whenNotPaused
  says: claim is open unless the owner pauses the token
  for:
  - notes
- id: mint
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: src/TCu29.sol
  line: 73
  has: function mint(address to, uint256 amount) external onlyOwner whenNotPaused
  says: the owner can also mint directly, without the relayer
  for:
  - notes
- id: ecrecover
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the standard precompile call, made from Solidity with all gas
  for:
  - what
- id: oz-revert
  source: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 196
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns nothing is an error that recoverCalldata turns into a revert (line 277)
  for:
  - what
- id: paused
  call: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: relayer
  call: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  fn: relayer()(address)
  is: '0x5c07c552a2c61c47b129d3a7574b7d7534f0f7dd'
  says: the relayer key set at the block
  for:
  - evidence-3
- id: relayer-eoa
  code: '0x5c07c552a2c61c47b129d3a7574b7d7534f0f7dd'
  is: empty
  says: the relayer is an ordinary account, not a contract
  for:
  - evidence-3
- id: relayer-nonce
  nonce: '0x5c07c552a2c61c47b129d3a7574b7d7534f0f7dd'
  is: 0
  says: the relayer key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xb5cd4d52279a1535b8262cf7acd64a13e6248e11'
  fn: owner()(address)
  is: '0x5f3c1705b5299175fa94638752840425f31ce506'
  says: the owner that can call setRelayer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x5f3c1705b5299175fa94638752840425f31ce506'
  is: contract
  says: the owner is a contract, a Safe proxy
  for:
  - evidence-2
- id: owner-safe
  call: '0x5f3c1705b5299175fa94638752840425f31ce506'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner runs Safe 1.4.1
  for:
  - evidence-2
- id: owner-threshold
  call: '0x5f3c1705b5299175fa94638752840425f31ce506'
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe needs one signature to execute
  for:
  - evidence-2
- id: owner-owners
  call: '0x5f3c1705b5299175fa94638752840425f31ce506'
  fn: getOwners()(address[])
  is:
  - '0xb38d348975d8410cfeaa76b839fb6e2f69170f01'
  says: the Safe has one owner
  for:
  - evidence-2
- id: owner-key-live
  nonce: '0xb38d348975d8410cfeaa76b839fb6e2f69170f01'
  is: 24
  says: the Safe's single owner key has sent transactions, so the Safe can act
  for:
  - notes
- id: safe-nonce
  call: '0x5f3c1705b5299175fa94638752840425f31ce506'
  fn: nonce()(uint256)
  is: 19
  says: the Safe has executed 19 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: safe-mastercopy
  storage: '0x5f3c1705b5299175fa94638752840425f31ce506'
  slot: 0
  is: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  says: the owner proxy points at the Safe 1.4.1 singleton
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5cd4d52, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks unless the relayer''s account takes real code'' is false - 15
    real claim() transactions in blocks 25,099,447-25,100,334 carry gas limits only 879-1,015 above their gas used,
    and each claim''s cold relayer recovery costs 3,100 more under EIP-8151, so they run out of gas on activation
    with nobody migrating.; pattern: PQ-17 misses the PQ-18 sender-gas-limits break at this address (breaks-at-activation);
    a rated finding is missing.; severity: INFORMATIONAL is for notices  (the card was edited after this answer)'
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TCu29: a PQ-17 migration notice, kept. claim recovers the signature with ECDSA.recoverCalldata and
    requires it to equal the stored relayer 0x5c07c552…, an EOA with no code and nonce 0; setRelayer is onlyOwner,
    and the owner is a Safe 1.4.1 with one owner, threshold 1 and Safe nonce 19, whose key is a live EOA (nonce
    24). The claim path is open (not paused), though no Claimed event appears in the 2,000 blocks before the block,
    so the card does not claim it is in use. INFORMATIONAL, PQ-17, liveness. The refuter raised a separate issue:
    real claim() transactions ran with 879-1,015 gas to spare against a cold recovery that costs 3,100 more under
    EIP-8151. I agreed that is a break at activation, corrected the card''s justification so it no longer says nothing
    breaks at this address, and added a sender-gas-limits row for it rather than folding it into this notice.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: claim recovers with ECDSA.recoverCalldata and requires the stored relayer (claim-recover, claim-compare), the relayer 0x5c07c552 has no code and nonce 0, setRelayer is onlyOwner under a live Safe 1.4.1 with one owner and threshold 1, and the token is not paused. The card now says only that this signed path stops if the relayer's account takes real code; the tight claim gas limits are a separate sender-gas-limits issue, noted in ruled_out and rowed separately."
  claims: "ae2156a79b93b3b4dd91225c9ad4ba03476049fccb859749b9dfe0baa69686d5"
related: []
---

## What happens

Users claim tokens for assets locked on BSC when the stored relayer signs an attestation. The claim recovers the signer with ECDSA and rejects anyone but the relayer. If the relayer's account takes real code, claims fail until the owner replaces the key. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xb5cd4d52279a1535b8262cf7acd64a13e6248e11#code) recovers the claim signer with ECDSA and reverts unless it is the stored relayer.
- The [owner](https://etherscan.io/address/0x5f3c1705b5299175fa94638752840425f31ce506) is a Safe 1.4.1 with one owner and threshold 1 that has executed 19 transactions and can call setRelayer.
- The [relayer](https://etherscan.io/address/0x5c07c552a2c61c47b129d3a7574b7d7534f0f7dd) is an account with no code, and the token is not paused.

## Reviewer notes

### Mechanism

claim (src/TCu29.sol lines 131-156) checks the per-user nonce, builds the EIP-712 digest and calls ECDSA.recoverCalldata (line 145), then reverts unless the recovered address equals the stored relayer (line 146) and mints to user (line 153). relayer is a storage address (line 42), set in the constructor and replaced only by setRelayer (lines 173-178, onlyOwner). OpenZeppelin's recoverCalldata calls the ecrecover precompile from Solidity with all gas (ECDSA.sol line 190); when the precompile returns nothing, _recover returns (address(0), InvalidSignature) (lines 191-193) and recoverCalldata reverts ECDSAInvalidSignature (line 277). EIP-8151 returns nothing from ecrecover for a recovered account with real code, so a relayer whose account takes real code can no longer pass line 146; the owner can install a new key. No ERC-1271 path exists. At block 26,438,999: relayer 0x5c07c552a2c61c47b129d3a7574b7d7534f0f7dd (no code, nonce 0), owner 0x5f3c1705b5299175fa94638752840425f31ce506 (Safe 1.4.1, one owner, threshold 1, Safe nonce 19), paused() false, renounceOwnership reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the relayer: claim calls ECDSA.recoverCalldata and compares the result with relayer; nothing calls isValidSignature.
- Ruled out: a relayer that is a contract or unset: relayer() is 0x5c07c552a2c61c47b129d3a7574b7d7534f0f7dd at the block and its code is empty; it has never sent a transaction, so its key is presumed live.
- Ruled out: the claim paused or closed: paused() is false at the block, and the owner cannot renounce ownership (renounceOwnership reverts); the owner is a live Safe with threshold 1 and Safe nonce 19 that can call setRelayer.
- Ruled out: a fixed gas amount: OpenZeppelin's ECDSA calls ecrecover from Solidity with all gas, so nothing fails for everyone on activation day, and the dossier lists no replay for this address.
- Ruled out: the owner's direct mint as a substitute for the relayer's claims: mint is onlyOwner and the owner is a different address from the relayer, so it does not restore claims signed by the relayer.
- Ruled out: a claim path closed by pause for good: the owner can unpause, so the path stays open while the owner is live.
- Ruled out: a sender-gas-limit break at activation: claim transactions in 2024 ran with 879-1,015 gas to spare against a cold recovery that costs 3,100 more under EIP-8151, but that is the separate sender-gas-limits issue of this address, filed as its own row, not this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
