---
id: taggrtoken-dec2121f-rotate-signer-before-migrating
format: 2
title: Mint signatures need the minter key rotated before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the minter's account moves to real code; the controller can then replace the minter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  name: TaggrToken
  code: verified
  code_url: https://etherscan.io/address/0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the minter with setMinter before the minter's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  file: src/TaggrToken.sol
  line: 21
  has: contract TaggrToken is ERC20, ERC20Permit {
  says: the contract is declared TaggrToken
  for:
  - name
- id: fn
  source: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  file: src/TaggrToken.sol
  line: 124
  has: function mintWithAuthorization(
  says: the signed mint function
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  file: src/TaggrToken.sol
  line: 126
  has: ECDSA.recoverCalldata(_mintDigest(to, amount, index), signature) != minter
  says: the recovered signer is compared with the stored minter
  for:
  - evidence-1
  - justification
  - what
- id: setminter
  source: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  file: src/TaggrToken.sol
  lines:
  - 90
  - 94
  has: function setMinter(address newMinter) external
  says: setMinter replaces the minter
  for:
  - action
  - justification
- id: setguard
  source: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  file: src/TaggrToken.sol
  line: 91
  has: if (msg.sender != controller) revert NotController();
  says: setMinter requires the caller to be the controller
  for:
  - action
  - justification
- id: mint
  source: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  file: src/TaggrToken.sol
  lines:
  - 76
  - 77
  has: if (msg.sender != minter) revert NotMinter();
  says: mint is callable by the minter directly
  for:
  - what
- id: minter
  call: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  fn: minter()(address)
  is: '0xd00cDDAE8f15A5C5E802Ec0B278d8C264D465E0d'
  says: the stored minter
  for:
  - action
  - what
- id: controller
  call: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  fn: controller()(address)
  is: '0xd00cDDAE8f15A5C5E802Ec0B278d8C264D465E0d'
  says: the controller is the same address
  for:
  - action
  - justification
  - what
- id: mcode
  code: '0xd00cddae8f15a5c5e802ec0b278d8c264d465e0d'
  is: empty
  says: the minter account has no code
  for:
  - what
- id: mnonce
  nonce: '0xd00cddae8f15a5c5e802ec0b278d8c264d465e0d'
  is: 0
  says: the minter account has sent no transactions
  for:
  - what
- id: supply
  call: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: cap
  call: '0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2'
  fn: MAX_SUPPLY()(uint256)
  is: '1000000000000000000000000'
  says: the cap reads 1e24
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xdec2121f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the minter''s account moves to real code; the controller can
    then replace the minter.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mintWithAuthorization compares the recovered signer with minter (fn, ecdsa); setMinter is controller-only (setminter, setguard); minter and controller read the same codeless, nonce-0 address; mint is minter-only; supply reads 0. Signed path is live (no pause or closing guard in the function; only the per-index recipe flag and the cap, supply 0)."
  claims: "98aabf62c88cde00f8579539795035b054bdcf2b56d4bc72b08816173011d868"
related: []
---

## What happens

mintWithAuthorization recovers an ECDSA signature and compares it with the stored minter. The minter account has no code and has sent no transactions; the controller reads the same address. The minter can also call mint directly. Total supply reads 0.

## Evidence

- [mintWithAuthorization](https://etherscan.io/address/0xdec2121f501d7cb6f318cc7ea7c4f5fda67db7d2#code) compares the recovered signer with the minter.

## Reviewer notes

### Mechanism

Check fn and ecdsa: the signature is recovered and compared with the minter. Checks setminter and setguard: setMinter replaces the minter and requires the controller. Checks minter, controller, mcode, mnonce: both roles read one address, which has no code and nonce 0. Check mint: the minter can mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct twin exists: check mint shows the minter calling mint without a signature.
- Ruled out: Supply reads 0 (check supply); the cap is read by check cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
