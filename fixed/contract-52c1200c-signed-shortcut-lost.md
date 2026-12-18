---
id: contract-52c1200c-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose permit on this collection
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52c1200c948a9702df0b202fa9ba1e9c303eabc9'
  code: bytecode
  code_url: https://etherscan.io/address/0x52c1200c948a9702df0b202fa9ba1e9c303eabc9#code
  proxy_of: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  copies: 2
  family: eed54406430ffe65ddfb9cf51a7c1ad6
  upgradeable: 'yes'
  admin: '0x25f54fbecb8b828496c8777f49cc9610fd43b0db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders directly; permit stops working for them.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  fn: permit(address,uint256,uint256,bytes)
  says: the runtime code has the permit function's selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-hash
  call: '0x52c1200c948a9702df0b202fa9ba1e9c303eabc9'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x49ecf333e5b8c95c40fdafc95c1ad136e8914a8fb55e9dc8bb01eaa83a2df9ad'
  says: the contract returns a permit type hash
  for:
  - what
- id: ecdsa
  bytecode: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the runtime code holds the half curve order that an ECDSA recovery's low-s check compares with
  for:
  - evidence-1
  - justification
  - what
- id: permit-fail
  bytecode: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  has: 215045524d4954
  says: the runtime code holds the revert text !PERMIT
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  fn: approve(address,uint256)
  says: the runtime code has the approve selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all-sel
  selector: '0xeaee8b5d04565b329f192bfecfe60756d8380b5b'
  fn: setApprovalForAll(address,bool)
  says: the runtime code has the setApprovalForAll selector
  for:
  - evidence-2
- id: supply
  call: '0x52c1200c948a9702df0b202fa9ba1e9c303eabc9'
  fn: totalSupply()(uint256)
  is: '1'
  says: totalSupply returns 1
  for:
  - what
- id: logs-transfer
  logs: '0x52c1200c948a9702df0b202fa9ba1e9c303eabc9'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: the address emitted no Transfer log in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: logs-approval
  logs: '0x52c1200c948a9702df0b202fa9ba1e9c303eabc9'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26437000
  to: 26438999
  count: 0
  says: the address emitted no Approval log in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: holder
  call: '0x52c1200c948a9702df0b202fa9ba1e9c303eabc9'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xF1125b06e9B1F50bb0B15D8D9Ccf2a74f49c8fEC'
  says: ownerOf(1) returns 0xf1125b06e9b1f50bb0b15d8d9ccf2a74f49c8fec
  for:
  - notes
- id: holder-code
  code: '0xf1125b06e9b1f50bb0b15d8d9ccf2a74f49c8fec'
  is: empty
  says: 0xf1125b06e9b1f50bb0b15d8d9ccf2a74f49c8fec has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52c1200c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL candidate on bytecode: NFT permit checks the
    holder or an approved address by ECDSA only; approve and setApprovalForAll stay open. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5fa0b61d8df87e43251e2d98099303cee19f75a97375626ed6317c512ad2dd5c"
related: []
---

## What happens

This upgradeable NFT contract lets a token's holder approve a spender by a permit checked by ECDSA only. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. It looks dormant: one token, and no transfer or approval logged in the last 2,000 blocks.

## Evidence

- The [contract's code](https://etherscan.io/address/0xeaee8b5d04565b329f192bfecfe60756d8380b5b#code) has permit, recovers its signer with ECDSA and reverts with !PERMIT, and has no ERC-1271 call.
- The same [code](https://etherscan.io/address/0xeaee8b5d04565b329f192bfecfe60756d8380b5b#code) has approve and setApprovalForAll, which a holder calls directly.

## Reviewer notes

### Mechanism

The proxy 0x52c1200c948a9702df0b202fa9ba1e9c303eabc9 runs unverified UUPS code at 0xeaee8b5d04565b329f192bfecfe60756d8380b5b, an ERC-721 sale contract. permit(address spender, uint256 tokenId, uint256 deadline, bytes sig) (selector 0x745a41bc) reverts with EXP past the deadline, builds an EIP-712 digest from PERMIT_TYPEHASH, the token's nonce (bumped on every transfer) and the deadline, recovers it with OpenZeppelin tryRecover (low-s check, ecrecover with all gas, bytecode 0x34d1), requires a non-zero signer that is the token's owner or approved for it, else reverts with !PERMIT, then approves the spender. The recovered address is compared with the token's holder, not with a stored key: the price feed setters the old row named (setPriceFeeds, setForexPriceFeeds) set Chainlink feeds read through latestRoundData, not signers. approve and setApprovalForAll do the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old root issue (a stored key a function replaces): the only recovery compares the signer with the token's holder; setPriceFeeds and setForexPriceFeeds set price feeds read with latestRoundData, not signing keys.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so no contract relies on an isValidSignature answer from here and holders with code are never asked.
- Ruled out: an unset key accepting junk: the code requires the recovered address to be non-zero and the token's holder or approved.
- Ruled out: a rated issue: the recovery forwards all gas, and the dossier lists no replay or recorded recovery of this address.
- Ruled out: token holder at the block: token 1 is held by 0xf1125b06e9b1f50bb0b15d8d9ccf2a74f49c8fec, an account with no code; its nonce for permit is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
