---
id: contract-0850b95e-signed-shortcut-lost
format: 2
title: Bot contract's signature check stops if its fixed key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the fixed key's account takes real code; the key is a constant and cannot be replaced.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0850b95e007ccd904c76ad1449d6302498b39255'
  code: bytecode
  code_url: https://etherscan.io/address/0x0850b95e007ccd904c76ad1449d6302498b39255#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through the key's direct call, or deploy a contract that asks it through ERC-1271, before the key's
  account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover-const
  bytecode: '0x0850b95e007ccd904c76ad1449d6302498b39255'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218651141561041b57630b135d3f60e11b
  says: recovers the signer via precompile 0x01 with all gas, compares it with a constant, returns the ERC-1271
    magic value on a match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x0850b95e007ccd904c76ad1449d6302498b39255'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes the ERC-1271 signature check
  for:
  - evidence-1
  - what
- id: no-proxy
  storage: '0x0850b95e007ccd904c76ad1449d6302498b39255'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not an upgradeable proxy
  for:
  - justification
  - what
- id: key-delegation
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, not real code, at the block
  for:
  - what
- id: owner-delegatecall
  bytecode: '0x0850b95e007ccd904c76ad1449d6302498b39255'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b601719
  says: only the key's address may call the function that delegate-calls code it names
  for:
  - action
  - what
  - whose
- id: owner-selfdestruct
  bytecode: '0x0850b95e007ccd904c76ad1449d6302498b39255'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b33ff
  says: only the key's address may call SELFDESTRUCT, which sends the balance to it
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0850b95e007ccd904c76ad1449d6302498b39255'
  is: 0
  says: the contract holds no ETH at the block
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
- who: r-0850b95e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot: isValidSignature (65- and 64-byte branches) accepts only the constant key 0xad71...9b21,
    all gas to the precompile, no proxy, no storage write. The author moved it to fixed-signer (PQ-17) and the refuter
    agreed; I moved it on to signed-shortcut-lost (PQ-19, INFORMATIONAL), because the key holder keeps a direct
    path (only its address may call the delegate-calling function), matching its sibling bot 0x415e9428 in this
    lane and the filed card 0xd1742b3c. Changed: issue, pattern, what-2, action, a ruled_out line; what-1 shortened.
    The key holds an EIP-7702 delegation. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Checks confirm isValidSignature recovers via precompile 0x01 against a PUSH20 constant key, the key keeps a key-only direct call and still holds only a 7702 delegation, so PQ-19 holds."
  claims: "2fa189954a3c2c451b2956f4b1cb8885ccf6dee88af5be72c2a5538d43960899"
related: []
---

## What happens

It answers other contracts' signature checks with ECDSA, accepting only one key written into its code. If that key's account moves to real code, the check fails; the key can still act here by direct call, and its EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0x0850b95e007ccd904c76ad1449d6302498b39255#code) of isValidSignature recovers the signer and compares it with a constant address, then returns the ERC-1271 magic value.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. The dispatcher routes selector 0x1626ba7e (isValidSignature(bytes32,bytes)) to 0x0384. For a 65-byte or 64-byte (EIP-2098) signature it checks s is in the lower half, STATICCALLs precompile 0x01 with all gas, compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 and returns 0x1626ba7e on a match, else another value. There is no SSTORE in the code and the comparison uses a PUSH20 constant, so no function can change the key. The same address alone may call 0xc89e4361 (a DELEGATECALL to an address taken from calldata) and 0x83197ef0 (SELFDESTRUCT to the caller); other bot functions check the caller against a whitelist of constants. At the block the key account has nonce 16,957 and an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, which EIP-8151 still recovers. The key holder keeps a direct path: only its address may call the function that delegate-calls code, so it can act here without a signature (signed shortcut, as on its sibling bots).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the key is a code constant, not storage, so neither an upgrade nor the owner's DELEGATECALL can change it.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the isValidSignature path only calls precompile 0x01.
- Ruled out: a fixed gas amount: the call to precompile 0x01 forwards GAS, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
