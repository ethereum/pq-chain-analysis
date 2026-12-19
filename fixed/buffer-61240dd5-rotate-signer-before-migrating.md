---
id: buffer-61240dd5-rotate-signer-before-migrating
format: 2
title: Payment splitter's holder payouts need a signer without real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer, and none is set today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61240dd54995a9b365c4f489a0208780540c72c8'
  name: Buffer
  code: verified
  code_url: https://etherscan.io/address/0xa36e1f1f6ce06420fa0d86023a86a51313e61636#code
  proxy_of: '0xa36e1f1f6ce06420fa0d86023a86a51313e61636'
  copies: 4
  family: 7030211b778da199b32fd68eaca7c2d4
  upgradeable: 'no'
value:
  usd: 14
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set signers with setSigner only to keys without real code, and replace the signer before its account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa36e1f1f6ce06420fa0d86023a86a51313e61636'
  file: src/backend/contracts/oneArtist/existing/anyPrices/splitter/Buffer.sol
  lines:
  - 128
  - 129
  has: require(recovered == signer, "invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xa36e1f1f6ce06420fa0d86023a86a51313e61636'
  file: src/backend/contracts/oneArtist/existing/anyPrices/splitter/Buffer.sol
  lines:
  - 134
  - 136
  has: function setSigner(address _s) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: holder-share
  source: '0xa36e1f1f6ce06420fa0d86023a86a51313e61636'
  file: src/backend/contracts/oneArtist/existing/anyPrices/splitter/Buffer.sol
  lines:
  - 155
  - 159
  has: sales.allHoldersPerc
  says: holderDonate checks the signature and pays from the holders' share
  for:
  - what
  - whose
- id: team-share
  source: '0xa36e1f1f6ce06420fa0d86023a86a51313e61636'
  file: src/backend/contracts/oneArtist/existing/anyPrices/splitter/Buffer.sol
  lines:
  - 185
  - 189
  has: sales.coreTeamPerc
  says: the core team's share is paid by withdraw without a signature
  for:
  - whose
- id: zero-reverts
  source: '0xa36e1f1f6ce06420fa0d86023a86a51313e61636'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that yields the zero address is an error, so it never matches an unset signer
  for:
  - what
- id: signer-unset
  storage: '0x61240dd54995a9b365c4f489a0208780540c72c8'
  slot: 7
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer slot is empty at the block
  for:
  - justification
  - what
- id: owner
  storage: '0x61240dd54995a9b365c4f489a0208780540c72c8'
  slot: 6
  is: '0x0000000000000000000000001286255cc056a28b80317212e9388b7cb9ccdb57'
  says: the owner is 0x1286255cc056a28b80317212e9388b7cb9ccdb57
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x1286255cc056a28b80317212e9388b7cb9ccdb57'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x1286255cc056a28b80317212e9388b7cb9ccdb57'
  is: 11
  says: the owner has sent transactions
  for:
  - action
  - justification
  - what
- id: shares
  storage: '0x61240dd54995a9b365c4f489a0208780540c72c8'
  slot: 1
  is: '0x00000000000000000000000000000000000000016bcc41e9000001f403e82134'
  says: core team 8500 bps, holders 1000 bps, Montage 500 bps
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-61240dd5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Buffer clone: holderDonate pays holders (1,000 bps) only on an ECDSA signature from one stored
    signer key, replaceable by the owner with setSigner; no ERC-1271 path. At the block no signer is set (slot 7
    zero), so the signed payout is dormant; the owner is a live account without code (nonce 11) that can set one.
    Core team and Montage shares pay without a signature. PQ-17, re-rated LOW to INFORMATIONAL. Fix: rotate the
    signer before its account takes real code. Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holderDonate (Buffer.sol:155-168) needs recover==signer (128-129); setSigner onlyOwner (134-136); slot 7 zero, owner slot 6 a codeless key with nonce 11; slot 1 gives 8500/1000/500 bps"
  claims: "4b91567a651dfe3769fef29c66c8b1678cd9faf05600d14bd4ad6762b956c076"
related: []
---

## What happens

This payment splitter pays holders their share only with an ECDSA signature from one stored signer key. No signer is set today, so holder payouts are paused; the owner, a live key, can set one. A signer whose account moves to real code would stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [validateSignature](https://etherscan.io/address/0xa36e1f1f6ce06420fa0d86023a86a51313e61636#code) recovers the signature and requires it to match the stored signer; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

This address is a minimal clone of Buffer (0xa36e…1636). holderDonate (lines 155-168) calls validateSignature (lines 122-130), which recovers an eth-signed hash of (chain id, this address, amount, msg.sender) with OpenZeppelin ECDSA.recover and requires the result to equal the stored signer (slot 7). The holders' share (allHoldersPerc, 1000 bps here) leaves only through holderDonate. Signer slot 7 is zero at the block; OpenZeppelin recover reverts when the recovered address is zero, so every holderDonate reverts until the owner calls setSigner (lines 134-136, onlyOwner). The owner (slot 6) is 0x1286…db57, an account with no code and nonce 11. withdraw (core team, 8500 bps) and receive (Montage fee, 500 bps) need no signature. Under EIP-8151 a signer whose account takes real code recovers nothing, so holder payouts stop until the owner sets another signer; the owner acts by msg.sender and is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: path closed for good: the signer is unset at the block, but the owner is an account without code (nonce 11) that can call setSigner, so the path is dormant, not closed.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature has none (lines 122-130).
- Ruled out: a rated issue: recover forwards all gas through OpenZeppelin's ecrecover, no fixed gas amount; no replays are listed and nobody called this address in the 90 days to the block.
- Ruled out: upgradeability: the address is an EIP-1167 clone with a fixed implementation, so only setSigner changes the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
