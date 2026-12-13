---
id: ownedupgradeabilityproxy-23696914-signed-shortcut-lost
format: 2
title: stkTRU holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Holders who move to real code lose delegation by signature; calling delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23696914ca9737466d8553a2d619948f548ee424'
  name: OwnedUpgradeabilityProxy
  code: verified
  code_url: https://etherscan.io/address/0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d#code
  proxy_of: '0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d'
  copies: 2
  family: a13f18884891c8cb7af6a0a2fd7cdfec
  admin: '0x4f4ac7a7032a14243aebda98ee04a5d7fe293d07'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell stkTRU holders that move their accounts to real code to delegate by calling delegate, not by a signed
  message.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x23696914ca9737466d8553a2d619948f548ee424'
  slot: '0x6e41e0fbe643dfdb6043698bf865aada82dc46b953f754a3468eaa272a362dc7'
  is: '0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d'
  says: the proxy's implementation slot points at the verified StkTruToken code
  for:
  - evidence-3
  - proxy_of
  - what
- id: bysig
  source: '0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d'
  file: VoteToken.sol
  lines:
  - 51
  - 54
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and delegates that signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d'
  file: VoteToken.sol
  lines:
  - 32
  - 34
  has: return _delegate(msg.sender, delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  source: '0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d'
  file: StkTruToken.sol
  line: 470
  has: return "Staked TrueFi";
  says: the token's name is Staked TrueFi
  for:
  - what
- id: stake
  source: '0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d'
  file: StkTruToken.sol
  lines:
  - 269
  - 273
  has: tru.safeTransferFrom(msg.sender, address(this), amount);
  says: stkTRU is minted against TRU each staker sends in, so the stake is the users'
  for:
  - whose
- id: supply
  call: '0x23696914ca9737466d8553a2d619948f548ee424'
  fn: totalSupply()(uint256)
  is: 2103327419918464
  says: stkTRU is outstanding at the block, so holders exist whose votes this governs
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23696914, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Staked TrueFi proxy: delegateBySig recovers with ecrecover only, beside delegate for the caller;
    stkTRU is outstanding at the block, so the path is live. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (bysig); delegate moves the caller's votes (direct); the proxy runs StkTruToken (impl-slot) and stkTRU is outstanding (supply)"
  claims: "efef32b6719897084bd3762a85d8a35ffdb2be3aa3afc170c869fe4b925dd6fd"
related: []
---

## What happens

Staked TrueFi (stkTRU) lets a holder delegate its votes by calling delegate, or by an ECDSA-signed message that anyone submits. A holder whose account takes real code can no longer delegate by signature; a direct delegate call still works, and an EIP-7702 delegation still signs.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d#code) recovers the signer with ecrecover and moves that signer's votes.
- [delegate](https://etherscan.io/address/0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d#code) moves the caller's own votes with no signature.
- The [proxy](https://etherscan.io/address/0x23696914ca9737466d8553a2d619948f548ee424#code) runs that code: its implementation slot holds 0xbfe206c8ecd49751bf7c9c8c1331738fc29f084d.

## Reviewer notes

### Mechanism

The address is a TrustToken OwnedUpgradeabilityProxy that delegatecalls the address stored at slot keccak256("trueUSD.proxy.implementation") (0x6e41...2dc7), not an EIP-1967 slot, which is why the scaffold read no proxy_of. That slot holds 0xbfe2...084d, verified StkTruToken. StkTruToken inherits VoteToken and does not override delegate or delegateBySig. delegateBySig (VoteToken lines 39-55) checks expiry against block.timestamp, builds an EIP-712 digest, recovers the signer with ecrecover, requires a non-zero signer and its next nonce, then calls _delegate(signatory, delegatee). delegate (lines 32-34) calls _delegate(msg.sender, delegatee). _delegate (lines 118-128) requires a non-zero delegatee and moves the delegator's voting weight. No pause flag, window or role guards either path; the only guards are the signature's expiry and the signer's own nonce. Under EIP-8151 a holder whose account has real code recovers to nothing, so delegateBySig reverts for it; calling delegate gives the same result. Nothing is locked. At the block totalSupply is 2,103,327,419,918,464 base units, so holders exist and the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the verified source has no isValidSignature; ecrecover appears once (VoteToken line 51).
- Ruled out: a pause on the signed path: pauseStatus guards stake (StkTruToken line 270), not delegate or delegateBySig.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards all gas; the dossier lists no replays.
- Ruled out: a permit: the token's ERC20 has no signed approval; delegateBySig is the only recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
