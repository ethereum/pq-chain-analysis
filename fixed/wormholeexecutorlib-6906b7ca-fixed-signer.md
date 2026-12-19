---
id: wormholeexecutorlib-6906b7ca-fixed-signer
format: 2
title: Wormhole bridging stops if the fixed quoter key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the relay provider's quoter moves to real code; the key is fixed, so only a new deployment
  fixes it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  name: WormholeExecutorLib
  project: vfat
  code: verified
  code_url: https://etherscan.io/address/0x6906b7cab8e565ada6b34282314b21fb51163ff8#code
  copies: 2
  family: 62cd2ec321b8bb91fd8ca1c16472dcdb
  upgradeable: 'no'
  admin: '0xffbab3d0cb829ce4eed26c6202d8fc92949f028e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask the relay provider to warn before its quoter key moves to real code, and deploy a new library pinned
  to its new key.
evidence_level: source
checks:
- id: ecdsa1
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorQuote.sol
  lines:
  - 364
  - 369
  has: if (recovered != address(0) && recovered == quoter) return;
  says: the raw digest's recovered signer is accepted only if it equals the quote's quoter
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa2
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorQuote.sol
  lines:
  - 376
  - 378
  has: revert QuoteSignatureInvalid();
  says: otherwise the prefixed digest must recover the quoter, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: pin
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorQuote.sol
  lines:
  - 143
  - 146
  has: revert QuoteQuoterMismatch(quoter, expectedQuoter);
  says: verify reverts unless the quote's quoter is the expected quoter
  for:
  - evidence-2
  - justification
- id: call
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorLib.sol
  lines:
  - 189
  - 194
  has: trustedQuoter,
  says: bridgeWithExecutor passes trustedQuoter as the expected quoter to verify
  for:
  - evidence-2
  - what
- id: order
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorLib.sol
  line: 219
  has: SafeTransferLib.safeApprove(bridge.token, bridge.tokenBridge, 0);
  says: token approval and the bridge call come after the quote check
  for:
  - what
- id: immut
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorLib.sol
  line: 75
  has: address public immutable trustedQuoter;
  says: trustedQuoter is an immutable, fixed in the deployed code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorLib.sol
  line: 123
  has: trustedQuoter = trustedQuoter_;
  says: the constructor sets trustedQuoter once
  for:
  - evidence-2
  - justification
  - what
- id: eoa
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorLib.sol
  lines:
  - 72
  - 73
  has: Official relay-provider quoter key
  says: the source names trustedQuoter the relay provider's quoter key, an EOA
  for:
  - action
- id: sickle
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/libraries/WormholeExecutorLib.sol
  lines:
  - 43
  - 46
  has: Must be added to `SickleRegistry` as a
  says: the library runs by delegatecall from a Sickle and must be whitelisted in SickleRegistry
  for:
  - project
  - what
- id: team
  source: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  file: contracts/base/Admin.sol
  line: 5
  has: /// @author vfat.tools
  says: the verified Admin base names vfat.tools as its author
  for:
  - project
- id: quoter
  call: '0x6906b7cab8e565ada6b34282314b21fb51163ff8'
  fn: trustedQuoter()(address)
  is: '0xa54008017941ece968623a0dd8ee907e2b133596'
  says: the quoter key this library trusts at the block
  for:
  - action
  - evidence-3
- id: qcode
  code: '0xa54008017941ece968623a0dd8ee907e2b133596'
  is: empty
  says: the quoter key's account has no code at the block, so it can sign today
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6906b7ca, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WormholeExecutorLib: bridging accepts only fee quotes the immutable trusted quoter signs with ECDSA;
    no function replaces the key. Moved from PQ-19 to PQ-17 (fixed-signer), INFORMATIONAL; a candidate with open
    questions on its registry and destination chains. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the quote signer is recovered with ECDSA and must be the immutable trustedQuoter (ecdsa1, ecdsa2, pin, immut, ctor); the quoter has no code (quoter, qcode)"
  claims: "cddfb0d244492a07868da1a9732c6d17e7c1fb45fbdb4e978e4dbac75a0a0f2b"
related: []
---

## What happens

This library bridges a Sickle's tokens through Wormhole and first checks a fee quote signed with ECDSA by a quoter key fixed at deployment. If that key's account takes real code, every quote fails and the bridge call reverts; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x6906b7cab8e565ada6b34282314b21fb51163ff8#code) recovers the quote's signer with ecrecover and reverts unless it is the quoter named in the quote.
- [verify](https://etherscan.io/address/0x6906b7cab8e565ada6b34282314b21fb51163ff8#code) then requires that quoter to be trustedQuoter, an immutable set in the constructor.
- [trustedQuoter](https://etherscan.io/address/0x6906b7cab8e565ada6b34282314b21fb51163ff8#readContract) returns 0xa54008017941ece968623a0dd8ee907e2b133596, an account with no code at the block.

## Reviewer notes

### Mechanism

bridgeWithExecutor (WormholeExecutorLib.sol 158-258) runs only by delegatecall from a Sickle (line 165). At line 189 it calls WormholeExecutorQuote.verify with the immutable trustedQuoter. verify (WormholeExecutorQuote.sol 96-160) parses the 165-byte EQ01 quote, then _verifySignature (lines 343-380) recovers the signer with ecrecover over keccak256(body) and, failing that, over the EIP-191 prefixed digest, and reverts QuoteSignatureInvalid unless the recovered address equals the quoter in the header. verify then reverts unless that quoter equals trustedQuoter (lines 143-147). All of this runs before any token approval or transfer (line 219), so a failure moves nothing. trustedQuoter is an immutable set once in the constructor (lines 75, 123); the only admin setters are setChainParams and setAdmin, neither touches it. At the block trustedQuoter is 0xa54008017941ece968623a0dd8ee907e2b133596, an account with no code, so quotes can be signed today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or other path for a quoter with code: _verifySignature only calls ecrecover (WormholeExecutorQuote.sol 343-380).
- Ruled out: a setter for trustedQuoter: it is immutable (line 75); setChainParams and setAdmin are the only admin functions.
- Ruled out: funds locked by a failing quote: verify runs before the token approval and bridge call, so the call reverts with nothing moved.
- Ruled out: PQ-19: the quoter cannot do the same act by a direct call; the bridge path always needs its signed quote.
- Ruled out: PQ-15: the quote is checked in the same call that uses it, not after another party acted on it.
- Ruled out: a quoter that already has real code: its account has no code at the block (qcode), so the path is not closed.
- Ruled out: 0x2ef5eafa8711e2441bd519eed5d09f8dfef2ecf3, the SickleRegistry address on Base, is vfat's ConnectorRegistry on Ethereum; isWhitelistedTarget reverts there.

### Questions

- Which Wormhole destination chains have ChainParams set at this address (its ChainParamsSet logs)? With none set, bridgeWithExecutor reverts ChainParamsNotConfigured and the card should say the path is dormant until the admin sets one.
- Which contract is vfat's SickleRegistry on Ethereum, and does it whitelist this library at the block (isWhitelistedTarget)? Until shown, it is not established that Sickles can call it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
