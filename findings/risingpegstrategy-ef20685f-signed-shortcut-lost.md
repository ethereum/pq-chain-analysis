---
id: risingpegstrategy-ef20685f-signed-shortcut-lost
format: 2
title: Strategy share holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only the holder's signed shortcut is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef20685fbacf651b82d17972e6b8f6ecf3a5f283'
  name: RisingPegStrategy
  code: verified
  code_url: https://etherscan.io/address/0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50#code
  proxy_of: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd1671a8a6b59873148db723ea3d3766324fd1bfa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to approve spenders with a direct approve call.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner whose shares are approved
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 198
  - 203
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xef20685fbacf651b82d17972e6b8f6ecf3a5f283'
  fn: name()(string)
  is: Stable Pair Strategy
  says: the share token is named Stable Pair Strategy
  for:
  - what
- id: supply
  call: '0xef20685fbacf651b82d17972e6b8f6ecf3a5f283'
  fn: totalSupply()(uint256)
  is: '7569612367839549803619012'
  says: 7,569,612 shares are outstanding at the block
  for:
  - what
- id: no1271
  selector: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: beacon-impl
  call: '0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc'
  fn: implementation()(address)
  is: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  says: the beacon points at the RisingPegStrategy implementation
  for:
  - notes
- id: beacon-owner
  call: '0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc'
  fn: owner()(address)
  is: '0xd1671a8a6b59873148db723ea3d3766324fd1bfa'
  says: the beacon has an owner
  for:
  - notes
- id: beacon-upgrade
  selector: '0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc'
  fn: upgradeTo(address)
  says: the beacon has an upgrade function
  for:
  - notes
- id: permit2
  call: '0xef20685fbacf651b82d17972e6b8f6ecf3a5f283'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 has an unlimited allowance by default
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
- who: r-ef20685f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (beacon proxy running 0x41243249): RisingPegStrategy share permit is ECDSA-only, direct
    approve open; INFORMATIONAL notice, candidate with one question. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4b877cdc376267b90541caf65d99069f7886f18a8577dda83f6dc54686da0aad"
related: []
---

## What happens

Stable Pair Strategy shares let a holder approve a spender by ECDSA-signed permit, checked only against the holder's address. Permit has no pause and is live: 7,569,612 shares exist. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50#code) calls ecrecover and reverts unless the result equals the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

This address is a beacon proxy; beacon 0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc returns implementation 0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50 (RisingPegStrategy, which inherits StablePairStrategy and Solady's ERC20). permit (ERC20.sol lines 389-468) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); there is no ERC-1271 branch. Its only guard is the deadline. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert. approve (lines 186-209) stores the caller's allowance directly. StablePairStrategy overrides no transfer hook. The beacon has an owner (0xd1671a8a6b59873148db723ea3d3766324fd1bfa, a contract) and an upgradeTo selector, so the team could install code that asks ERC-1271. The proxy holds no ETH or priced tokens; its assets sit in Ekubo positions and a lending module, and 7,569,612 shares (18 decimals) are outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none (lines 448-456 compare the recovered address with owner only), and the implementation's code has no 0x1626ba7e selector.
- Ruled out: a fixed gas amount: the precompile is called with gas(), so the higher recovery price breaks nothing.
- Ruled out: a rechecked signature: permit consumes the signature at once and bumps the nonce; nothing is checked later.
- Ruled out: Permit2: Solady gives Permit2 an unlimited allowance (allowance to Permit2 reads max at the block); that is a separate signed path in Permit2, not in this contract.
- Ruled out: copies: the dossier lists none; other beacon proxies of beacon 0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc, if any, are their own rows.

### Questions

- Who holds the 7,569,612 shares, and when was permit last used here? Transfer logs in the 30,000 blocks before the pinned block show none; the holders are not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
