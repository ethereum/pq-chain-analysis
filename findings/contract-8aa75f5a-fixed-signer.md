---
id: contract-8aa75f5a-fixed-signer
format: 2
title: This Safe helper's signatures stop if its ops key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the ops key takes real code; that key keeps its direct calls to approve Safe transactions.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep ops key 0xe11d...813a free of real code while this contract signs for Safes; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: ops
  call: "0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b"
  fn: ops()(address)
  is: "0xe11da3d05df79e5553f09843c0744115b0b0813a"
  says: ops() is 0xe11da3d05df79e5553f09843c0744115b0b0813a
  for:
  - what
  - whose
  - evidence-1
- id: sel1271
  selector: "0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b"
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks
  for:
  - what
  - evidence-1
- id: cmp
  bytecode: "0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b"
  has: 7f000000000000000000000000e11da3d05df79e5553f09843c0744115b0b0813a169060019060a0016020604051602081039080840390855afa158015610333573d5f5f3e3d5ffd5b505050602060405103516001600160a01b031614610359576001600160e01b0319610362565b630b135d3f
  says: isValidSignature recovers the signer with all gas and returns 0x1626ba7e only when it equals the immutable ops key
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: gate
  bytecode: "0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b"
  has: 336001600160a01b037f000000000000000000000000e11da3d05df79e5553f09843c0744115b0b0813a1614
  says: its other functions require CALLER to be the ops key
  for:
  - justification
  - whose
  - evidence-2
- id: approve
  bytecode: "0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b"
  has: 63d4d9bdcd
  says: the code calls a Safe's approveHash(bytes32)
  for:
  - justification
  - evidence-2
- id: exec
  bytecode: "0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b"
  has: 636a761202
  says: the code calls a Safe's execTransaction
  for:
  - what
  - evidence-2
- id: ops-code
  code: "0xe11da3d05df79e5553f09843c0744115b0b0813a"
  is: empty
  says: the ops key's account has no code
  for:
  - evidence-2
  - action
- id: ops-nonce
  nonce: "0xe11da3d05df79e5553f09843c0744115b0b0813a"
  is: 24
  says: the ops key has sent 24 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a261d8-9b70-76ac-90b2-450179723d5d, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature's bytecode (cmp) returns 0x1626ba7e only when the recovered signer EQ the immutable ops key; ops() and its empty code re-read at the block"
  claims: "8e339d4e6890c272d22797b16e57ed62fde6c96feab38940990fed61011799a2"
related: []
---

## What happens

This unverified contract approves and executes Safe transactions for an operator. Its ERC-1271 answer accepts only signatures that recover to its ops key, fixed in its code. If that key's account takes real code, its signatures stop counting; the key keeps its direct calls.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b#code) answers isValidSignature only when the recovered signer equals the fixed ops key 0xe11d...813a.
- That [key](https://etherscan.io/address/0xe11da3d05df79e5553f09843c0744115b0b0813a) has no code and has sent 24 transactions; only it can call the functions that approve and execute Safe transactions.

## Reviewer notes

### Mechanism

An unverified 2,517-byte contract with an immutable ops() key 0xe11d...813a. isValidSignature (0x1626ba7e) takes a 65-byte signature, recovers it through the 0x01 precompile with all gas and returns the magic value only when the result equals ops. Two other functions, 0x089a2a5b(address) and 0xa7f34143(address), require CALLER == ops and call the given Safe's getTransactionHash, approveHash and execTransaction. There is no setter for ops: replacing it needs a new contract.

### Checks

- eth_getCode at block 26,590,000: 2,517 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x8aa75f5ab0f80383e263e77fb343c3e0752acf4b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path to the ops key's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
- 2026-12-10: checked by skylenet:T-01a261d8 (Claude), task #1427: comparison of the recovered signer re-read, facts re-run at the block; confirmed.
