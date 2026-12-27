---
id: ethbridge-3265bf56-fixed-signer
format: 2
title: ZIG bridge locks its tokens for good if its fixed signer moves to real code
status: candidate
severity: CRITICAL
justification: The bridged ZIG would stay stuck for good if the signer migrates; no function or upgrade can replace
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  name: EthBridge
  code: verified
  code_url: https://etherscan.io/address/0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the signer's account free of real code, or first sign releases of the locked tokens to a new bridge
  whose signer can be replaced.
evidence_level: source
checks:
- id: immutable
  source: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  file: contracts/Bridge.sol
  line: 8
  has: address immutable private bridgeOwner;
  says: the trusted signer is an immutable, fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  file: contracts/Bridge.sol
  lines:
  - 15
  - 17
  has: bridgeOwner = msg.sender;
  says: the constructor sets the signer to the deployer
  for:
  - evidence-1
  - justification
  - what
- id: require-owner
  source: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  file: contracts/Bridge.sol
  lines:
  - 26
  - 28
  has: require(_signer == bridgeOwner, "BadSigner");
  says: convertFrom, open to any caller, requires the recovered signer to be bridgeOwner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  file: contracts/Bridge.sol
  line: 80
  has: return ecrecover(messageHash, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - evidence-1
  - what
- id: release
  source: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  file: contracts/Bridge.sol
  line: 35
  has: IERC20(_token).transfer(_sender, _amount);
  says: a passing release pays the token amount to the address named in the signed params
  for:
  - action
  - what
- id: deposit-from
  source: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  file: contracts/Bridge.sol
  line: 20
  has: IERC20(_token).transferFrom(msg.sender, address(this), _amount);
  says: convertTo pulls the depositor's own tokens into the bridge
  for:
  - what
  - whose
- id: deposit-log
  logs: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  topic: '0xf23d010e1e3c208301131784483bae283b311f52307b8032670a723886a6d6dd'
  from: 23829094
  to: 23829094
  has: 9634d2780b43cb71068f78cbd5019ea018bcb161
  says: the latest deposit, of ZIG, came from an account other than the signer
  for:
  - whose
- id: deposit-tx
  tx: '0xa6f8735f2dcddf2c22f1cdd522ae0abaa3861363e35d005a71e297b8e2b258db'
  to: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  ok: true
  says: a user's deposit transaction to the bridge succeeded
  for:
  - whose
- id: zig
  call: '0x7bebd226154e865954a87650faefa8f485d36081'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  is: '37524667121103135770089428'
  says: the bridge holds about 37.5 million ZIG
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  fn: getOwner()(address)
  is: '0x3bcd9E57ab8f5E46947811e07212a27eD00A41F6'
  says: the fixed signer at the block
  for:
  - notes
- id: owner-eoa
  code: '0x3bcd9e57ab8f5e46947811e07212a27ed00a41f6'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: owner-live
  nonce: '0x3bcd9e57ab8f5e46947811e07212a27ed00a41f6'
  is: 395
  says: the signer's account has sent 395 transactions
  for:
  - notes
- id: no-proxy
  storage: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: migr-tx
  tx: '0x2d781e06bb816b3941d973e122bcc11a25c08c1b7d3fc235f858b41e95912bd6'
  to: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  ok: true
  says: the signer key's transaction to the earlier bridge succeeded
  for:
  - evidence-2
- id: migr-log
  logs: '0x7bebd226154e865954a87650faefa8f485d36081'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 13418041
  to: 13418041
  has: a684bc8bd5b130c2c32516a521ca3334951727c8
  says: in that block ZIG moved from the earlier bridge 0xa684bc8b... (to this bridge)
  for:
  - evidence-2
- id: nonce-before
  call: '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  fn: getCurrentNonce()(uint256)
  is: '0'
  at: 13418041
  says: no convertTo deposit had happened when the 24.96M ZIG arrived
  for:
  - evidence-2
- id: bal-after
  call: '0x7bebd226154e865954a87650faefa8f485d36081'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35'
  is: '24956861756222289813896216'
  at: 13418041
  says: the bridge held 24.96M ZIG right after that transfer
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3265bf56, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: about 24.96M of the 37.52M ZIG was moved in from the operator''s earlier bridge 0xa684bc8b...
    by the signer''s own release (tx 0x2d781e06..., block 13,418,041), not sent by users with convertTo; say the
    ZIG backs bridged tokens, two thirds moved from the earlier bridge; what-1: ''ZIG that users locked here'' is
    wrong for the same reason; it should say the bridge holds ZIG escrowed for bridged tokens, most of it moved
    from its earlier bridge (the card was edited after this answer)'
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: A bridge that pays out ZIG only on releases signed by bridgeOwner, an immutable key. Anyone sends
    a release, so users cannot make the key vouch, and nothing replaces it or upgrades the contract: third-party
    and CRITICAL, 37.5 million ZIG would lock. The refuter agreed on the rating and objected to one fact: 24.96
    million ZIG came from the earlier bridge in one transfer, not from users'' deposits here. I corrected the text
    and took over its four checks.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: convertFrom, open to anyone, requires ecrecover to equal the immutable bridgeOwner and is the only exit; the bridge holds 37,524,667 ZIG at the block"
  claims: "b6a3c50dba31d3ccec96d9d3bb657e7c294a51314310087406f01997089cdb9e"
- who: "reader-192, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: convertFrom, open to anyone, requires ecrecover to equal the immutable bridgeOwner and is the only exit; the bridge holds 37,524,667 ZIG at the block"
  claims: "15320fd59196380ccbcb6cb734f1aecb8e86ec230110ae404da2c9d6d5d0f9a3"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: all 18 checks pass; convertFrom pays only on the immutable bridgeOwner signature, and the bridge holds the escrowed ZIG."
  claims: "15320fd59196380ccbcb6cb734f1aecb8e86ec230110ae404da2c9d6d5d0f9a3"
related: []
---

## What happens

This bridge holds the ZIG behind tokens bridged to other chains, and pays it out when a key fixed at deployment signs the release. Anyone may send a release, so users submit the key's signatures and cannot make it vouch; if its account takes real code, releases fail for good.

## Evidence

- [convertFrom](https://etherscan.io/address/0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35#code) has no caller check and pays only if the recovered signer equals bridgeOwner, set once in the constructor.
- The [bridge holds](https://etherscan.io/token/0x7bebd226154e865954a87650faefa8f485d36081?a=0x3265bf56ab6c2e3cb39bb0b1bf41307ed87bfa35) 37,524,667 ZIG: 24,956,861 came from an earlier bridge, the rest later.

## Reviewer notes

### Mechanism

convertFrom (Bridge.sol, lines 26-38) has no caller gate. It recovers the signer of the params with ecrecover (_decodeSignature, line 80), requires it to equal the immutable bridgeOwner (line 28), which the constructor sets to the deployer (lines 15-17), then transfers the named token amount to the address in the params (line 35). No function writes bridgeOwner, the contract has no other token exit, no ERC-1271 path, is not a proxy and has no upgrade function. Tokens enter through convertTo (line 20), which pulls them from the caller; 24.96 million ZIG came in one transfer from the earlier bridge 0xa684bc8b, sent by the signer in block 13,418,041. At the block bridgeOwner is 0x3bcd9e57ab8f5e46947811e07212a27ed00a41f6, an account with no code and 395 transactions; currentNonce is 63, the last deposit was on 2025-11-18. If that account takes real code and does not vouch in each release transaction, every release fails and the ZIG held stays locked; the users who send releases cannot make it vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _decodeSignature (lines 52-81) only calls ecrecover.
- Ruled out: an owner sweep or other exit: the only token transfer out is in convertFrom (line 35); the code has no other function that moves tokens.
- Ruled out: an update path: the EIP-1967 implementation slot is empty, the code has no upgradeTo, and bridgeOwner is immutable.
- Ruled out: signature-rechecked (PQ-15): the ruling of 2026-12-19 on bridge messages a user submits from a fixed key files them under this pattern with unfixed third-party, rated by the CRITICAL row when no update path exists.
- Ruled out: other tokens held: only the ZIG balance was read; the first and last deposits were ZIG, the 61 in between were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
