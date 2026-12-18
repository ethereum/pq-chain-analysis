---
id: pokergold-124c7e65-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims rest on a stored signer that stops counting once its account takes real code; the owner can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  name: PokerGold
  code: verified
  code_url: https://etherscan.io/address/0x124c7e650d4e8022d5361d4fed4f3816031e8c7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ce3fa269bfaa3a61374c4c0a41ba1354a13cd99'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call changeSigner with a new signer before the current signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  file: contracts/PokerGold.sol
  lines:
  - 19
  - 19
  has: contract PokerGold is ERC20, Ownable, ReentrancyGuard {
  says: the contract is PokerGold
  for:
  - name
- id: fn
  source: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  file: contracts/PokerGold.sol
  lines:
  - 42
  - 42
  has: require(verifySignature(salt_, value_, signature_), "invalid signature");
  says: claimGold requires verifySignature
  for:
  - justification
  - what
- id: recover
  source: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  file: contracts/PokerGold.sol
  lines:
  - 48
  - 51
  has: return (ECDSA.recover(message, signature_) == signer);
  says: verifySignature recovers with ECDSA and compares to signer; the whole function is these lines
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  file: contracts/PokerGold.sol
  lines:
  - 53
  - 55
  has: function changeSigner(address signer_) external onlyOwner{
  says: changeSigner replaces the signer and is owner-only
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  fn: owner()(address)
  is: '0x9CE3fA269BfAA3A61374C4c0a41ba1354a13Cd99'
  says: the owner address
  for:
  - action
  - justification
  - what
- id: sgn
  storage: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  slot: '0x8'
  is: '0x000000000000000000000000ef1e55e9795ad0d1c39bdc18c6de0708072ba1a1'
  says: the signer slot holds the signer address followed by a zero pause flag
  for:
  - action
  - what
- id: scode
  code: '0xef1e55e9795ad0d1c39bdc18c6de0708072ba1a1'
  is: empty
  says: the signer account has no code
  for:
  - action
  - what
- id: snonce
  nonce: '0xef1e55e9795ad0d1c39bdc18c6de0708072ba1a1'
  is: 0
  says: the signer account has sent no transactions
  for:
  - what
- id: flag
  source: '0x124c7e650d4e8022d5361d4fed4f3816031e8c7e'
  file: contracts/PokerGold.sol
  lines:
  - 25
  - 26
  has: bool contractPaused;
  says: the pause flag is declared right after the signer, so it shares its slot
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x124c7e65, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: owner-only digGold mints directly, so this is signed-shortcut-lost (PQ-19), not PQ-17;
    card should name the direct twin'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: claimGold mints when the signature recovers to a stored signer, which only
    the owner replaces with changeSigner; the refuter disagreed that the owner-only digGold mint makes it a signed
    shortcut of the owner (PQ-19): the reader keeps PQ-17 because the stored signer is a different account (no code,
    nonce 0) from the owner (nonce 19), so the signer has no direct twin; kept for the verifier to judge.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimGold requires verifySignature (l.42), whose whole body compares ECDSA.recover to signer (l.48-51); changeSigner is onlyOwner; signer slot 0x8 high byte shows pause false."
  claims: "28f9cc50a750266a23689ad9459ad9e77608bf0e3277a84cd10cf09b76b08efe"
related: []
---

## What happens

claimGold mints when the signature recovers to the stored signer. Once that account has real code it no longer matches; the owner can replace it. The signer has no code and has sent nothing; the pause flag reads false.

## Evidence

- [verifySignature](https://etherscan.io/address/0x124c7e650d4e8022d5361d4fed4f3816031e8c7e#code) recovers with ECDSA and compares to the stored signer.

## Reviewer notes

### Mechanism

fn: claimGold calls verifySignature. recover: the recovered address must equal the stored signer. set, owner: changeSigner is owner-only and the owner is read. sgn, scode, snonce: the signer slot, its code and its nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: recover shows only the ECDSA comparison in verifySignature (lines 48-51).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
