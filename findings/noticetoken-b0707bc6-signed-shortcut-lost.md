---
id: noticetoken-b0707bc6-signed-shortcut-lost
format: 2
title: NoticeToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  name: NoticeToken
  code: verified
  code_url: https://etherscan.io/address/0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0#code
  copies: 1
  admin: '0x4eaedcefbf881ec721deb1a7870637e0d3bdb24c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: clone-impl
  bytecode: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  has: 1f6853cdd421b7bc4aa7e41b3652009223726510
  says: the clone's runtime code holds the NoticeToken implementation address it delegates to
  for:
  - evidence-3
  - what
- id: impl-permit
  selector: '0x1f6853cdd421b7bc4aa7e41b3652009223726510'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the clone runs has the permit function
  for:
  - evidence-3
  - what
- id: supply
  call: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the clone has its own token supply at the block, so it was initialized and is in use as a token
  for:
  - evidence-3
  - what
- id: recover
  source: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  file: lib/solady/src/tokens/ERC20.sol
  line: 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: after the match, permit stores the holder's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 205
  has: mstore(0x00, caller())
  says: approve stores the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-supply
  source: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  file: src/NoticeToken.sol
  line: 145
  has: if (config.supply == 0 || config.lpSupply > config.supply) revert InvalidSupply();
  says: initialize refuses a zero supply
  for:
  - notes
- id: code-gate
  source: '0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0'
  file: src/NoticeToken.sol
  line: 484
  has: if (msg.sender == from && msg.sender == tx.origin && from.code.length == 0 && to.code.length == 0) return;
  says: untaxed wallet-to-wallet transfers need sender and receiver without code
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
- who: r-b0707bc6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A NoticeToken clone with its own supply: permit (Solady) recovers with ecrecover and must match
    the holder, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ecrecover returns the holder (recover, match); approve sets the caller's allowance (approve); the clone runs NoticeToken with its own supply (clone-impl, supply)"
  claims: "43b2f82638af9882c0fdcfeccda748dedb72baccbd10f1e6a21dcc00abf0c599"
related: []
---

## What happens

This NoticeToken clone lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; approve keeps working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0#code) recovers the signer with ecrecover and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0#code) sets the caller's own allowance with no signature.
- [This clone](https://etherscan.io/address/0xb0707bc69b3c7a5e8965a95655b17c8c5816e8f0#code) runs the [NoticeToken code](https://etherscan.io/address/0x1f6853cdd421b7bc4aa7e41b3652009223726510#code) with its own supply.

## Reviewer notes

### Mechanism

The address is a 145-byte clone: a delegate runtime that holds the NoticeToken implementation 0x1f6853cdd421b7bc4aa7e41b3652009223726510, followed by five packed addresses (hook, quote token, pool manager, position manager, Permit2). Calls run the implementation's code on the clone's own storage. permit (Solady ERC20, line 389) builds the EIP-712 digest, calls the ecrecover precompile with all the gas (line 448), reverts unless the returned address equals the owner named in the call (line 454), then bumps the nonce and stores the allowance (line 463). approve (line 186) stores the caller's own allowance with no signature. Under EIP-8151 the precompile returns nothing for an account with real code, so such a holder's permit reverts; a delegated account still recovers. The permit path has no pause, no flag and no owner guard: only the deadline and the nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: permit reverts on any mismatch (line 454) and has no other branch.
- Ruled out: a fixed gas amount: the precompile gets gas() (line 448), so nothing breaks with nobody migrating.
- Ruled out: an uninitialized clone: initialize refuses a zero supply (NoticeToken.sol line 145), and totalSupply() at the block is 1,000,000,000,000,000,000,000,000,000 base units, so this clone was initialized and is a token in use.
- Ruled out: a separate observation not folded in: wallet-to-wallet transfers need sender and receiver without code and msg.sender == tx.origin (NoticeToken.sol line 484). That gate reads code, not a signature, and is not an EIP-8151 effect; the reader may judge whether it needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
