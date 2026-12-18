---
id: contract-320ec043-signed-shortcut-lost
format: 2
title: Uninitialized BENTO token lets anyone initialize and lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed delegateBySig path is lost for a holder whose account takes real code; direct delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  code: bytecode
  code_url: https://etherscan.io/address/0x320ec0432cbb4f5ddd755e9564c0eadf305f5723#code
  copies: 2
  family: 64b77960eaf511f8ceeb41c468be763e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to delegate directly; delegateBySig stops working for them.
evidence_level: bytecode
checks:
- id: impl-code
  code: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  is: contract
  bytes: 12662
  says: this address holds 12,662 bytes of contract code
  for:
  - evidence-1
  - what
- id: impl-eip1967
  storage: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty at this address
  for:
  - notes
- id: impl-name
  call: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: name()(string)
  is: ''
  says: no token name is set at this address
  for:
  - what
- id: impl-symbol
  call: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: symbol()(string)
  is: ''
  says: no token symbol is set at this address
  for:
  - what
- id: impl-supply
  call: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: totalSupply()(uint256)
  is: 0
  says: no token supply exists at this address
  for:
  - what
- id: impl-gov
  call: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: gov()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no governance address is set at this address
  for:
  - notes
- id: impl-become
  call: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: _becomeImplementation(bytes)
  args:
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: only the gov may call _becomeImplementation
  says: _becomeImplementation reverts for a non-gov caller at this address
  for:
  - notes
- id: deleg-slot
  storage: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  slot: '0x10'
  is: '0x000000000000000000000000320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  says: the delegator stores this implementation at slot 0x10
  for:
  - evidence-2
  - evidence-3
- id: deleg-impl
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: implementation()(address)
  is: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  says: the delegator reports this address as its implementation
  for:
  - evidence-2
  - evidence-3
- id: deleg-name
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: name()(string)
  is: Sumo Protocol
  says: the delegator's token name is Sumo Protocol
  for:
  - evidence-3
- id: deleg-symbol
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: symbol()(string)
  is: BENTO
  says: the delegator's token symbol is BENTO
  for:
  - evidence-3
- id: deleg-supply
  call: '0x8a727d058761f021ea100a1c7b92536ac27b762a'
  fn: totalSupply()(uint256)
  is: 10325000000000000000000000
  says: the delegator's token has a 10,325,000-token supply
  for:
  - evidence-3
- id: delegate-by-sig
  selector: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: delegateBySig, the row's signed recovery path, is present in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-fn
  selector: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  fn: delegate(address)
  says: delegate, the direct path beside delegateBySig, is present in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init5-open
  call: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  data: '0x6c94522100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000008546573744e616d6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045453594d00000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  is: 0x
  says: 'anyone can call the five-argument initialize at this address: it does not revert'
  for:
  - evidence-2
  - what
- id: init3-open
  call: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  data: '0x1624f6c6000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008546573744e616d6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045453594d00000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  is: 0x
  says: 'anyone can call the three-argument initialize at this address: it does not revert'
  for:
  - evidence-2
  - what
- id: init-direct
  call: '0x000000000000000000000000000000000000beef'
  data: '0x6c94522100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000008546573744e616d6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045453594d00000000000000000000000000000000000000000000000000000000'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x36600060003760006000366000600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af161010052635c19a95c60e01b610140527f00000000000000000000000000000000000000000000000000000000000000cc6101445260206103006024610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af1506318160ddd60e01b6101405260206102006004610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af1506370a0823160e01b610140527f000000000000000000000000000000000000000000000000000000000000beef6101445260206102206024610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af15063587cde1e60e01b610140527f000000000000000000000000000000000000000000000000000000000000beef6101445260206102406024610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af1506060610200f3'
  is: '0x0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000cc'
  says: after anyone initializes, the address has supply and delegate works
  for:
  - evidence-2
  - what
- id: init-sig
  call: '0x000000000000000000000000000000000000beef'
  data: '0x6c94522100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000120000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000008546573744e616d6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045453594d00000000000000000000000000000000000000000000000000000000'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x36600060003760006000366000600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af16101005263c3cda52060e01b610140527f00000000000000000000000000000000000000000000000000000000000000cc610144527f0000000000000000000000000000000000000000000000000000000000000000610164527f00000000000000000000000000000000000000000000000000000000ffffffff610184527f000000000000000000000000000000000000000000000000000000000000001c6101a4527fc81617a618b7e3bb1dae58225936d3ff13520229bf286c7f4af4ac345dd8203b6101c4527f00e1957574e8784d446701fd2ddad68b5d20ef483351b54e6d2452f5c25d449d6101e452602061030060c4610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af15063587cde1e60e01b610140527f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf6101445260206102006024610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af150637ecebe0060e01b610140527f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf6101445260206102206024610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af1506370a0823160e01b610140527f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf6101445260206102406024610140600073320ec0432cbb4f5ddd755e9564c0eadf305f57235af1506060610200f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: after anyone initializes, delegateBySig by a holder works at this address
  for:
  - what
