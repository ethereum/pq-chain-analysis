---
id: personalbotvault-8cd055e9-fixed-signer
format: 2
title: 'PersonalBotVault order signer must not move to real code: it is fixed'
status: candidate
severity: INFORMATIONAL
justification: Works until the signer moves to real code; nothing can replace it, but the owner trades directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  name: PersonalBotVault
  code: verified
  code_url: https://etherscan.io/address/0x8cd055e9642f92021b75fe3098f6556a89648f98#code
  copies: 12
  family: 13627ae6d4302ec3107b9e705d2dab5d
  upgradeable: 'no'
  admin: '0xfffbed6df8f0a624dfa821a9e3bb9c51bd05f8da'
value:
  usd: 1805
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer account free of real code, or deploy a new vault with a new signer and withdraw from this
  one before it moves.
evidence_level: source
checks:
- id: recover
  source: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  file: contracts/PersonalBotVault.sol
  lines:
  - 67
  - 73
  has: if (signer_ == signer) {
  says: isValidSignature recovers the hash and approves it only when the stored signer signed it
  for:
  - evidence-1
  - justification
  - what
- id: no-setter
  source: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  file: contracts/PersonalBotVault.sol
  line: 34
  has: signer = signer_;
  says: the signer is written in the constructor; no other line writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exchange
  source: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  file: contracts/PersonalBotVault.sol
  lines:
  - 51
  - 55
  has: function exchangeOpenSea(address openSeaExchange, bytes calldata _calldata, uint256 value) external onlyOwner
    {
  says: the owner can call the exchange directly without a signature
  for:
  - justification
  - what
- id: withdraw
  source: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  file: contracts/PersonalBotVault.sol
  lines:
  - 57
  - 65
  has: wrappedEther.transfer(owner, balance);
  says: the owner withdraws WETH and NFTs to itself without a signature
  for:
  - action
  - justification
  - what
  - whose
- id: factory
  source: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  file: contracts/PersonalBotVault.sol
  lines:
  - 84
  - 96
  has: PersonalBotVault vault = new PersonalBotVault(
  says: a vault is deployed with a signer chosen by its owner
  for:
  - action
- id: signer-slot
  call: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  fn: signer()(address)
  is: '0xfEAB427B94f59a84EE39e087Fe357d9f19be69F6'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: owner
  call: '0x8cd055e9642f92021b75fe3098f6556a89648f98'
  fn: owner()(address)
  is: '0xFFFBEd6Df8F0A624dFa821a9e3BB9c51Bd05f8DA'
  says: the vault's owner, a different account from the signer
  for:
  - whose
- id: signer-code
  code: '0xfeab427b94f59a84ee39e087fe357d9f19be69f6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8cd055e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PersonalBotVault (verified): its ERC-1271 isValidSignature accepts only an ECDSA signature recovering
    to the signer fixed in the constructor (line 34), no setter or upgrade; the signer (0xfeab…69f6) differs from
    the owner (0xfffb…f8da), and every direct function is onlyOwner, so the signer has no direct path. Re-rated
    LOW -> INFORMATIONAL PQ-17 (migration notice). Holds 1 WETH with an unlimited allowance to the OpenSea conduit;
    no call in 90 days but never retired. Candidate: who holds the signer key. Refuter agreed; no correction by
    the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (PersonalBotVault.sol:67-73) accepts only signer, written only in the constructor (line 34); signer differs from owner and has no code"
  claims: "18b9d81c197994efd028dba17ebabb11fc4b4c0db04f3a007fba2893a647d346"
related: []
---

## What happens

This vault approves marketplace orders through ERC-1271 when the hash is signed by its signer, set once at deployment. If that signer's account takes real code, the vault approves no signed order; an EIP-7702 delegation keeps working. The owner can still trade and withdraw directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x8cd055e9642f92021b75fe3098f6556a89648f98#code) recovers the hash and accepts only the stored signer, which no function sets after the constructor.

## Reviewer notes

### Mechanism

isValidSignature (lines 67-73) recovers hash_ with ECDSA and returns the ERC-1271 magic value only when the result equals the storage variable signer. signer is written only in the constructor (line 34); no function writes it, and the contract has no proxy or upgrade path. At block 26,438,999 signer() is 0xfEAB427B94f59a84EE39e087Fe357d9f19be69F6, an account without code, distinct from owner() 0xFFFBEd6Df8F0A624dFa821a9e3BB9c51Bd05f8DA. The vault holds 1 WETH and has given the OpenSea conduit an unlimited WETH allowance. The immutable owner can call exchangeOpenSea (lines 51-55) and withdraw / withdrawAsset (lines 57-65) without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature has none (lines 67-73).
- Ruled out: a direct path for the signer itself: the owner's direct calls (exchangeOpenSea, withdraw) belong to the owner, a different account from the signer, so they do not stand in for the signer's own signature.
- Ruled out: a setter or upgrade: the only owner setter is updateOpenSeaData (lines 45-49), which changes the conduit, not the signer; the contract is not a proxy.

### Questions

- Who holds the signer key 0xfEAB427B94f59a84EE39e087Fe357d9f19be69F6 (it has sent no transaction) and whether its signed orders are still used: the vault had no calls in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
