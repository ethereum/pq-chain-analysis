---
id: contract-8407b504-fixed-signer
format: 2
title: Signed calls refuse their key if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, callers lose the signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8407b5048824f2d80863857cce0ef47aa429077d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe6c69725fd13e80e1cc51dfcbeb1a1c4a6304472'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: load1
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f87018190048102820181019092528581529293506001600160a01b03909116916109059184
  says: signed function 1 loads the key from storage slot 9 before it recovers the signature
  for:
  - evidence-1
  - what
- id: cmp1
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b03161461092b5760405162461bcd60e51b8152600401610474
  says: signed function 1 reverts unless the recovered address equals that key
  for:
  - evidence-1
  - justification
  - what
- id: load2
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f88018190048102820181019092528681529293506001600160a01b0390911691610b119184
  says: signed function 2 loads the key from storage slot 9 before it recovers the signature
  for:
  - evidence-1
  - what
- id: cmp2
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b031614610b375760405162461bcd60e51b8152600401610474
  says: signed function 2 reverts unless the recovered address equals that key
  for:
  - evidence-1
  - justification
  - what
- id: load3
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f87018190048102820181019092528581529293506001600160a01b039091169161107d9184
  says: signed function 3 loads the key from storage slot 9 before it recovers the signature
  for:
  - evidence-1
  - what
- id: cmp3
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b0316146110a35760405162461bcd60e51b8152600401610474
  says: signed function 3 reverts unless the recovered address equals that key
  for:
  - evidence-1
  - justification
  - what
- id: load4
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 600954604080516020601f88018190048102820181019092528681529293506001600160a01b03909116916112cb9184
  says: signed function 4 loads the key from storage slot 9 before it recovers the signature
  for:
  - evidence-1
  - what
- id: cmp4
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 5b6001600160a01b0316146112f15760405162461bcd60e51b8152600401610474
  says: signed function 4 reverts unless the recovered address equals that key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: '4543445341'
  says: the code carries the ECDSA library's error texts (it recovers with ecrecover)
  for:
  - what
- id: gasfwd
  bytecode: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  has: 6020604051602081039080840390855afa158015611cac57
  says: the ecrecover call forwards all remaining gas (GAS before STATICCALL), no fixed amount
  for:
  - notes
- id: key
  storage: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  slot: 9
  is: '0x33fa981ca6300273349b3447f2ef729548ddd320'
  says: storage slot 9 holds the key 0x33fa…d320
  for:
  - evidence-1
  - what
- id: signer-empty
  code: '0x33fa981ca6300273349b3447f2ef729548ddd320'
  is: empty
  says: the key's account has no code
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x33fa981ca6300273349b3447f2ef729548ddd320'
  is: 0
  says: the key's account has sent no transaction
  for:
  - evidence-3
  - what
- id: tx
  tx: '0xe1e2192e88824453d6556d7430cbd8913e61d7002c667efca6132654a11d987b'
  to: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  ok: true
  says: a signed call (selector 0xeb78fe00) to this contract succeeded in July 2023
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8407b5048824f2d80863857cce0ef47aa429077d'
  is: 648045
  says: the contract's USDT balance is 648,045 units, about 65 cents
  for:
  - what
- id: no1271a
  selector: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no1271b
  selector: '0x8407b5048824f2d80863857cce0ef47aa429077d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - notes
- id: "who-sends"
  tx: "0x21f759428ac28c91c390c9281fbd137fc9745200355f801c030861848841a954"
  to: "0x8407b5048824f2d80863857cce0ef47aa429077d"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8407b504, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/value: the contract holds about 60% of DINO/USDT UNI-V2 LP (roughly $13) besides 0.65 USDT;
    card says $1 and not established; action empty: the key is not rotatable (no writer of slot 9); the owner can
    reclaim LP, a new deployment replaces the key; no statement that the contract is dormant (0 txs in 90 days,
    last signed call July 2023)'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified signed-call contract: recovers with ecrecover and compares with the key in slot 9; all
    ten SSTORE sites were read and none writes slot 9, so the key looks fixed at deployment (read from disassembly;
    the card keeps this as an open question): moved from rotate-signer-before-migrating to fixed-signer, INFORMATIONAL
    PQ-17, candidate (unverified, bytecode). Last signed call July 2023; header shows 0 transactions in 90 days.
    Refuter disagreed on three points, none a false sentence: (1) value: besides 0.65 USDT the contract holds about
    60% of a DINO/USDT LP token (about 13 USD by the refuter; an unpriced token, so the tool''s 1 USD does not count
    it): not added to the card; owner: the tool''s value ignores unpriced tokens; (2) action empty: nothing shows
    who holds the key, so the rule leaves it empty (a fixed key can only be replaced by a new deployment); (3) dormancy
    not stated beyond the header (same call as ccdea297). whose null.'
related: []
---

## What happens

Four functions of this contract need an ECDSA signature from one stored key, and no function was found that replaces it. If that key's account takes real code, they stop and callers can't make it vouch; an EIP-7702 delegation keeps working. It holds about 65 cents in USDT.

## Evidence

- [The runtime code](https://etherscan.io/address/0x8407b5048824f2d80863857cce0ef47aa429077d#code) compares each recovered signer with the key in storage slot 9.
- [A signed call](https://etherscan.io/tx/0xe1e2192e88824453d6556d7430cbd8913e61d7002c667efca6132654a11d987b) succeeded in July 2023.
- [The key's account](https://etherscan.io/address/0x33fa981ca6300273349b3447f2ef729548ddd320) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

Unverified code; read from a disassembly and a heimdall decompile of the runtime code. Four functions (selectors 0x60a0f837, 0x6548b7ae, 0xd77e89dc, 0xeb78fe00) load storage slot 9, mask it to an address, recover the signature over a message built from the call (OpenZeppelin ECDSA, 65- or 64-byte signatures, ecrecover with all gas forwarded) and revert unless the recovered address equals slot 9. Slot 9 = 0x33fa981c…d320, an account with no code and nonce 0; the same address was recovered in 3 calls in July 2023 (dossier scan). All ten SSTORE sites of the runtime code were listed: they write slots 0 (reentrancy guard), 1 (owner), 2 (an address the owner can set, 0x98e268…, a contract the code calls), 3 and 4 (counters) and mappings in slots 5 to 7; none writes slot 9, and there is no DELEGATECALL, CALLCODE or SELFDESTRUCT. So the key looks set once, at deployment; the card cannot say so because no check re-runs an absence of a writer. Amended text: callers need the key's signature and lose the signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector (either form) in the code, and no code-size branch on the recovered address.
- Ruled out: Fixed gas: the ecrecover call forwards all gas (GAS before STATICCALL), so nothing fails under the new price by itself; no replay of this contract is in the dossier.
- Ruled out: Direct path / replaceable key: the owner (0xe6c69725…, an account with no code) can sweep tokens and ETH to a fixed address, hand over ownership or set the slot 2 address; none of these changes the signing key.
- Ruled out: Dormant: no call in the 90 days to the block; the contract's own balance counter (slot 3, decompiled reading) is 0 and the only token held is under one dollar, so little is at stake today.

### Questions

- Can any function replace the key in storage slot 9? All ten SSTORE sites were read and none writes it, so it looks fixed at deployment (issue fixed-signer); no check can re-run an absence of a writer. Reader: confirm from the disassembly, or the deployment data, or move to rotate-signer-before-migrating if a writer is found.
- Who holds the key 0x33fa…d320, and does the team still use this contract? Not shown by any read, so the action is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
