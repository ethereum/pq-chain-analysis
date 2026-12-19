---
id: syasdpendle-ae08c574-signed-shortcut-lost
format: 2
title: SYASDPENDLE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae08c57475cb850751ad161917ea941e2552cdf8'
  name: SYASDPENDLE
  code: verified
  code_url: https://etherscan.io/address/0xfefde25166fcfb1d60bc4eab236a3c550091e6dd#code
  proxy_of: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  copies: 8
  family: 1446f01fef38ce33e16caa0ebf536885
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  file: node_modules/@pendle/v2-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  file: node_modules/@pendle/v2-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 52
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call, then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  file: node_modules/@pendle/v2-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  file: node_modules/@pendle/v2-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 272
  - 278
  has: _allowances[owner][spender] = amount;
  says: _approve only rejects zero addresses and writes the allowance; no pause hook
  for:
  - what
- id: pause-hook
  source: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  file: node_modules/@pendle/v2-sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause applies through the transfer hook, which permit and approve do not call
  for:
  - what
- id: no-1271
  bytecode: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfefde25166fcfb1d60bc4eab236a3c550091e6dd'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: name
  call: '0xae08c57475cb850751ad161917ea941e2552cdf8'
  fn: name()(string)
  is: Standardized Yield asdPENDLE
  says: the proxy is initialized as the SY token
  for:
  - what
- id: paused
  call: '0xae08c57475cb850751ad161917ea941e2552cdf8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae08c574, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SYASDPENDLE holders whose accounts take
    real code lose permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA.recover == owner (PendleERC20PermitUpg.sol:51-54), no 1271 selector; approve (PendleERC20Upg.sol:144-147) does the same act; _approve has no pause hook; paused() false"
  claims: "d7a017db0d9a22aa44d6921b52cccecd9366efa987d35349d10fe8aa129b92c3"
related: []
---

## What happens

SYASDPENDLE is an upgradeable token: approve sets an allowance, and so does permit when ECDSA recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. It is not paused at the block; a pause stops neither path.

## Evidence

- [permit](https://etherscan.io/address/0xfefde25166fcfb1d60bc4eab236a3c550091e6dd#code) sets the allowance only when ECDSA recovers the holder named in the call; it has no ERC-1271 branch.
- [approve](https://etherscan.io/address/0xfefde25166fcfb1d60bc4eab236a3c550091e6dd#code) sets the caller's own allowance directly, with no signature.

## Reviewer notes

### Mechanism

The proxy runs SYASDPENDLE, a Pendle SY wrapper built on PendleERC20PermitUpg. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 139), reverts unless the signer equals the owner argument, and calls _approve. _approve (PendleERC20Upg.sol, lines 272-278) only rejects the zero address and writes the allowance; it does not call _beforeTokenTransfer, so the whenNotPaused hook (SYBaseUpg.sol line 178) gates transfers, mints and burns but neither permit nor approve. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance with no signature. The owner can pause or unpause (SYBaseUpg.sol, lines 170-176).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (PendleERC20PermitUpg.sol lines 36-55) and the implementation's runtime code holds neither isValidSignature selector.
- Ruled out: a second signed path: permit is the only recovery in the implementation's source.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: implementation code unused on its own: this address is the proxy users call; it is initialized (name read through the proxy). The implementation's constructor disables initializers (SYBaseUpg.sol line 28).
- Ruled out: the legacy ERC-1271 selector 20c13b0b is also absent from the implementation's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
