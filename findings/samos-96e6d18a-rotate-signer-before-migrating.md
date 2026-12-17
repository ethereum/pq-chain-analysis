---
id: samos-96e6d18a-rotate-signer-before-migrating
format: 2
title: Samos whitelist mint fails if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  name: Samos
  code: verified
  code_url: https://etherscan.io/address/0x96e6d18a6fb5a5331b09906512cbf9a16232a44a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1201a0e9b154050ed70f20bac69c70d4bf9c24ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  file: contracts/Samos.sol
  lines:
  - 285
  - 286
  has: return signer == hash.recover(_signature);
  says: the signature is recovered with ECDSA and compared with the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  file: contracts/Samos.sol
  lines:
  - 82
  - 93
  has: signerAddress
  says: whitelistMint requires a signature by the stored signerAddress unless the bypass is on
  for:
  - evidence-1
  - what
- id: state
  call: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  fn: mintState()(uint8)
  is: '2'
  says: the sale is in PUBLIC_MINT at the block, so the whitelist mint is closed
  for:
  - what
- id: setstate
  source: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  file: contracts/Samos.sol
  lines:
  - 206
  - 207
  has: function updateState(State _state) external onlyOwner
  says: the owner can set the mint state back to the whitelist phase
  for:
  - what
- id: rotate
  source: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  file: contracts/Samos.sol
  lines:
  - 235
  - 237
  has: function updateSignerAddress(address newSignerAddr) external onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bypass
  source: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  file: contracts/Samos.sol
  lines:
  - 241
  - 242
  has: function updateBypassSignatureChecking(bool _status) external onlyOwner
  says: the owner can turn off the signature check
  for:
  - evidence-2
  - what
- id: owner
  call: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  fn: owner()(address)
  is: '0x1201a0e9b154050ed70f20bac69c70d4bf9c24ca'
  says: the owner that can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x1201a0e9b154050ed70f20bac69c70d4bf9c24ca'
  is: 10
  says: the owner account has sent transactions, so it is live
  for:
  - justification
- id: signer
  call: '0x96e6d18a6fb5a5331b09906512cbf9a16232a44a'
  fn: signerAddress()(address)
  is: '0x08c494eda347f718c4251f8d1064bc09b7a4c199'
  says: the stored signer key at the block
  for:
  - justification
- id: signercode
  code: '0x08c494eda347f718c4251f8d1064bc09b7a4c199'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-96e6d18a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: Samos whitelist mint accepts only a plain ECDSA signature from one stored
    signer (no ERC-1271); the owner can replace it with updateSignerAddress or turn the check off. Public phase
    at the block (whitelist closed); the owner can reopen it. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSignedBySigner (Samos.sol:278-287) checks one stored signer; onlyOwner updateSignerAddress/updateState exist; owner live (nonce 10); mintState 2 read at block"
  claims: "bc4853cd238c3dbc4c7f0bca4f1b03847fccdb02aa887bdf6dc3c3e9394eac0c"
related: []
---

## What happens

Samos's whitelist mint needs an ECDSA signature from one stored signer key. At the block the sale is in its public phase, so that mint is closed until the owner reopens it. If the signer's account takes real code, its signatures stop matching; the owner can replace the key or switch the check off.

## Evidence

- [isSignedBySigner](https://etherscan.io/address/0x96e6d18a6fb5a5331b09906512cbf9a16232a44a#code) recovers the signature with ECDSA and compares it with the stored signerAddress.
- The [owner](https://etherscan.io/address/0x1201a0e9b154050ed70f20bac69c70d4bf9c24ca) can replace the signer with updateSignerAddress or turn off the check with updateBypassSignatureChecking.

## Reviewer notes

### Mechanism

whitelistMint (Samos.sol, lines 62-99) requires mintState WHITE_LIST_MINT, the supply cap and the price, then, unless _bypassSignatureChecking is set, isSignedBySigner (lines 278-287) recovers the signature over (sender, nonce, quantity) with OpenZeppelin ECDSA 4.8 and compares it with signerAddress. A signer whose account has real code recovers nothing under EIP-8151, so recover reverts and the mint fails. updateSignerAddress (lines 235-238) and updateBypassSignatureChecking (lines 241-243) are onlyOwner; the owner at the block is an account without code that has sent 10 transactions. mintState is 2 (PUBLIC_MINT) at the block, so whitelistMint reverts on its state check today; updateState (lines 206-208, onlyOwner) can set it back. The signer account has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isSignedBySigner has none (lines 278-287).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA 4.8 calls ecrecover through Solidity, which forwards gas; no constant below 6,100.
- Ruled out: the signer already a contract: the signer account has no code at the block.
- Ruled out: a closed path: the whitelist phase is off at the block, but the owner, a live account, can reopen it with updateState.
- Ruled out: publicMint needs no signature and is open at the block, so buyers have a path without the signer; airdrops by the owner need none either.
- Ruled out: both mint paths forward ETH to walletAddress with a 2,300-gas transfer (lines 96, 118); this is not a signature effect of EIP-8151, and the owner can change walletAddress with updateWalletAddress.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
