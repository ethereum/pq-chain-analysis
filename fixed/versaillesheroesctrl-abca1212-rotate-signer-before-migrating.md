---
id: versaillesheroesctrl-abca1212-rotate-signer-before-migrating
format: 2
title: Versailles Heroes signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  name: VersaillesHeroesCtrl
  code: verified
  code_url: https://etherscan.io/address/0xabca1212ff3c5b08936c15d9bbc02f7077e998b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4931018ca898f2c990323c56c543cb661a08a238'
value:
  usd: 50
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: check
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 108
  - 113
  has: require(signerTemp == _signer, "signer not match");
  says: checkSigner recovers the signature and requires the given signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  line: 120
  has: checkSigner(hash, _rsv, signer);
  says: claimFreeHero checks the stored signer
  for:
  - what
- id: withdraw
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  line: 208
  has: checkSigner(hash, _rsv, signer);
  says: withdrawMOH checks the stored signer
  for:
  - what
- id: setter
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 87
  - 89
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  fn: signer()(address)
  is: '0xe3a0a514114b2955b747cc521e406e2c0414af22'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xe3a0a514114b2955b747cc521e406e2c0414af22'
  is: empty
  says: the signer has no code yet
  for:
  - what
- id: owner
  call: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  fn: owner()(address)
  is: '0x4931018ca898f2c990323c56c543cb661a08a238'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  nonce: '0x4931018ca898f2c990323c56c543cb661a08a238'
  is: 137
  says: the owner is a live account that has sent transactions
  for:
  - justification
- id: paused
  call: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abca1212-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: claimFreeHero, purchaseHero, purchaseWeapon, upgradeHero, withdrawMOH and withdrawVRH call checkSigner(hash,
    rsv, signer) (lines 108-113), which recovers an eth_sign signature with ECDSA and requires the result to equal
    the stored signer. setSigner (lines 87-89) is onlyOwner. At the block the signer is an account without code
    and the owner is an account without code that has sent 137 transactions; the contract is not paused. INFORMATIONAL
    PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms all six functions (claimFreeHero, purchaseHero, purchaseWeapon, upgradeHero, withdrawMOH, withdrawVRH) call checkSigner with the stored signer via ECDSA recover, setSigner is onlyOwner with a live EOA owner, signer has no code; correctly PQ-17 INFORMATIONAL."
  claims: "df7b7322ca2cce868160e7467e71e946427de3068462e40736b4ba754a8a327d"
related: []
---

## What happens

Free hero claims, hero and weapon purchases, hero upgrades and MOH and VRH withdrawals need an ECDSA signature from one stored signer key. If that key's account takes real code, these calls fail; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [checkSigner](https://etherscan.io/address/0xabca1212ff3c5b08936c15d9bbc02f7077e998b0#code) recovers the signature with ECDSA and requires it to match the stored signer; setSigner (owner only) replaces it.

## Reviewer notes

### Mechanism

claimFreeHero, purchaseHero, purchaseWeapon, upgradeHero, withdrawMOH and withdrawVRH call checkSigner(hash, rsv, signer) (lines 108-113), which recovers an eth_sign signature with ECDSA and requires the result to equal the stored signer. setSigner (lines 87-89) is onlyOwner. At the block the signer is an account without code and the owner is an account without code that has sent 137 transactions; the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkSigner has none (lines 108-113).
- Ruled out: a fixed gas amount: the recovery uses the ECDSA library's ecrecover with all gas.
- Ruled out: the marketplace buy path checks the seller's own order signature (lines 256-264); that is a separate issue of the seller, not this signer notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
