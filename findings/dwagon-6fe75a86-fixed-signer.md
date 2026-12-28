---
id: dwagon-6fe75a86-fixed-signer
format: 2
title: Dwagon mint signers lock free and allowlist mints if they take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If a mint key takes real code, buyers with its passes lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  name: Dwagon
  code: verified
  code_url: https://etherscan.io/address/0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x925470dcecedb894b294498928806e36ffe69a62'
value:
  usd: 51
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep both mint signer keys free of real code, or deploy a new contract, before reopening the free or allowlist
  mint.
evidence_level: source
checks:
- id: free
  source: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  file: Dwagon.sol
  lines:
  - 2171
  - 2178
  has: if(signerAddressFree != keccak256(
  says: freeMint reverts unless the recovered signer is the stored free-mint signer
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  file: Dwagon.sol
  lines:
  - 2196
  - 2206
  has: if(signerAddressWL != keccak256(
  says: WLMint reverts unless the recovered signer is the stored allowlist signer
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  file: Dwagon.sol
  lines:
  - 2132
  - 2135
  has: signerAddressWL = _signerAddressWL;
  says: the constructor stores both signer keys
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setstep
  source: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  file: Dwagon.sol
  lines:
  - 2249
  - 2251
  has: function setStep(uint _step) external onlyOwner {
  says: the owner can set any sale step
  for:
  - action
  - what
- id: withdraw
  source: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  file: Dwagon.sol
  lines:
  - 2279
  - 2281
  has: function withdraw() external onlyOwner {
  says: the ETH held is sale proceeds that only the owner withdraws
  for:
  - whose
- id: step
  call: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  fn: sellingStep()(uint8)
  is: '3'
  says: the sale is at its public step
  for:
  - what
- id: owner
  call: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  fn: owner()(address)
  is: '0x925470dcecedb894b294498928806e36ffe69a62'
  says: the owner is set
  for:
  - what
- id: ownernonce
  nonce: '0x925470dcecedb894b294498928806e36ffe69a62'
  is: 14
  says: the owner is an account that has sent transactions
  for:
  - what
- id: signerslot
  storage: '0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf'
  slot: '0x9'
  is: '0x000000000000000000000000d88306b19a660836379dab1845624b3a87998917'
  says: the free-mint signer is stored
  for:
  - notes
- id: signercode
  code: '0xd88306b19a660836379dab1845624b3a87998917'
  is: empty
  says: the free-mint signer has no code
  for:
  - notes
- id: "who-sends"
  source: "0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf"
  file: "Dwagon.sol"
  line: 2183
  has: "_mint(msg.sender, _quantity);"
  says: "freeMint acts for its sender: allowlisted buyers send it with the signature"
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
reviews:
- who: r-6fe75a86-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: freeMint (line 2173) and WLMint (line 2201) recover an eth_sign signature over the caller''s address
    with OpenZeppelin ECDSA and revert NotWL unless it equals signerAddressFree or signerAddressWL. The constructor
    (lines 2132-2135) writes both. sellingStep is 3 (public sale) at the block; setStep (owner only, lines 2249-2251)
    can return it to the free or allowlist step. The free signer in storage slot 9 is an account without code. INFORMATIONAL
    PQ-17 under fixed-signer (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms both mint signers are private, set only in the constructor and compared with the ECDSA-recovered address, so a signer taking real code stops that mint; owner can setStep back; INFORMATIONAL PQ-17 fits."
  claims: "14a85f943b0f05e4404099a3d1c490998b62895aca745f2ff465d2c6c93bd5bb"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the free and allowlist signed mints stop (public sale is open); proceeds exit by the owner's withdraw; both signers are constructor-fixed, so third-party."
  claims: "b1c4bda0ae5632904f9ba65c14e62d5764e8a2c10b91a5b9ecbd99676a5942d0"
related: []
---

## What happens

Dwagon's free and allowlist mints accept a buyer only with an ECDSA signature from one of two keys set at deployment. If such a key takes real code, that mint refuses everyone. Allowlisted buyers cannot make it vouch. The contract is in its public sale today; its owner can reopen the signed mints.

## Evidence

- [freeMint and WLMint](https://etherscan.io/address/0x6fe75a8604df7bd2d6ea50460a30921ff60a1aaf#code) compare the recovered signer with keys stored by the constructor.

## Reviewer notes

### Mechanism

freeMint (line 2173) and WLMint (line 2201) recover an eth_sign signature over the caller's address with OpenZeppelin ECDSA and revert NotWL unless it equals signerAddressFree or signerAddressWL. The constructor (lines 2132-2135) writes both. sellingStep is 3 (public sale) at the block; setStep (owner only, lines 2249-2251) can return it to the free or allowlist step. The free signer in storage slot 9 is an account without code. Amended text: allowlisted buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: recover is OpenZeppelin ECDSA with no code check (lines 2173-2178).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that gets all gas.
- Ruled out: the old note's owner as the signer: the recovered address is compared with the two stored signers, not the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
