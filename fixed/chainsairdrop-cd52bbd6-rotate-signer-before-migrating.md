---
id: chainsairdrop-cd52bbd6-rotate-signer-before-migrating
format: 2
title: Chains airdrop claims stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the system key moves to real code; the owner can then set a new system address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  name: ChainsAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Set a new system address with setSystemAddress before moving the current signing key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  file: contracts/ChainsAirdrop.sol
  line: 112
  has: return signedHash.recover(signature) == systemAddress;
  says: the signature is recovered with ECDSA and must equal the stored system address
  for:
  - evidence-1
  - justification
  - what
- id: mintpath
  source: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  file: contracts/ChainsAirdrop.sol
  line: 60
  has: require(isValidSignature(keccak256(abi.encodePacked(msg.sender, _ownerCount)), _signature), "Invalid signature");
  says: mint requires the system signature over the caller and its snapshot count
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  file: contracts/ChainsAirdrop.sol
  lines:
  - 118
  - 120
  has: function setSystemAddress(address _systemAddress) external onlyOwner {
  says: the owner can replace the system address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  fn: owner()(address)
  is: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
  says: the owner is set, not zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
  min: 73
  says: the owner account has sent transactions
  for:
  - notes
- id: enabled
  call: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  fn: mintEnabled()(bool)
  is: 'true'
  says: minting is enabled at the block
  for:
  - what
- id: sys
  call: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  fn: systemAddress()(address)
  is: '0xc7c90983ca76b2e53472987ce10ca166575e9414'
  says: the system address is set
  for:
  - action
  - what
- id: syscode
  code: '0xc7c90983ca76b2e53472987ce10ca166575e9414'
  is: empty
  says: the system key's account has no code at the block
  for:
  - notes
- id: claimtx
  tx: '0xc9baba02d6a3791adc86b309c2fcbe882d66244ecdd4f719e65345f4e7687d5f'
  to: '0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b'
  ok: true
  says: a mint call to this contract succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-cd52bbd6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; ChainsAirdrop mints only when ECDSA recovers the stored systemAddress,
    owner setSystemAddress. Live: mintEnabled, no cap or window. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers and compares systemAddress, owner setSystemAddress; state stated: mintEnabled true (live)"
  claims: "c01ed0fce3915bdf26da1969f09a320be4c4672bef4617986095ad72691c615f"
related: []
---

## What happens

This airdrop mints Chains tokens to a snapshot holder only with a server signature that recovers to the stored system address; minting is enabled at this block. If that key's account takes real code, every claim fails until the owner sets a new address; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b#code) recovers the signature with ECDSA and compares it with the stored system address; mint requires it.
- [setSystemAddress](https://etherscan.io/address/0xcd52bbd66d25cd64e41e7342f4f5a596b73a242b#code) lets the owner replace the system address.
- [A claim](https://etherscan.io/tx/0xc9baba02d6a3791adc86b309c2fcbe882d66244ecdd4f719e65345f4e7687d5f) minted through the signed path.

## Reviewer notes

### Mechanism

mint (ChainsAirdrop.sol lines 54-77) requires mintEnabled, marks the caller as minted, and requires isValidSignature over keccak256(msg.sender, _ownerCount). isValidSignature (lines 109-113) requires a non-zero systemAddress, takes the eth-signed hash and compares ECDSA.recover with systemAddress; there is no ERC-1271 branch. The private mint helpers (lines 79-107) are the only callers of _mint, so there is no claim path without the signature. setSystemAddress (lines 118-120) is onlyOwner; owner() is 0x6f6dbd73df7470e8166e84c3e91a88150918eec8, an account without code that has sent transactions. At the block mintEnabled is true and systemAddress is 0xc7c90983ca76b2e53472987ce10ca166575e9414, an account without code and nonce 0 (an off-chain server key).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the system key: isValidSignature has none (lines 109-113).
- Ruled out: a direct mint by the owner or anyone without a signature: _mint is reached only from mint (lines 54-107).
- Ruled out: a closed path: mintEnabled() is true and systemAddress is set at the block, and the owner is a live account.
- Ruled out: a rated issue: no gas amount is fixed in the code and no signature held by another party is rechecked later; the signature is checked once at claim time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
