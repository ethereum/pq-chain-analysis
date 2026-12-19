---
id: contract-78028a9e-signed-shortcut-lost
format: 2
title: Trading contract's signer key is fixed in its code; real code there voids it
status: candidate
severity: INFORMATIONAL
justification: Its signatures stop counting if the signer's account takes real code, and no function can replace
  that key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  code: bytecode
  code_url: https://etherscan.io/address/0x78028a9e4554f7373c31660427ab5fcb9fc0ef85#code
  copies: 2
  family: bd51270f1efbe2405989d32e594f6ec4
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Act through the signer's direct call, or deploy a contract that asks it through ERC-1271, before its account
  takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  has: 631626ba7e811461038457
  says: the dispatcher routes isValidSignature (0x1626ba7e) to the signature check
  for:
  - what
- id: recover
  bytecode: '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  has: 60208660808460015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218651141561041b57630b135d3f60e11b8252602082f3
  says: a 65-byte signature is recovered with all gas; the ERC-1271 magic value is returned only for the fixed signer
    address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover64
  bytecode: '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  has: 60208760808560015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21875114156104ad57630b135d3f60e11b8352602083f3
  says: a 64-byte signature is recovered the same way and compared with the same constant
  for:
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - what
- id: destroy
  bytecode: '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  has: 5b6100fe3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b33ff
  says: a function self-destructs the contract to its caller only when the caller is the signer address
  for:
  - whose
- id: caller-gate
  bytecode: '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  has: 6101e93373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b
  says: a function that delegate-calls any code is open only to the signer address
  for:
  - action
  - what
  - whose
- id: signer-delegation
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x78028a9e4554f7373c31660427ab5fcb9fc0ef85'
  is: 0
  says: the contract holds no ETH
  for:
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
- who: r-78028a9e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the fixed key 0xad71 still runs the contract by a caller-gated
    direct call; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok: recover/recover64 compare ecrecover with the fixed constant and return the magic only on match; signer-delegation shows a live 7702 signer; caller-gate keeps the direct path."
  claims: "06e3bfafb290693c060bfc1697a52cfc2352d494202d730aa13ce8789fbe3ce6"
related: []
---

## What happens

This trading contract answers other contracts' signature checks. It accepts only signatures that recover one address fixed in its code. If that account takes real code, its signatures stop counting; it still acts here directly, and its EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0x78028a9e4554f7373c31660427ab5fcb9fc0ef85#code) recovers the signer of each signature it is asked about and compares it with one fixed address.
- The signer [account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, so it still signs today.

## Reviewer notes

### Mechanism

Unverified bytecode, read from its disassembly. The dispatcher sends isValidSignature (0x1626ba7e) to offset 0x384. For a 65-byte or a 64-byte (compact) signature it rejects a high s, calls the ecrecover precompile with all remaining gas (GAS, STATICCALL to 0x01), compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 and returns the ERC-1271 magic value only on a match; otherwise it returns the hash, not the magic value. The code has no storage reads on this path and no proxy slot, so the key is a constant. Other functions are gated by the caller: 0x83197ef0 self-destructs to the caller when the caller is that same address; 0xc89e4361 lets that address delegate-call any code; several swap and callback functions accept a list of eight hard-coded callers (including that address) or check tx.origin against the list. Arbitrary delegate-called code cannot change a constant in the runtime code, so only a new deployment replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas (GAS before STATICCALL), so the new price breaks nothing by itself.
- Ruled out: a second path for a signer with code: the only check is the comparison with the constant; no ERC-1271 call to the signer.
- Ruled out: a key that is already unusable: the signer account holds an EIP-7702 delegation (23 bytes), which EIP-8151 still recovers, and has sent 16,957 transactions.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the key is a constant in the runtime code; the owner's delegate-call cannot rewrite it.
- Ruled out: the old rating MEDIUM: a key holder must move its own account to real code before anything breaks, so it is a migration notice; the old root issue (upgrade-only) does not fit, as no upgrade exists and the key is fixed.

### Questions

- Which protocol, if any, asks this contract for ERC-1271 signatures (an order book, Permit2), and does anything rely on it today? Only logs can show it; the address made no transaction in the 90 days to the block and holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
