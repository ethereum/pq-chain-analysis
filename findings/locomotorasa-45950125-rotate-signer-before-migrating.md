---
id: locomotorasa-45950125-rotate-signer-before-migrating
format: 2
title: Mint signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed mint works until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  name: LocomotorasA
  code: verified
  code_url: https://etherscan.io/address/0x45950125338c635aaaa85a7c55b16dd617639d33#code
  copies: 1
  upgradeable: 'no'
  admin: '0x206795e06cb6d4fe633f5eed0449a36edf7aba16'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the allowance signer with setAllowancesSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  file: contracts/Locomotoras-A.sol
  line: 27
  has: contract LocomotorasA is
  says: the contract is named LocomotorasA
  for:
  - name
- id: ecdsa
  source: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  file: contracts/SignedAllowance.sol
  line: 90
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the recovered address must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  file: contracts/Locomotoras-A.sol
  lines:
  - 295
  - 296
  has: function setAllowancesSigner(address newSigner) external onlyOwner
  says: only the owner replaces the allowance signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: salesrc
  source: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  file: contracts/Locomotoras-A.sol
  line: 70
  has: require (saleState, "Presale not active");
  says: the signed mint requires the sale flag
  for:
  - what
- id: capsrc
  source: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  file: contracts/Locomotoras-A.sol
  line: 80
  has: require(totalSupply() + qty <= MAX_ITEMS, ">MaxSupply");
  says: the signed mint requires supply plus quantity within the cap
  for:
  - what
- id: signer
  call: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  fn: allowancesSigner()(address)
  is: '0x447ecF100A442A9F759507296631D89495c546Be'
  says: the stored signer
  for:
  - action
  - what
- id: owner
  call: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  fn: owner()(address)
  is: '0x206795e06CB6d4Fe633f5EeD0449A36EdF7ABA16'
  says: the owner address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale
  call: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  fn: saleState()(bool)
  is: true
  says: the sale flag is true
  for:
  - what
- id: supply
  call: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  fn: totalSupply()(uint256)
  is: '796'
  says: supply read
  for:
  - what
- id: cap
  call: '0x45950125338c635aaaa85a7c55b16dd617639d33'
  fn: MAX_ITEMS()(uint256)
  is: '2345'
  says: cap read
  for:
  - what
- id: signercode
  code: '0x447ecf100a442a9f759507296631d89495c546be'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x447ecf100a442a9f759507296631d89495c546be'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: ownercode
  code: '0x206795e06cb6d4fe633f5eed0449a36edf7aba16'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x45950125, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter agreed,
    no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim is read: ecdsa line 90, onlyOwner setter, saleState true, supply 796 below cap 2345 at mint lines 70/80; no isValidSignature path in source"
  claims: "edc3b267d445c64372e526be34409ee609dcce51203fa67f960062642c5b572e"
related: []
---

## What happens

Signed mints go through only if the signature recovers to the stored allowance signer with ECDSA; the sale is on and supply is below the cap. If the signer's account took real code, its signatures would stop being accepted; the owner can set a new signer.

## Evidence

- [The mint check](https://etherscan.io/address/0x45950125338c635aaaa85a7c55b16dd617639d33#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [The owner-only setter](https://etherscan.io/address/0x45950125338c635aaaa85a7c55b16dd617639d33#code) replaces the signer; the owner address has no code.

## Reviewer notes

### Mechanism

ecdsa: the recovered address must equal the stored signer, with no other path. setter: only the owner can replace the signer. salesrc and sale: the mint requires the sale flag, which reads true. supply, cap and capsrc: supply is below the cap that mint requires. signercode and signernonce: the signer has no code and has sent no transaction. owner and ownercode: the owner has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: ecdsa shows the recovery is compared with the signer directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
