---
id: memetokenwillgotozero-ff970174-rotate-signer-before-migrating
format: 2
title: Signed mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the stored signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff9701744974d6ae600a97de82de0598c2fd2ad4'
  name: MemeTokenWillGoToZero
  code: verified
  code_url: https://etherscan.io/address/0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0#code
  proxy_of: '0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x296f16a475f305eae5949303995aae8cee3f56c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSignerAddress with a new key before moving the signer's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0'
  file: allowlist.sol
  line: 214
  has: if (signedMessageHash.recover(signature) != signerAddress)
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0'
  file: allowlist.sol
  lines:
  - 343
  - 349
  has: function setSignerAddress(
  says: setSignerAddress stores a new signer
  for:
  - action
  - justification
- id: own
  source: '0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0'
  file: allowlist.sol
  line: 345
  has: public onlyOwner nonReentrant
  says: only the owner can call the setter
  for:
  - action
  - justification
- id: signer
  call: '0xff9701744974d6ae600a97de82de0598c2fd2ad4'
  fn: signerAddress()(address)
  is: '0x296F16a475f305eAE5949303995AaE8CEe3F56C1'
  says: the stored signer
  for:
  - what
- id: owner
  call: '0xff9701744974d6ae600a97de82de0598c2fd2ad4'
  fn: owner()(address)
  is: '0x296F16a475f305eAE5949303995AaE8CEe3F56C1'
  says: the owner is the same account as the signer
  for:
  - notes
- id: nocode
  code: '0x296f16a475f305eae5949303995aae8cee3f56c1'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: cap
  call: '0xff9701744974d6ae600a97de82de0598c2fd2ad4'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply
  for:
  - what
- id: cap2
  call: '0xff9701744974d6ae600a97de82de0598c2fd2ad4'
  fn: MAX_SUPPLY()(uint256)
  is: '1000000000000000000000000000'
  says: the cap equals total supply
  for:
  - what
- id: capline
  source: '0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0'
  file: allowlist.sol
  line: 242
  has: if (totalSupply() + tokensToMint > MAX_SUPPLY)
  says: a mint that goes over the cap reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ff970174, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: mint(uint256) (line 187) is a direct mint of the same act without a signature, so this
    is PQ-19, not PQ-17; what/action: should say the direct full-price mint stays open; also the supply cap currently
    stops both paths'
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the signed mint compares the recovered address with
    one stored signer (no code) that the owner replaces; dormant as read (supply equals the cap); a refuter read
    the public mint (full price, open to buyers, not to the signer) as a PQ-19 twin, but the signer is a backend
    key that cannot call it and the buyers'' direct mint is a different act (priced), so it stays PQ-17.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithFid (allowlist.sol:214) compares recover() with stored signerAddress; signer 0x296f has no code; setter is owner-only; supply equals cap (line 242), stated as dormant."
  claims: "97027f2622f7d50d25ede1e599dadd9086217251fd532795ae73139bca48d751"
related: []
---

## What happens

The signed mint recovers each signature with ECDSA and compares it with one stored signer. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The signer is a plain account today and total supply is at the cap, so minting more reverts.

## Evidence

- [mintWithFid](https://etherscan.io/address/0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0#code) recovers the signature with ECDSA and compares it with signerAddress.

## Reviewer notes

### Mechanism

rec: the signed mint recovers the signature and compares it with the stored signer. signer: the stored signer is the account shown. set and own: the setter replaces it, owner only. nocode and cap show the signer has no code and supply equals the cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: rec shows the comparison is a plain address match with no ERC-1271 branch.
- Ruled out: direct path: the setter in set is owner only, and the owner is the stored signer (check owner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
