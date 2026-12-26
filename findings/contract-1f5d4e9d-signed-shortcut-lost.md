---
id: contract-1f5d4e9d-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: An owner with real code loses its signed operations but can still call execute directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f5d4e9daff79b077db41dc28656176e423404a7#code
  copies: 2
  family: 8513d06d0555c4e38a6a07c6cb04ecee
  upgradeable: 'no'
  admin: '0x94eec0ddd7c2577fc68f8f95ef64803f99af353d'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Before the owner's account takes real code, plan to call execute directly, or hand the account to a new
  key with transferOwnership.
evidence_level: bytecode
checks:
- id: getep
  call: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  fn: getEntryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the account's entry point is the ERC-4337 entry point at 0x4337…d009
  for:
  - what
- id: sel-validate
  selector: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has the ERC-4337 validateUserOp function
  for:
  - what
- id: recover
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: 82805260015afa15610845575f516001600160a01b0381161561096b
  says: the signature is recovered by a call to the precompile at address 1 with all remaining gas, and a zero result
    is rejected
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: 5f546001600160a01b039081169116036107c2575f90565b600190
  says: 'the recovered address is compared with the owner in slot 0: 0 (valid) when equal, 1 (signature failed)
    otherwise'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: 1626ba7e
  absent: true
  says: the code never builds an ERC-1271 isValidSignature call
  for:
  - evidence-1
- id: sel-execute
  selector: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  fn: execute(address,uint256,bytes)
  says: the code has execute(address,uint256,bytes)
  for:
  - evidence-2
- id: ep-or-owner
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: 337f000000000000000000000000433709009b8330fda32311df1c2afa402ed8d0096001600160a01b0316141580610216575b610207
  says: execute continues when the caller is the entry point; otherwise it checks the owner (next check) and reverts
    if neither
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ep-or-owner-2
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: 5b505f546001600160a01b0316331415610174
  says: 'the second half of execute''s caller check: the caller equals the owner in slot 0'
  for:
  - evidence-2
  - justification
  - what
- id: rotate
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: 63f2fde38b0361000e57346100e55760203660031901126100e557610079610377565b6100816107c7565b6001600160a01b031680156100d2575f80546001600160a01b03198116831782556001600160a01b0316907f8be0079c
  says: transferOwnership checks the caller is the owner, refuses the zero address, writes the new owner to slot
    0 and emits OwnershipTransferred
  for:
  - action
- id: only-owner
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: 5b5f546001600160a01b031633036107da57565b63118cdaa7
  says: the owner check compares the caller with slot 0 and otherwise reverts OwnableUnauthorizedAccount
  for:
  - action
- id: owner
  call: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  fn: owner()(address)
  is: '0x94eec0ddd7c2577fc68f8f95ef64803f99af353d'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0x94eec0ddd7c2577fc68f8f95ef64803f99af353d'
  is: empty
  says: the owner has no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x94eec0ddd7c2577fc68f8f95ef64803f99af353d'
  is: 3
  says: the owner has sent three transactions, so it is a live key
  for:
  - action
- id: no-proxy
  storage: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: validate-sel
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  bytecode: '0x1f5d4e9daff79b077db41dc28656176e423404a7'
  has: '433709009b8330fda32311df1c2afa402ed8d009'
  says: "the code names EntryPoint v0.9"
  for: [what]
- id: handleops-refused
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: '0xab143c06'
  says: "EntryPoint v0.9 refuses a bundle sent by a caller with code (Multicall3)"
  for: [what]
- id: handleops-plain
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x'
  says: "the same bundle from an account without code runs"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f5d4e9d-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified code, read from the bytecode. validateUserOp (0x19822f7c) is callable by the entry point
    returned by getEntryPoint(). It builds an EIP-712 digest over the operation hash with this chain and this address,
    recovers userOp.signature by a STATICCALL to the precompile with all remaining gas, rejects a zero result, and
    returns 0 when the recovered address equals the owner in slot 0, 1 otherwise. execute(address,uint256,bytes)
    (0xb61d27f6) reverts unless the caller is the entry point or the owner (bytes at 0x143 and 0x217). INFORMATIONAL
    PQ-19 under signed-shortcut-lost (was LOW); a candidate on bytecode evidence, as the author found and the refuter
    agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass on the node; the bytecode shows signed validateUserOp recovered against slot-0 owner with a direct owner/entry-point execute beside it, so PQ-19 INFORMATIONAL follows rule 3; field limits respected."
  claims: "c406b658233913c910111215082602e06ca1cba1ff84e67e5d11c25a7d7ee8d9"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "264d8f98ec1a3850588927ecd4e2699717ed30251bcd97da056acc055607acea"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "57acb58bb6cf41c077837e02fe378367900601d29ca510eb14c86d1834dcd502"
related: []
---

## What happens

This ERC-4337 account runs an operation signed by its stored owner, or a direct call of the owner. If the owner's account takes real code, its signed operations fail: EntryPoint v0.9 refuses a sender with code, so the owner's wallet can't send them and vouch first. Its direct calls still work.

## Evidence

- The [account's code](https://etherscan.io/address/0x1f5d4e9daff79b077db41dc28656176e423404a7#code) recovers the signature and compares it with the stored owner, with no ERC-1271 check.
- Its [execute function](https://etherscan.io/address/0x1f5d4e9daff79b077db41dc28656176e423404a7#code) runs for the entry point or for the owner calling it directly.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. validateUserOp (0x19822f7c) is callable by the entry point returned by getEntryPoint(). It builds an EIP-712 digest over the operation hash with this chain and this address, recovers userOp.signature by a STATICCALL to the precompile with all remaining gas, rejects a zero result, and returns 0 when the recovered address equals the owner in slot 0, 1 otherwise. execute(address,uint256,bytes) (0xb61d27f6) reverts unless the caller is the entry point or the owner (bytes at 0x143 and 0x217). transferOwnership (0xf2fde38b) and renounceOwnership are owner-only by msg.sender and write slot 0. Under EIP-8151 an owner whose account has real code no longer recovers, so its user operations fail validation; it still calls execute and transferOwnership directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery gets GAS (bytes 60015afa), no constant below 6,100.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code; the only STATICCALL is the recovery.
- Ruled out: a stored signer rotation as the root issue (the row's lead): the owner keeps the same act by calling execute directly, so the signed path is a shortcut beside a direct call.
- Ruled out: a proxy or an unused implementation: the EIP-1967 implementation slot is empty and runs.tsv lists no proxy, delegate or EIP-7702 account running this code; the address holds its own owner and ETH.
- Ruled out: an unset or migrated key: owner() is 0x94eec0ddd7c2577fc68f8f95ef64803f99af353d, with no code and nonce 3 at the block.
- Ruled out: the dossier's example transaction 0x4b0366f8f80c733639e64dade5e12335760517d69469cd725f31acf9bff88623 failed as sent (status 0), so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: still `no-vouch`: the entry point refuses a sender with code.
