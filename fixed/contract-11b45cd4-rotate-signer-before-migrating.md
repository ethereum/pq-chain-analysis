---
id: contract-11b45cd4-rotate-signer-before-migrating
format: 2
title: DepositAddress refunds lock if their fixed refund signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the refund signer moves its account to real code; it cannot be replaced, so refunds lock.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x11b45cd4192b03d4746d60fb9ced95d4d5dd3fbc"
  name: "DepositAddress"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa5da6cdef7b5955075b9a1157296b0e79783964b#code
  proxy_of: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  copies: 15
  family: "0x2c371352e3c29a761154c746358201a872f6bf7a5fb358757b1154517f1972c3"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Have the refund signer take back any refundable balance before its account takes real code; the signer cannot
  be replaced.
evidence_level: source
checks:
- id: clone
  bytecode: "0x11b45cd4192b03d4746d60fb9ced95d4d5dd3fbc"
  has: "73a5da6cdef7b5955075b9a1157296b0e79783964b5af4"
  says: the account is a clone with no stored implementation slot, delegating every call to the fixed
    DepositAddress address in its own code
  for: [proxy_of, name, what, upgradeable]
- id: name-src
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  line: 32
  has: "contract DepositAddress {"
  says: the implementation is DepositAddress
  for: [name]
- id: refundsigner-fn
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  lines: [75, 76]
  has: "function refundTo(address asset, address to, uint256 deadline, bytes calldata signature) external {\n        (ZERC20 token,,, address refundSigner,,,,) = _args();"
  says: refundTo reads the refund signer from the clone's immutable args
  for: [what, evidence-1]
- id: refund-digest
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  lines: [81, 82]
  has: "address signer = ECDSA.recover(digest, signature);\n        require(signer == refundSigner, WrongSigner(signer));"
  says: refundTo requires the signature to recover to that stored refund signer, by ECDSA only
  for: [what, evidence-1, justification]
- id: args-comment
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  lines: [22, 23]
  has: "/// @dev Deployed by DepositAddressFactory as a CREATE2 clone whose immutable args are"
  says: the refund signer is fixed in the clone's immutable args at deployment, with no setter
  for: [what, justification]
- id: flush-open
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  line: 45
  has: "function flush() external {"
  says: flush, which wraps the underlying asset into the burn address, is permissionless and needs no signature
  for: [what, notes]
- id: refund-closed
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  lines: [66, 67]
  has: "(ZERC20 token,, address refundAddress,,,,,) = _args();\n        require(refundAddress != address(0), NotRefundable());"
  says: plain refund reverts when the clone has no refund address, which is the case for a clone with a refund signer
  for: [what, evidence-2, justification, action]
- id: refund-scope
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  line: 63
  has: "///         address: zERC20 minted here by a rage exit, underlying that cannot be wrapped, or a"
  says: refunds are what flush cannot take, such as zERC20 minted here by a rage exit or a wrong token
  for: [what, evidence-2]
- id: refundsigner-args
  bytecode: "0x11b45cd4192b03d4746d60fb9ced95d4d5dd3fbc"
  has: "00000000000000000000000009f3a6fb07b688a0bf918e118f06a8590b6b71f0"
  says: the clone's immutable args carry a non-zero refund signer, not a fixed refund address
  for: [what]
- id: refundsigner-code
  code: "0x09f3a6fb07b688a0bf918e118f06a8590b6b71f0"
  is: empty
  says: the refund signer has no code
  for: [what, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: payer-key
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  line: 29
  has: A wallet names a signer instead, a key of its
  says: the refund signer is a key the paying wallet names, its own
  for:
  - notes
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundTo recovers the clone's fixed refund signer by ECDSA only (DepositAddress.sol 81-82); plain refund reverts with no refund address (66-67); checks ok."
  claims: "5f4426b14897fdec1593cfaaab310d5542ea1c109534934676131e3e89f0eac7"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xa5da6cde, verified on Sourcify or Blockscout (#1114)"
  claims: "b9eb0172bd0a4dea212802e4fbee5621fddb9c055109d8deb98e58fc02c5642f"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the paying wallet loses; refundTo is open to any caller (DepositAddress.sol 75-76, check refundsigner-fn) and the refund signer is the payer's own key, a key of its own that appears nowhere else (lines 28-31, check payer-key; the same implementation 0xa5da6cde as depositaddress-11b3f026), so the payer sends refundTo and calls that key's wallet first, which vouches."
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes: the clone runs DepositAddress 0xa5da6cde; refundTo is open to any caller (75-76) and its refund signer is the paying wallet's own key (line 29, payer-key), so the payer who loses sends refundTo and can call that key's wallet first to vouch; the amended text covers it, as the fixed: note says."
  claims: "c690a62f83ae6230d6ed0071e7848b623ef1f3170c07c6dc1b00d6f7dda8c27e"
related: []
---

## What happens

This DepositAddress clone wraps deposits into a burn address by a public flush. What flush cannot take, such as tokens
a rage exit mints here, leaves only by refundTo, signed by the clone's fixed refund signer. If that signer's account
takes real code, those refunds lock.

## Evidence

- [refundTo](https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b) pays any recipient the signer names, needing only an ECDSA signature from the clone's fixed refund signer.
- [refund](https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b), the unsigned refund, reverts for this clone: it has a refund signer and no refund address.

## Reviewer notes

### Mechanism

The address is a clone with immutable args that delegates to DepositAddress `0xa5da6cde`, verified on Sourcify. Its
args fix a refund signer (one of two mutually exclusive refund modes, DepositAddress.sol lines 22-31): this clone's
decoded args read `(token, burnAddress, refundAddress=0, refundSigner=0x09f3a6fb…, feeRecipient, fee, referrer=0,
referralBps=0)`, so its refund mode is the signer, not a fixed address. refundTo (line 75) reads that stored signer
and checks a caller-submitted signature over a digest of the chain, this address, the asset, the recipient and a
deadline with `ECDSA.recover` (lines 81-82), which reverts rather than returning an address when recovery fails and
has no ERC-1271 fallback. Under EIP-8151 a signer with real code makes `ecrecover` return no address, so recovery
always fails and refundTo can never again be called for this clone. The refund signer is fixed in the clone's
immutable args with no setter in the implementation, so no function lets the signer replace itself; only a new
clone, deployed with a fresh signer, restores the path. flush (line 45) stays permissionless, but it only wraps the
underlying asset into the burn address. Plain refund (line 65) reverts NotRefundable when the clone has no refund
address (line 67), and this clone has none, so zERC20 minted here by a rage exit, underlying that cannot be wrapped
or a wrong token (lines 62-64) leave only by refundTo, and stay locked once the signer's account has real code.

### Checks

- Header facts at block 26,590,000; 15 clones of the post-snapshot proxy rows (#524) run this implementation, none
  holding priced value today; this is the family's first row (no account of the family holds value at the block).
- The refund signer `0x09f3a6fb…` is a plain address with no code.
- Ruled out: a fixed gas: ECDSA.recover runs with no gas limit set by the code.
- Ruled out: an unsigned way out of a refund: plain refund reverts with no refund address (line 67), and flush takes
  only the underlying asset, into the burn address.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #555, family F25 of the post-snapshot proxy rows).
- 2026-12-09: corrected on integration: plain refund is closed for a clone with a refund signer, so the impact is
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
  funds-locked, not liveness.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed refund(address) is a different, permanently
  closed function for this clone (no refund address set), not a setter; this card already documents, correctly,
  that the refund signer has no replacement at all (the "Reviewer notes" and funds-locked rating already say so).
  Not a coverage gap: holds as a correctly-rated no-setter case.