- id: no-1271
  bytecode: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x320ec0432cbb4f5ddd755e9564c0eadf305f5723'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-320ec043, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the address is not locked as the removal says: its initialize functions are open to
    anyone at block 26438999, so anyone can set its name, symbol and supply and use delegateBySig and delegate;
    the PQ-19 finding applies and removing it as not-affected is wrong.; reopened: the empty state and _becomeImplementation
    revert do not close the address; initialize(string,string,uint8,address,uint256) succeeds from any caller and
    makes the token live, so the card should be kept (noting the uninit (the card was edited after this answer)'
- who: reader-134, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BENTO token implementation at 0x320ec0432cbb4f5ddd755e9564c0eadf305f5723: unverified bytecode,
    12,662 bytes. Refuter objected that the removal was wrong because initialize(string,string,uint8,address,uint256)
    succeeds from any caller at the block; reader confirmed the call and corrected the draft to a candidate INFORMATIONAL
    PQ-19 finding (bytecode evidence): delegateBySig and delegate are in the code, no ERC-1271 selector is present,
    and a holder whose account takes real code loses only the signed path while direct delegate works. The delegator
    0x8a727d058761f021ea100a1c7b92536ac27b762a runs this code with its own initialized state and has its own added
    row. Objection resolved by keeping the card; no second refuter started.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: initialize succeeds from any caller and mints supply, delegateBySig and delegate are present, no ERC-1271 selector exists, and the delegator runs this code with its own state; the candidate PQ-19 notice follows from unverified bytecode."
  claims: "b73cf5e252005670e127ba7cd2785a9fd9fff10aa1166e0390c094742f2eb0db"
related: []
---

## What happens

This BENTO token contract is uninitialized: anyone can call initialize to set its name and mint supply. delegateBySig delegates votes on an ECDSA signature; delegate does the same directly. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0x320ec0432cbb4f5ddd755e9564c0eadf305f5723#code): delegateBySig and delegate are present; no ERC-1271 selector is in the 12,662-byte code.
- [initialize](https://etherscan.io/address/0x320ec0432cbb4f5ddd755e9564c0eadf305f5723#code) succeeds from any caller, setting name and minting supply; the delegator 0x8a727d... runs this code.
- [Delegator](https://etherscan.io/address/0x8a727d058761f021ea100a1c7b92536ac27b762a#code): name Sumo Protocol, symbol BENTO, totalSupply 10,325,000; implementation() is this address.

## Reviewer notes

### Mechanism

The code at this address is an uninitialized BENTO token implementation (12,662 bytes, no verified source). Its initialize(string,string,uint8,address,uint256) succeeds from any caller at the block, setting name, symbol, decimals and minting the initial supply, after which delegateBySig and delegate work. delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32) is in the runtime code (selector 0xc3cda520) and delegate(address) is in it (selector 0x5c19a95c); neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns nothing for an account with real code, so delegateBySig fails for such a holder while an EIP-7702 delegation still recovers and direct delegate keeps working. The delegator 0x8a727d058761f021ea100a1c7b92536ac27b762a stores this address at slot 0x10 and runs this code with its own initialized state (name Sumo Protocol, symbol BENTO, supply 10,325,000); this row's address is the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the 12,662-byte runtime code (no-1271, no-1271-legacy).
- Ruled out: Not locked: initialize succeeds from any caller at the block (init5-open, init3-open), so the empty state and _becomeImplementation revert do not close this address.
- Ruled out: No fixed-gas failure: the dossier lists no replay or scan lead and this is a migration notice, not a rated finding.
- Ruled out: The delegator 0x8a727d058761f021ea100a1c7b92536ac27b762a runs this code with its own state (deleg-slot, deleg-impl, deleg-name, deleg-symbol, deleg-supply); it is the copy in use and has its own row, while this address is the open implementation row.
- Ruled out: Not a proxy: the EIP-1967 implementation slot is zero (impl-eip1967); no upgrade path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
