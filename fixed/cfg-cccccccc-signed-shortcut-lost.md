---
id: cfg-cccccccc-signed-shortcut-lost
format: 2
title: CFG holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Signed delegation stops for a holder that moves to real code; a direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcccccccccc111a3d376dacad7da330fe751cd9ea'
  name: CFG
  code: verified
  code_url: https://etherscan.io/address/0xcccccccccc111a3d376dacad7da330fe751cd9ea#code
  copies: 3
  family: 10b244a115438bcd51ac5d5a56c2b713
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate with a direct delegate call, not a signed delegation, once their accounts take
  real code.
evidence_level: bytecode
checks:
- id: dwssel
  selector: '0xcccccccccc111a3d376dacad7da330fe751cd9ea'
  fn: delegateWithSig((address,uint256,uint256),(uint8,bytes32,bytes32))
  says: the code has a signed delegation function whose arguments name no delegator
  for:
  - evidence-1
  - justification
  - what
- id: dwsecdsa
  bytecode: '0xcccccccccc111a3d376dacad7da330fe751cd9ea'
  has: 5afa158015610dd6573d5f5f3e3d5ffd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe001519150506001600160a01b038116610e41576040517f8baa579f00000000000000000000000000000000000000000000000000000000815260040160405180910390fd
  says: delegateWithSig calls ecrecover with all gas and reverts with InvalidSignature when no address comes back
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatesel
  selector: '0xcccccccccc111a3d376dacad7da330fe751cd9ea'
  fn: delegate(address)
  says: a holder can delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit
  bytecode: '0xcccccccccc111a3d376dacad7da330fe751cd9ea'
  has: 876001600160a01b0316036114cf576001935050505061070e565b5050505b6001600160a01b0384163b1561070e57
  says: the permit signature routine accepts an ECDSA match, else asks an owner with code through the ERC-1271 call
    that follows
  for:
  - evidence-2
  - what
- id: supply
  call: '0xcccccccccc111a3d376dacad7da330fe751cd9ea'
  fn: totalSupply()(uint256)
  is: '115000000000000000000000000'
  says: 115,000,000 CFG are issued at this address
  for:
  - notes
- id: name-src
  source: '0xcccccccccc111a3d376dacad7da330fe751cd9ea'
  file: src/CFG.sol
  line: 8
  has: contract CFG is DelegationToken, ICFG {
  says: the verified source names the contract CFG
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cccccccc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts (Code: verified): the dossier''s tool read gives verified=false and no source for this
    address (only one of the family''s 3 codes is verified); the card should show Code: bytecode with the bytecode
    page, matching its evidence level bytecode, and say Contract name Centrifuge from name() rather than unnamed
    (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. Centrifuge''s CFG token checks permit with ECDSA and
    then asks an owner with code through ERC-1271, but delegateWithSig names no delegator and recovers whoever signed
    with ecrecover only, so a holder that moves its account to code loses signed delegation while a direct delegate
    call still works; it breaks only on the holder''s own migration, so the old LOW becomes an INFORMATIONAL migration
    notice. The refuter objected that the code was not verified; Blockscout shows it verified and verify.py accepts
    the fact, so I kept code: verified. The card check then found contract.name empty, so I added a check of src/CFG.sol
    line 8 naming the contract CFG. It stays a candidate.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: delegateWithSig recovers its delegator with ecrecover alone, no ERC-1271 branch (DelegationToken.sol:45-46), while delegate(address) stays; all six node checks ok"
  claims: "9345cfedf1edaa7be80c123c1550f898d62da01ad2692aa6be8b1ec9fcb8bf00"
related: []
---

## What happens

This CFG token lets a holder pick who votes with its tokens by a signed message, whose signer is recovered with ECDSA alone. A holder whose account takes real code can no longer sign it; it can still call delegate directly. Permit then asks the account's code. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xcccccccccc111a3d376dacad7da330fe751cd9ea#code) of delegateWithSig recovers the delegator with ECDSA and reverts when nothing comes back; it has no other check.
- The same [code](https://etherscan.io/address/0xcccccccccc111a3d376dacad7da330fe751cd9ea#code) has a direct delegate function, and permit asks a holder with code through ERC-1271.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly (the decompiler output as a lead). delegateWithSig((address,uint256,uint256),(uint8,bytes32,bytes32)) builds the EIP-712 digest, calls the ecrecover precompile with all gas (offset 0xdc6), reverts with InvalidSignature() (0x8baa579f) when the recovered address is zero, then increments delegationNonce of the recovered address, requires it to equal the signed nonce, and moves that address's voting power to the signed delegatee. The delegator is not an argument: whoever recovers is the delegator, and there is no ERC-1271 branch. Under EIP-8151 a holder with real code recovers nothing, so the call reverts. delegate(address) (0x5c19a95c) does the same for msg.sender with no signature. Both permit functions go through a signature routine (offset 0x14b5) that compares the ECDSA result with the owner and, when it differs and the owner has code, staticcalls isValidSignature (0x1626ba7e), so permit keeps working for an account whose code answers ERC-1271; approve stays as the direct path. totalSupply at the block is 115,000,000 CFG.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path in delegateWithSig: the bytes from the recovery to the zero-address revert hold none, and the next step uses the recovered address directly.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount breaks at activation.
- Ruled out: the family's replay 0x69730699…c304 runs at the copy 0xcccccccccc33d538dbc2ee4feab0a7a1ff4e8a94, whose runtime code differs from this address's, under an unnamed root selector 0xda64f0f7: not cited.
- Ruled out: not in use: the dossier counts no calls to this address in the 90 days to the block, but it has 115,000,000 tokens issued to holders not read here, so it is not shown retired.

### Questions

- The code is unverified here; which team deployed this second CFG token (label: deployed by Centrifuge: Deployer), and is it still in use? No call or source check names the team, so the project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
