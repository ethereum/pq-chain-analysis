---
id: ktunecustomcrowdsalekyc-de4f1f39-fixed-signer
format: 2
title: Ended KTune token sale trusts two KYC signers that cannot be replaced
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  name: KTuneCustomCrowdsaleKYC
  code: verified
  code_url: https://etherscan.io/address/0xde4f1f39242e779f4ae6324e06fb30ba3e14e377#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd97a91933f94153cc82312dad0cba83e6f7f61a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new sale with new KYC signers instead of reopening this one if both signers' accounts take real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  file: KTuneCustomCrowdsaleKYC.sol
  line: 425
  has: address signer = ecrecover(hash, v, r, s);
  says: buyImplementation recovers the KYC signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  file: KTuneCustomCrowdsaleKYC.sol
  lines:
  - 426
  - 427
  has: revert("!isKycSigner");
  says: a recovered address not in the KYC signer set reverts the purchase
  for:
  - evidence-1
  - what
- id: set-ctor
  source: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  file: KTuneCustomCrowdsaleKYC.sol
  lines:
  - 377
  - 379
  has: isKycSigner[kycSigners[i]] = true;
  says: the KYC signer set is written in the constructor, its only write
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: signer-listed
  call: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: the signer seen in a real purchase is still in the KYC set
  for:
  - evidence-2
- id: signer-code
  code: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: empty
  says: the KYC signer's account has no code
  for:
  - evidence-2
- id: used-tx
  tx: '0x86f810b831504e63d43d5915b20c5d0510a5cb9fe65e3cd0c57b29dd0713a641'
  to: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  ok: true
  says: a real purchase call to the sale succeeded
  for:
  - evidence-2
- id: used-log
  logs: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  topic: '0x74e336db80b339721548db3209451cf01bd48e4a996e1bcea7f1a2abf8b06070'
  from: 9005265
  to: 9005265
  has: dd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520
  says: the purchase's KycVerified event names this signer
  for:
  - evidence-2
- id: ended
  call: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  fn: hasEnded()(bool)
  is: true
  says: the sale has ended at the block
  for:
  - evidence-3
  - what
- id: window
  source: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  file: KTuneCustomCrowdsaleKYC.sol
  line: 825
  has: block.number <= endBlock
  says: a purchase needs the block to be inside the sale window
  for:
  - what
- id: reopen
  source: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  file: KTuneCustomCrowdsaleKYC.sol
  lines:
  - 1695
  - 1707
  has: endBlock = silverAgeEndBlock = _silverAgeEndBlock;
  says: forceThreePowerAgesBlock, owner-only with no time guard, sets a new end block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  fn: owner()(address)
  is: '0xd97a91933f94153cc82312dad0cba83e6f7f61a9'
  says: the owner is set, not renounced
  for:
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xd97a91933f94153cc82312dad0cba83e6f7f61a9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - what
- id: second-signer
  call: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: true
  says: a second KYC signer, from the constructor arguments, is also listed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: second-signer-code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: the second KYC signer has no code
  for:
  - evidence-2
- id: first-signer
  call: '0xde4f1f39242e779f4ae6324e06fb30ba3e14e377'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: the signer the card names is listed
  for:
  - action
  - justification
  - what
- id: "who-sends"
  source: "0xde4f1f39242e779f4ae6324e06fb30ba3e14e377"
  file: "KTuneCustomCrowdsaleKYC.sol"
  line: 403
  has: "return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);"
  says: "buyTokens acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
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
- who: r-de4f1f39, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: two KYC signers are listed (0xdd5e…0520 and 0x4e31…ab86, both without code); one taking
    code does not stop purchases; say purchases fail only if both signers'' accounts have code; title: the sale
    trusts a fixed set of two KYC signers, not one; justification: purchases need one of two fixed KYC signers;
    only both moving to real code blocks them; action: a new sale is needed only if both KYC signers'' accounts
    take real code (the card was edited after this answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KTuneCustomCrowdsaleKYC: purchases need a signature recovered by ecrecover to one of the KYC signers
    written in the constructor, with no setter and no ERC-1271 path. Moved to fixed-signer (PQ-17), INFORMATIONAL:
    it breaks only if the signers'' accounts take real code. The sale has ended, and the owner (live, no code) can
    reopen it with forceThreePowerAgesBlock, so it is dormant. Corrections from the refuter: the constructor listed
    two KYC signers (0xdd5e...0520 and 0x4e31...ab86, both listed and without code), so the title, What happens,
    justification, action and evidence now speak of two signers and of purchases stopping only if both move to real
    code.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at line 425 against isKycSigner, set only in the constructor (377-379) with two code-less signers; ended sale reopenable by owner via forceThreePowerAgesBlock"
  claims: "bd46423cc17f8d2d4bfd42b35963c9587634608def4cc67ebb13b6062dff0050"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A signed purchase is a refused act (paid in the same call); the sale ended and only a live owner reopens it; the KYC set is constructor-only and both signers have no code; all 18 checks pass."
  claims: "5763be257bd43860e0841f947cdd51b71d6ca0cbfcbccfff9e8edc6903db61d7"
related: []
---

## What happens

This token sale sells only to buyers with a signature from one of two KYC signers set at deployment; nothing changes them. The sale has ended, and its owner can reopen it by moving the end block. If both signers' accounts then have real code, every purchase fails. Buyers cannot make it vouch.

## Evidence

- [buyImplementation](https://etherscan.io/address/0xde4f1f39242e779f4ae6324e06fb30ba3e14e377#code) recovers the KYC signature with ecrecover and accepts only signers written in the constructor.
- Both KYC signers, one of which approved a purchase in [this transaction](https://etherscan.io/tx/0x86f810b831504e63d43d5915b20c5d0510a5cb9fe65e3cd0c57b29dd0713a641), are listed and have no code.
- The [owner](https://etherscan.io/address/0xd97a91933f94153cc82312dad0cba83e6f7f61a9) can move the ended sale's end block forward with forceThreePowerAgesBlock.

## Reviewer notes

### Mechanism

buyTokens and buyTokensFor call buyImplementation, which hashes the buyer data with sha256, recovers the signer with ecrecover (line 425) and reverts unless isKycSigner[signer] (line 426). isKycSigner is written only in KYCBase's constructor (lines 377-379); no other function writes it, so the set cannot change. The fallback reverts, so every purchase needs this signature. The sale is phase 3, unpaused, with endBlock 9,036,550 in the past, so isValidPurchase (line 825) fails today. forceThreePowerAgesBlock (onlyOwner, no time guard, lines 1695-1707) sets endBlock anew; the owner is an account without code, so the sale can reopen. A read of the token's mint from the sale's address succeeds at the block. Under EIP-8151 a KYC signer whose account takes real code recovers nothing, and purchases revert. The constructor listed two KYC signers (0xdd5e...0520 and 0x4e31...ab86, deploy tx 0x6c10520a...); both are listed and have no code at the block. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a setter for the KYC signer set: isKycSigner is written only in the constructor (line 379).
- Ruled out: a later recheck of a signature another party relied on: the signature is checked in the same call that buys.
- Ruled out: a closed path: the sale ended, but the owner can reopen it with forceThreePowerAgesBlock and is a live account without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
