---
id: lfgloot-3c32a215-fixed-signer
format: 2
title: LFGLoot whitelist mints fail if its fixed backend key takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed backend key takes real code, minters lose the whitelist price; they cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  name: LFGLoot
  code: verified
  code_url: https://etherscan.io/address/0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b7283329d459ca495b593e8bc7d02f59dbba10f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the backend signing key's account free of real code (an EIP-7702 delegation keeps working) while whitelist
  mints go on.
evidence_level: source
checks:
- id: const
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  line: 159
  has: address backendSignAddr = 0x9f7475A7A5b3f4441cce22f3A39213c7Da3B9445;
  says: the backend signer is a constant written in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bytes
  bytecode: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  has: 739f7475a7a5b3f4441cce22f3a39213c7da3b9445
  says: the runtime code pushes the backend address as a constant
  for:
  - what
- id: cmp
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  lines:
  - 172
  - 173
  has: return addr == backendSignAddr;
  says: the voucher counts only if it recovers to the backend address
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  line: 134
  has: return ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile
  for:
  - evidence-1
- id: sender
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  line: 165
  has: address to = msg.sender;
  says: the voucher is bound to the minter who sends the call, not to the backend key
  for:
  - justification
  - what
  - whose
- id: fallback
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  lines:
  - 214
  - 218
  has: amount = commonPrice * num;
  says: a failed voucher check falls to the common price path
  for:
  - justification
  - what
- id: prices
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  lines:
  - 190
  - 191
  has: uint256 whiteListPrice = 7 * (10 ** 16);
  says: the whitelist price is 0.07 ETH and the common price 0.09 ETH per token
  for:
  - what
- id: pay
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  lines:
  - 226
  - 228
  has: lfgLootAddr.transfer(msg.value);
  says: the minter pays the price, which is forwarded to the address in lfgLootAddr
  for:
  - whose
- id: owneronly
  source: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  file: contracts/minty.sol
  lines:
  - 42
  - 44
  has: onlyOwner
  says: the only owner function, setBaseURI, changes the metadata URL
  for:
  - what
- id: keycode
  code: '0x9f7475a7a5b3f4441cce22f3a39213c7da3b9445'
  is: empty
  says: the backend key's account has no code at the block
  for:
  - action
- id: keynonce
  nonce: '0x9f7475a7a5b3f4441cce22f3a39213c7da3b9445'
  is: 0
  says: the backend key has never sent a transaction; it signs off chain
  for:
  - notes
- id: minted
  call: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  fn: mintedNumber()(uint256)
  is: '808'
  says: 808 tokens are minted
  for:
  - what
- id: supply
  call: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  fn: totalSupply()(uint256)
  is: '4999'
  says: the cap is 4,999 tokens
  for:
  - what
- id: wlleft
  storage: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000477'
  says: 1,143 whitelist slots remain
  for:
  - notes
- id: commonleft
  storage: '0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000be8'
  says: 3,048 common slots remain
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c32a215, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LFGLoot checks its whitelist voucher against a backend address written in the code. Minters send
    it and cannot make that key vouch: third-party, INFORMATIONAL. A failed voucher falls to the common price, 0.09
    ETH instead of 0.07, so nothing is locked and minters keep a dearer path. The refuter agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: inWhiteList compares ecrecover with an address constant in the code (line 159, seen in the bytecode); a failed voucher falls to the 0.09 ETH price (lines 214-218)"
  claims: "d11830bfff40a25eebc0eef9eea3ce74b6ec00e0719a9fcb278d0d1aa4a60b6a"
related: []
---

## What happens

LFGLoot sells whitelist mints at 0.07 ETH per token on a voucher signed with ECDSA by a backend key fixed in its code; no function replaces it. If that key's account takes real code, minters fall back to the 0.09 ETH price and cannot make the key vouch. 808 of 4,999 tokens are minted.

## Evidence

- [inWhiteList](https://etherscan.io/address/0x3c32a215bc1dbedc2fc3ac411360bc15b2d007f2#code) recovers the voucher with ecrecover and compares it with a backend address written in the code.

## Reviewer notes

### Mechanism

mintLFG (minty.sol lines 185-235) calls inWhiteList (lines 154-174). inWhiteList requires timestamp + 300 > block.timestamp, rebuilds the hash from num, timestamp and msg.sender, and returns recover(hash, sign) == backendSignAddr, a local constant 0x9f7475A7A5b3f4441cce22f3A39213c7Da3B9445 (line 159) compiled into the runtime code. recover (lines 104-136) calls the ecrecover precompile. When the check passes, the caller mints up to 2 at 0.07 ETH from the whitelist pool; when it fails, mintLFG does not revert but takes the common path: fewer than 5 at 0.09 ETH from the common pool (lines 214-223). The only owner function is setBaseURI (lines 42-47), so nothing replaces the key. Under EIP-8151 ecrecover returns nothing when the key's account has real code, so every voucher fails and whitelist minters pay the common price; a payment sized for the whitelist price reverts at line 226. The minter sends mintLFG (line 197, msg.sender) and loses the discount; the backend key loses nothing and the minter cannot make it vouch: unfixed third-party. At the block the key has no code and has never sent a transaction; 808 tokens are minted, 1,143 whitelist and 3,048 common slots remain (slots 8 and 9), and the code has no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a backend key with code: inWhiteList has none (lines 154-174).
- Ruled out: a setter for the backend key: it is a local constant (line 159) and the only owner function is setBaseURI (lines 42-47).
- Ruled out: an empty answer passing as a match: backendSignAddr is a non-zero constant, so a failed recovery never matches.
- Ruled out: a closed sale: 808 of 4,999 tokens are minted, both pools have room (slots 8 and 9 read 1,143 and 3,048), and no pause exists in the code.
- Ruled out: copies and dependents: the dossier lists none.
- Ruled out: activity: the dossier has no count of recent calls, so the card states none; whether the backend still signs vouchers is not established.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
