---
id: contract-153eff6f-fixed-signer
format: 2
title: Bot contract's three fixed ERC-1271 signers fail once they take real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop once all three keys take real code; each key still acts by a direct arbitraryCalls()
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  code: bytecode
  code_url: https://etherscan.io/address/0x153eff6f64ca509ff051ca6d448eddafa8dd445f#code
  copies: 2
  family: 234b6604dfc66e564f199bb785aadd32
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep one of the three keys plain, or redeploy with new signers; any key still moves funds via arbitraryCalls().
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - what
- id: precompile
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: ecrecover-key
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a168114
  says: a recovered address is compared with the fixed key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller-key
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a16331415
  says: functions require the caller to be the fixed key
  for:
  - what
- id: key-eoa
  code: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: empty
  says: the key's account has no code at the block
  for:
  - justification
  - what
- id: key-nonce
  nonce: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: 1810
  says: the key's account has sent 1,810 transactions
  for:
  - notes
- id: key2-compare
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000dc63a9ec408a9422325121b43f933b17ed70274281168214
  says: the recovered signer is also compared with the fixed key 0xdc63a9ec408a9422325121b43f933b17ed702742
  for:
  - action
  - evidence-1
  - justification
  - what
- id: key3-compare
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000baf6a7c5c76dfce2df7d4bac9c68b15da962de341614
  says: the recovered signer is also compared with the fixed key 0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34
  for:
  - action
  - evidence-1
  - justification
  - what
- id: key2-eoa
  code: '0xdc63a9ec408a9422325121b43f933b17ed702742'
  is: empty
  says: the second key's account has no code
  for:
  - what
- id: key3-eoa
  code: '0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34'
  is: empty
  says: the third key's account has no code
  for:
  - what
- id: arb-sel
  selector: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  fn: arbitraryCalls(address[],bytes[])
  says: the contract has the arbitraryCalls entry (selector 0x1f3177ba)
  for:
  - action
  - justification
  - what
- id: gate-k1
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a1633141590816127da57
  says: arbitraryCalls first compares CALLER with key 0x072c…c09a and, if not equal, tries the other keys
  for:
  - action
  - justification
  - notes
  - what
- id: gate-k2
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 5b337f000000000000000000000000dc63a9ec408a9422325121b43f933b17ed7027428216141591506126e256
  says: the branch at 0x27da admits CALLER equal to key 0xdc63…2742
  for:
  - action
  - justification
  - notes
  - what
- id: gate-k2-k3
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000baf6a7c5c76dfce2df7d4bac9c68b15da962de34163314155f6126e856
  says: the fallback branch also admits CALLER equal to key 0xbaf6…de34
  for:
  - action
  - justification
  - notes
  - what
- id: arb-call
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 37810185815203925af161274a612807
  says: each listed target is then CALLed with its calldata and all remaining gas
  for:
  - action
  - justification
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-153eff6f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title/evidence-1: isValidSignature accepts ECDSA from three fixed keys (0x072c...c09a,
    0xdc63...2742, 0xbaf6...de34), not one.; what-2/justification: a key taking real code stops only its own signatures;
    the contract keeps answering yes for the other two until all three take code.; what-3: direct calls are accepted
    from any of the three keys.; action: no redeploy needed while one of the three keys stays an EOA or uses EIP-7702;
    say that. (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading-bot contract: isValidSignature answers yes only when ecrecover (all gas) returns
    one of three PUSH32 constants (0x072c…c09a, 0xdc63…2742, 0xbaf6…de34); no proxy slot, no setter. Moved signer-upgrade-only
    MEDIUM -> fixed-signer INFORMATIONAL PQ-17. The author proposed PQ-19 (the key also calls directly); the reader
    changed it to PQ-17 before the refuter, since the direct-call functions were not read and are not shown to do
    what a signed answer authorises, as for this lane''s two other bot rows. Reader corrections from the refuter:
    the card named one key; it now names the three the code accepts (refuter''s key2/key3 compare and code checks
    added), says the answer fails only once all three have code, and the action keeps one key plain or redeploys.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recovered signer compared with exactly the three named keys (ecrecover-key, key2/key3-compare), all keyless EOAs at the block; other PUSH constants are routers/tokens"
  claims: "74ca7e0dbecc2da6e89bbd580e49f5313a0ecb2c5a44d73c2cb4c2ec8fa46511"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers to one of three fixed keys (ecrecover-key, key2/key3-compare); arbitraryCalls is CALLER-gated on the same three keys and CALLs any target (gate-k1/k2/k3, arb-call)"
  claims: "8e28f2230e2ee64991bdca3f52ef9d7604d1712d880061de489336e452afa7ef"
related: []
---

## What happens

Its ERC-1271 isValidSignature says yes only when ECDSA recovers one of three keys fixed in its code. A key whose account takes real code stops counting; with all three, the answer is always no. An EIP-7702 delegation keeps working. Each key still moves the funds by calling arbitraryCalls directly.

## Evidence

- [The code](https://etherscan.io/address/0x153eff6f64ca509ff051ca6d448eddafa8dd445f#code) compares the recovered signer with three fixed keys, 0x072c…c09a, 0xdc63…2742 and 0xbaf6…de34.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The selector 0x1626ba7e (isValidSignature(bytes32,bytes)) is present. The code calls precompile 0x01 with all remaining gas, then masks the result to an address and compares it with the immutable 0x072c6b591f17c650beb0b9777588d3d0824ec09a (PUSH32 at pc 6698). The same immutable is pushed at 17 other places, each followed by AND CALLER EQ ISZERO JUMPI: the other external functions require msg.sender to be that key. arbitraryCalls (0x1f3177ba, body at 0x269d) reverts unless CALLER is one of the three keys (0x26b7, 0x27da, 0x27b0), then CALLs each listed target with its calldata and all gas (0x2742), so any key moves or approves what the contract holds directly. The key is an immutable, so no function can change it; the tool finds no proxy slots, no DELEGATECALL opcode and no upgrade selector. The key's address has no code and nonce 1810 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed-signer (PQ-17): each key keeps a direct path for the same act (arbitraryCalls moves or approves the contract's tokens), so only the signed shortcut is lost (PQ-19).
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (GAS before STATICCALL to 0x01).
- Ruled out: an ERC-1271 or code-size branch for a key with code: the recovered address is only compared with the immutable.

### Questions

- Which contracts or orders rely on this contract's ERC-1271 answer (for example limit orders where it is the maker) needs logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
