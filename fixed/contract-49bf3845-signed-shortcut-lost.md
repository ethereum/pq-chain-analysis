---
id: contract-49bf3845-signed-shortcut-lost
format: 2
title: This wallet stops vouching for its owner once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when the owner moves its account to real code; the owner still acts by calling the wallet
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49bf3845f50d6ae4529d300516643e526ead262e'
  code: bytecode
  code_url: https://etherscan.io/address/0x49bf3845f50d6ae4529d300516643e526ead262e#code
  copies: 204
  family: abc52467f6aec5a0471827d5d5208f2b
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Finish flows using this wallet's ERC-1271 signature before the owner's account takes real code; use direct
  calls after.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0x49bf3845f50d6ae4529d300516643e526ead262e'
  has: 5f6d68baaef630d6e269ec8d236a377a5af4
  says: the runtime DELEGATECALLs the constant address 0x0000...68baaef630d6e269ec8d236a377a with all gas
  for:
  - evidence-2
  - what
- id: proxysize
  code: '0x49bf3845f50d6ae4529d300516643e526ead262e'
  is: contract
  bytes: 38
  says: the runtime is the 38-byte forwarder and nothing else
  for:
  - evidence-2
- id: nodelegate
  bytecode: '0x00000000000068baaef630d6e269ec8d236a377a'
  has: f4
  absent: true
  says: the wallet code has no DELEGATECALL byte, so it cannot load other code
  for:
  - notes
- id: getter
  call: '0x49bf3845f50d6ae4529d300516643e526ead262e'
  data: '0x117803e3'
  is: '0x000000000000000000000000000000000000e8f24f7b30aa05399dca9c0e4569'
  says: the wallet's owner is 0x000000000000e8f24f7b30aa05399dca9c0e4569, a constant in its code
  for:
  - what
- id: erc1271
  selector: '0x00000000000068baaef630d6e269ec8d236a377a'
  fn: isValidSignature(bytes32,bytes)
  says: the wallet code answers ERC-1271
  for:
  - evidence-1
  - what
- id: sigrec
  bytecode: '0x00000000000068baaef630d6e269ec8d236a377a'
  has: 6020600160805f825afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: magic
  bytecode: '0x00000000000068baaef630d6e269ec8d236a377a'
  has: 160361017d57630b135d3f60e11b
  says: the recovered address is compared with the owner and 0x1626ba7e is returned only when they match
  for:
  - evidence-1
  - what
- id: callercheck
  bytecode: '0x00000000000068baaef630d6e269ec8d236a377a'
  has: 336de8f24f7b30aa05399dca9c0e4569036102da57
  says: every other call checks CALLER against the owner and jumps to 0x2da only on a mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callerrevert
  bytecode: '0x00000000000068baaef630d6e269ec8d236a377a'
  has: 5b6282b42960e81b5f5260045ffd
  says: offset 0x2da is a JUMPDEST that reverts with Unauthorized
  for:
  - evidence-1
  - justification
  - what
- id: op4call
  bytecode: '0x00000000000068baaef630d6e269ec8d236a377a'
  has: 6de8f24f7b30aa05399dca9c0e45695af1
  says: the ETH withdrawal CALLs the owner with all remaining gas
  for:
  - justification
  - what
  - whose
- id: ownercode
  code: '0x000000000000e8f24f7b30aa05399dca9c0e4569'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x000000000000e8f24f7b30aa05399dca9c0e4569'
  is: 225
  says: 'the owner key is live: it has sent 225 transactions'
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x49bf3845f50d6ae4529d300516643e526ead262e'
  is: 1
  says: the wallet holds 1 wei
  for:
  - evidence-2
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s pinned commit: ecrecover returns nothing for an account with real code; an EIP-7702
    delegation still recovers'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49bf3845, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified minimal ERC-1271 forwarder for one owner (204 copies; the card is this address): the
    owner''s direct call skips signature recovery and any other caller reverts, so an owner with real code loses
    only the signed path; nothing locks. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL. Refuter agreed with
    no objection.'
related: []
---

## What happens

This wallet answers ERC-1271 for one owner key fixed in its code, and lets that owner move its assets by calling it directly. If the owner's account takes real code, its signatures stop counting here; direct calls still work. Its EIP-7702 delegation keeps working.

## Evidence

- [The wallet code](https://etherscan.io/address/0x00000000000068baaef630d6e269ec8d236a377a#code) answers 0x1626ba7e only for the fixed owner; its own calls skip any signature.
- [This address](https://etherscan.io/address/0x49bf3845f50d6ae4529d300516643e526ead262e#code) forwards every call to that code at a fixed address and holds 1 wei.

## Reviewer notes

### Mechanism

The 38-byte runtime copies the calldata and DELEGATECALLs a constant address, 0x00000000000068baaef630d6e269ec8d236a377a (897 bytes, unverified, no DELEGATECALL of its own), so neither the code nor the owner can change. Read from its disassembly: 0x117803e3 returns the constant owner 0x000000000000e8f24f7b30aa05399dca9c0e4569. isValidSignature (0x1626ba7e) accepts a 64- or 65-byte signature, STATICCALLs 0x01 with all remaining gas, and returns 0x1626ba7e when the recovered address equals the owner, else 0xffffffff; an empty answer reverts. Every other selector except the ERC-721/1155 receiver hooks requires CALLER == owner (offset 0x1b2; a mismatch jumps to 0x2da, a JUMPDEST that reverts with Unauthorized), then by the first calldata word: 1 makes an arbitrary call with msg.value, 2 and 3 move a token to the owner, 4 sends all ETH but 1 wei to the owner with all gas. So an owner whose account takes real code loses only the ERC-1271 answers; its direct calls move everything.

### Checks

- Header facts: this address alone, at block 26,438,999; 204 addresses run this code.
- Ruled out: a fixed signer that locks the wallet (the row's old claim): the owner's direct calls skip the recovery (CALLER check at offset 0x1b2 jumps to the revert at 0x2da only on a mismatch), so nothing locks even if the owner account takes real code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas.
- Ruled out: a 2,300-gas ETH exit: operation 4 sends to the owner with all gas.
- Ruled out: an upgrade path: the delegate target is a constant in this address's code and the target has no DELEGATECALL.
- Ruled out: the row stands for 204 addresses with this code; this card is this address's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
