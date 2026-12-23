---
id: earlymajority-66f971fd-rotate-signer-before-migrating
format: 2
title: Whitelist and claim signatures depend on a key the owner can replace
status: confirmed
severity: INFORMATIONAL
justification: The owner can replace the stored signing key before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  name: EarlyMajority
  code: verified
  code_url: https://etherscan.io/address/0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35f1dfe43261ac84780467bcd156004403ca41ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: cmp-claim
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/EIP712Common.sol
  says: the claim check compares the recovered address with the stored signing key
  has: if(recoveredAddress != signingKey) revert InvalidSignature();
  lines:
  - 97
  - 98
  for:
  - evidence-1
  - what
- id: cmp-disc
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/EIP712Common.sol
  says: the discount check compares the recovered address with the stored signing key
  has: if(recoveredAddress != signingKey) revert InvalidSignature();
  lines:
  - 116
  - 117
  for:
  - what
- id: mint-hdr
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/EarlyMajority.sol
  says: the whitelist mint runs the discount signature check
  has: function whitelistMint(
  line: 134
  for:
  - what
- id: claim-hdr
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/EarlyMajority.sol
  says: the claim runs the claim signature check
  has: function claim(
  line: 143
  for:
  - what
- id: claim-mod
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/EIP712Common.sol
  says: the claim signature check is this modifier
  has: modifier requiresClaim(
  line: 83
  for:
  - evidence-1
  - what
- id: disc-mod
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/EIP712Common.sol
  says: the discount signature check is this modifier
  has: modifier requiresDiscount(
  line: 102
  for:
  - what
- id: setter
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/EIP712Common.sol
  says: an owner-guarded function replaces the signing key
  has: function setSigningAddress(address newSigningKey) public onlyOwner {
  line: 79
  for:
  - evidence-2
  - justification
  - what
- id: setter-body
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/EIP712Common.sol
  says: the setter writes the signing key
  has: signingKey = newSigningKey;
  line: 80
  for:
  - evidence-2
  - justification
  - what
- id: owner-guard
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/Ownable.sol
  says: the owner guard compares the caller with the owner
  has: if(owner() != msg.sender) revert CallerIsNotTheOwner();
  line: 18
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  fn: owner()(address)
  is: '0x35f1dfe43261ac84780467bcd156004403ca41ab'
  says: the owner reads this address
  for:
  - justification
  - what
- id: owner-code
  code: '0x35f1dfe43261ac84780467bcd156004403ca41ab'
  is: empty
  says: the owner address has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x35f1dfe43261ac84780467bcd156004403ca41ab'
  is: 106
  says: the owner address has sent 106 transactions
  for:
  - notes
- id: key-slot
  storage: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  slot: 10
  is: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: storage slot 10 reads the stored signing key address
  for:
  - what
- id: key-probe-bad
  call: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  data: '0xbece913b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417a53885ab3b9b92a1ecaeb3b2ce5828ecda3115a03e4b35a3c5c80a7b3bac57d4d7bcd20be754855ff4b7aee08d6bd2329494f124a6cad87f35143f51a9b627a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a claim check with a test key's signature reverts with the invalid-signature error
  for:
  - what
- id: key-probe-good
  call: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  data: '0xbece913b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417a53885ab3b9b92a1ecaeb3b2ce5828ecda3115a03e4b35a3c5c80a7b3bac57d4d7bcd20be754855ff4b7aee08d6bd2329494f124a6cad87f35143f51a9b627a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000009da344fb80eb3dd8446d934efe49149f98d988a3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'with slot 10 set to the test key''s address, the same call returns true: slot 10 is what the check compares
    with'
  for:
  - what
- id: key-code
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the stored signing key address has no code
  for:
  - what
- id: key-nonce
  nonce: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: 10
  says: the stored signing key address has sent 10 transactions
  for:
  - what
- id: wl-decl
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/Toggleable.sol
  says: the whitelist switch is this variable
  has: bool public whitelistIsActive = false;
  line: 13
  for:
  - what
- id: wl-guard
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/Toggleable.sol
  says: the whitelist mint requires the whitelist switch
  has: if(!whitelistIsActive) revert WhitelistNotActive();
  line: 29
  for:
  - what
- id: wl-use
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/EarlyMajority.sol
  says: the whitelist mint carries the whitelist switch guard
  has: requireActiveWhitelist
  line: 134
  for:
  - what
- id: wl-read
  call: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  fn: whitelistIsActive()(bool)
  is: true
  says: the whitelist switch reads true
  for:
  - what
- id: cl-decl
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/Claimable.sol
  says: the claim switch is this variable
  has: bool public claimingIsActive = false;
  line: 13
  for:
  - what
- id: cl-guard
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/mason/utils/Claimable.sol
  says: the claim requires the claim switch
  has: if(!claimingIsActive) revert ClaimingNotActive();
  line: 36
  for:
  - what
- id: cl-use
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/EarlyMajority.sol
  says: the claim carries the claim switch guard
  has: requireActiveClaiming
  line: 143
  for:
  - what
- id: cl-read
  call: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  fn: claimingIsActive()(bool)
  is: true
  says: the claim switch reads true
  for:
  - what
- id: name
  source: '0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc'
  file: contracts/EarlyMajority.sol
  says: the contract's name
  has: contract EarlyMajority is
  line: 86
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x66f971fd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner can replace the stored signing key before its account takes real
    code.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim/discount checks compare the recovered address with slot 10 (EIP712Common.sol:97,116; probes), owner-guarded setSigningAddress at :79, and both switches read true."
  claims: "850456640c9ad5b1492a7f62fbe19415b8c267b09c82ceaee77af9f48419b4dc"
related: []
---

## What happens

The whitelist mint and the claim recover an address from the signature and compare it with a stored signing key. The owner can replace that key. The stored key is an address with no code that has sent 10 transactions; the whitelist and claim switches read true.

## Evidence

- [The claim check](https://etherscan.io/address/0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc#code) compares the recovered address with the stored signing key.
- [setSigningAddress](https://etherscan.io/address/0x66f971fdef667cb4eee3caf6d0ef0d2eeca353cc#code) replaces the key and is owner-guarded.

## Reviewer notes

### Mechanism

cmp-claim and cmp-disc compare the recovered address with the stored key; key-probe-bad and key-probe-good show slot 10 (key-slot) is what is compared; setter and owner-guard show who can replace it (owner, owner-code, owner-nonce).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Other signed paths: the declared signature check is the two modifiers read in cmp-claim and cmp-disc; no other path was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
