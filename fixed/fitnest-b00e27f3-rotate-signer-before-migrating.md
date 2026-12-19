---
id: fitnest-b00e27f3-rotate-signer-before-migrating
format: 2
title: FitNest whitelist signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  name: FitNest
  code: verified
  code_url: https://etherscan.io/address/0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4b0a58f5a3dc3a348a91a2b73cf668c8ee238021'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the whitelist signer with setSignerAddress before that signer's account takes real code and before
  switching the presale back on.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  file: FitNest.sol
  lines:
  - 908
  - 913
  has: return _recoverSigner(ethSignedMessageHash, signature) == signerAddress;
  says: a signature counts only if ECDSA recovery returns the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  file: FitNest.sol
  line: 925
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recovery is a plain ecrecover
  for:
  - evidence-1
- id: mint
  source: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  file: FitNest.sol
  line: 2776
  has: require (isValidSignature(abi.encodePacked(_msgSender(), presaleList), WhitelistSignature), "Wallet not whitelisted");
  says: the presale mint requires a valid signature
  for:
  - what
- id: setter
  source: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  file: FitNest.sol
  lines:
  - 2672
  - 2674
  has: function setSignerAddress(address newsignerAddress) external onlyOwner{
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  fn: owner()(address)
  is: '0x4b0a58F5A3dc3a348A91a2B73cf668C8Ee238021'
  says: the owner is a live, non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  slot: '0x9'
  is: '0x00000000000000000000000089c414614a488b929d081367b1b9a31bb1e04369'
  says: the stored signer is 0x89c4...4369
  for:
  - action
  - what
- id: signer-eoa
  code: '0x89c414614a488b929d081367b1b9a31bb1e04369'
  is: empty
  says: the signer is a plain account at the block
  for:
  - notes
- id: presale
  call: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  fn: presale()(bool)
  is: 'false'
  says: the presale is off
  for:
  - what
- id: paused
  call: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  fn: paused()(bool)
  is: 'true'
  says: minting is paused
  for:
  - what
- id: supply
  call: '0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79'
  fn: totalSupply()(uint256)
  is: '337'
  says: 337 tokens are minted of 8,000
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b00e27f3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FitNest whitelist signer must be rotated before its account takes real code. FitNest lets a wallet
    mint in its presale only with a signature from one stored whitelist key, recovered with ECDSA. If that key''s
    account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is
    off and minting is paused. Replace the whitelist signer with setSignerAddress before that signer''s account
    takes real code and before INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

FitNest lets a wallet mint in its presale only with a signature from one stored whitelist key, recovered with ECDSA. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is off and minting is paused.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79#code) accepts a signature only if ECDSA recovery returns the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xb00e27f33adbdc7d3e57c52f540f2e4abf8c7c79#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

whitelistMinting (FitNest.sol 2774-2781) requires presale to be on and isValidSignature(sender+list, signature). isValidSignature (908-913) recovers with ecrecover (925) and compares with the stored signerAddress (storage slot 9, an EOA with nonce 0 at the block). No ERC-1271 branch. setSignerAddress (2672) is onlyOwner; the owner is an EOA. presale and paused are both owner toggles (2680, 2710). Mint also requires paused to be false (2798).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isValidSignature has none (908-913).
- Ruled out: a closed path: presale is off and paused is on, but the owner is an EOA and toggles both (2680-2682, 2710-2712).
- Ruled out: a direct-call alternative to the whitelist mint: whitelistMinting always needs the signature; the owner's AirDrop is a separate path for the team's reserves.
- Ruled out: an EIP-8151 failure on its own: the only recovery is a plain ecrecover with no gas amount fixed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
