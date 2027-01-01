---
id: kevintoadz-f552fde9-fixed-signer
format: 2
title: KevinToadz mint keys stop working if the key signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf552fde932b17fa11b6b33d93175fe3e495b4a58'
  name: KevinToadz
  code: verified
  code_url: https://etherscan.io/address/0xf552fde932b17fa11b6b33d93175fe3e495b4a58#code
  copies: 3
  family: '7cb08f12c4363a22c4cce0441c4ab60d'
  upgradeable: 'no'
  admin: '0x37cf613a0ffd8115b258bc370bb9e4af687ecf57'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint-key signer account free of real code; the key cannot be replaced, so a new key needs a new
  contract.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf552fde932b17fa11b6b33d93175fe3e495b4a58'
  file: Kevintoadz.sol
  line: 95
  has: return ecrecover(msgHash, v, r, s) == 0x20Ff11c0383C3E84D2D251Ab77eBBaD667c2964C;
  says: the mint key is recovered with ecrecover and compared with a fixed address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-key
  source: '0xf552fde932b17fa11b6b33d93175fe3e495b4a58'
  file: Kevintoadz.sol
  line: 149
  has: bool isValidMintKey = validateEligibilityKey(msg.sender, mintKey);
  says: mint requires a valid key for the caller
  for:
  - what
- id: signer-eoa
  code: '0x20ff11c0383c3e84d2d251ab77ebbad667c2964c'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - justification
- id: sale-off
  call: '0xf552fde932b17fa11b6b33d93175fe3e495b4a58'
  fn: SALE_IS_ACTIVE()(bool)
  is: 'false'
  says: the sale is paused
  for:
  - what
- id: supply-zero
  call: '0xf552fde932b17fa11b6b33d93175fe3e495b4a58'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is minted
  for:
  - what
- id: start
  source: '0xf552fde932b17fa11b6b33d93175fe3e495b4a58'
  file: Kevintoadz.sol
  lines:
  - 117
  - 120
  has: SALE_IS_ACTIVE = true;
  says: the owner can start the sale
  for:
  - what
- id: owner
  call: '0xf552fde932b17fa11b6b33d93175fe3e495b4a58'
  fn: owner()(address)
  is: '0x37cf613a0ffd8115b258bc370bb9e4af687ecf57'
  says: the owner is set to an address
  for:
  - what
- id: "who-sends"
  source: "0xf552fde932b17fa11b6b33d93175fe3e495b4a58"
  file: "Kevintoadz.sol"
  line: 152
  has: "_safeMint(msg.sender, numberOfTokens);"
  says: "mint acts for its sender: minters send it with the signature"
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
reviews:
- who: r-f552fde9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KevinToadz: the public mint checks an ECDSA key against the constant signer 0x20ff11c0 (verified
    source line 95), with no setter and no ERC-1271 path; it breaks only if that account takes real code. Re-rated
    to INFORMATIONAL PQ-17 (a migration notice); the sale is paused today and only the live owner restarts it. The
    refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Kevintoadz.sol:144-152) needs validateEligibilityKey, which compares ecrecover to the constant 0x20Ff... (line 95) with no setter; the node confirms sale off, supply 0, signer EOA"
  claims: "de71de29d4033b5793c3ff6665b8b324e34c35a4d1636a3c677db08a23ecf0ab"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "5a2ff04eee9ca7818b2d77b846b43e63a69c3ee75930cbdc036a205fe3161bf8"
related: []
---

## What happens

KevinToadz mints a free NFT only to a caller with a mint key: a signature by one address written into the code. The sale is paused and nothing is minted; the owner can restart it. If the signer's account takes real code, every key fails. Minters cannot make it vouch; a 7702 delegation still works.

## Evidence

- [validateEligibilityKey](https://etherscan.io/address/0xf552fde932b17fa11b6b33d93175fe3e495b4a58#code) recovers the key with ecrecover and compares it with one fixed address.

## Reviewer notes

### Mechanism

mint (lines 144-152) requires SALE_IS_ACTIVE and validateEligibilityKey(msg.sender, mintKey), which (lines 91-96) recovers a prefixed hash of "KEVINZ-" and the caller with ecrecover and compares it with the constant 0x20Ff11c0383C3E84D2D251Ab77eBBaD667c2964C. No setter exists for it. At the block the sale is off and totalSupply is 0; the owner (an EOA, nonce 50) can call startSale. The owner can also mint the 69-token reserve with mintReserve, without a key. Amended text: minters need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: validateEligibilityKey has none (lines 91-96).
- Ruled out: a setter for the signer: the address is a literal in the code; the contract is not a proxy.
- Ruled out: path closed: the sale is paused but the owner is a live EOA that can call startSale.
- Ruled out: unset key: the signer is an EOA with no code and nonce 0 (never sent a transaction, presumed live).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
