---
id: dreamnodream-74ddd6b3-rotate-signer-before-migrating
format: 2
title: Presale signer account must rotate before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale is off now; a signer on real code would stop counting, and the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  name: DreamNoDream
  code: verified
  code_url: https://etherscan.io/address/0x74ddd6b3af3997aec8288860d996b710a37bc950#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d0e03315d5e86a23eb643770008b331e77ef7c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before moving its account to real code.
evidence_level: source
checks:
- id: name
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  line: 16
  has: contract DreamNoDream is
  says: the contract is named DreamNoDream
  for:
  - name
- id: recover
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  lines:
  - 318
  - 319
  has: presaleSignerAddress ==
  says: the stored signer is compared with the address recovered by ECDSA from the signature
  for:
  - evidence-1
  - justification
  - what
- id: presale-gate
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  line: 331
  has: require(isPresaleActive, "PRESALE_IS_NOT_ACTIVE");
  says: presaleMint needs the presale flag
  for:
  - notes
- id: setstate
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  lines:
  - 263
  - 268
  has: function setPresaleState(bool _saleActiveState) external onlyOwner
  says: setPresaleState, owner only, sets the presale flag
  for:
  - what
- id: setter
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  lines:
  - 301
  - 306
  has: function setPresaleSignerAddress(address _presaleSignerAddress)
  says: setPresaleSignerAddress replaces the signer and is owner only
  for:
  - action
  - justification
  - what
- id: presale-off
  call: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  fn: isPresaleActive()(bool)
  is: 'false'
  says: the presale flag is false at the block
  for:
  - justification
  - what
- id: owner
  call: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  fn: owner()(address)
  is: '0x0d0E03315d5E86a23eb643770008B331e77ef7c8'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: stored
  storage: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  slot: '0xd'
  is: '0x000000000000000000000000d42ea665b113ad65f01910975fcf834155fc80c0'
  says: the stored presale signer is 0xd42e…80c0
  for:
  - what
- id: signer-code
  code: '0xd42ea665b113ad65f01910975fcf834155fc80c0'
  is: empty
  says: the presale signer account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xd42ea665b113ad65f01910975fcf834155fc80c0'
  is: 0
  says: the presale signer has sent no transaction
  for:
  - notes
- id: mint-header
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  line: 325
  has: function presaleMint(
  says: the presale mint function header
  for:
  - what
- id: mint-body
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  lines:
  - 325
  - 366
  has: verifySignerAddress(messageHash, signature)
  says: presaleMint requires the presale flag, a supply limit against the presale cap, and the signer check
  for:
  - what
- id: cap-line
  source: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  file: DreamNoDream.sol
  line: 56
  has: PRESALE_MAX_SUPPLY = 946
  says: the presale cap constant
  for:
  - what
- id: supply
  call: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  fn: totalSupply()(uint256)
  is: '467'
  says: total supply reads 467
  for:
  - justification
  - what
- id: cap
  call: '0x74ddd6b3af3997aec8288860d996b710a37bc950'
  fn: PRESALE_MAX_SUPPLY()(uint256)
  is: '946'
  says: the presale cap reads 946
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x74ddd6b3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Presale is off now; a signer on real code would stop counting, and the owner
    can replace it.; the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (DreamNoDream.sol:325-366) requires isPresaleActive (reads false, owner-settable) and compares presaleSignerAddress with the ECDSA-recovered address (318-319); onlyOwner setter at 301-306."
  claims: "2582d459e4136b0ed626504bd2b26116703698565a86a670d8bdd2de45b579c7"
related: []
---

## What happens

presaleMint compares the stored presale signer with the address ECDSA recovers. The presale flag reads false and total supply reads 467 against a cap of 946; the owner can set the flag. If the signer's account takes real code, its signatures stop counting until the owner sets a new signer.

## Evidence

- [The source](https://etherscan.io/address/0x74ddd6b3af3997aec8288860d996b710a37bc950#code) compares the stored signer with the ECDSA-recovered address.

## Reviewer notes

### Mechanism

presaleMint requires the presale flag (presale-gate, mint-body), then the signature check (recover) against the stored signer (stored). Supply reads below the presale cap (supply, cap). setPresaleSignerAddress replaces the signer, owner only (setter, owner). The signer account has no code and has sent no transaction (signer-code, signer-nonce).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: recover shows ECDSA recovery compared directly with the stored address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
