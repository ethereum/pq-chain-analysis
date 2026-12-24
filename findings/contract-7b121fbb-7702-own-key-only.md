---
id: contract-7b121fbb-7702-own-key-only
format: 2
title: Account's funds lock if it takes its delegated 4337 logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b121fbb6dde5cf206bfefbc575157d63101fbcc'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b121fbb6dde5cf206bfefbc575157d63101fbcc#code
  copies: 329
  family: '0x304499379596311dac46299ff59638bd9f39518129ab0881279b2ddd466b3f12'
value:
  usd: 68
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move funds to an account with another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x7b121fbb6dde5cf206bfefbc575157d63101fbcc'
  is: delegation
  target: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  says: the account's code is an EIP-7702 delegation to the unverified wallet logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x7b121fbb6dde5cf206bfefbc575157d63101fbcc'
  is: 1
  says: 'the account has nonce 1: an EOA whose key holder sent a transaction'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b121fbb6dde5cf206bfefbc575157d63101fbcc'
  is: '37852065395067211'
  says: the account holds 0.0378 ETH
  for:
  - evidence-3
  - whose
- id: epgate
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 5f336001600160a01b037f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d278916146101f857604051635dac3db760e11b8152336004820152
  says: operation validation reverts unless the caller is EntryPoint 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789
  for:
  - evidence-2
  - what
- id: execgate
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 336001600160a01b037f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d278916146107655760405163e6fce6a560e01b8152336004820152
  says: the functions that make calls revert unless the caller is the EntryPoint
  for:
  - action
  - evidence-2
  - what
- id: execno
  call: '0x7b121fbb6dde5cf206bfefbc575157d63101fbcc'
  fn: execute(address,uint256,bytes)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '1'
  - 0x
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xe6fce6a500000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: a call to move ETH from a plain address reverts with the EntryPoint error
  for:
  - evidence-2
  - what
- id: ep
  call: '0x7b121fbb6dde5cf206bfefbc575157d63101fbcc'
  data: '0x94430fa5'
  is: '0x0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the logic's fixed EntryPoint is 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789
  for:
  - evidence-2
- id: cosign
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 7f000000000000000000000000980df04b4e8c40bc728198f998459700d97f083b1690631626ba7e
  says: validation first asks the fixed co-signer contract 0x980df04b4e8c40bc728198f998459700d97f083b
  for:
  - what
- id: merkle
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 6103618385836105c4565b156103a45761037084836105d9565b61037b5760016103a1565b
  says: then a Merkle proof of the operation and the own-key check on its root decide; a miss returns failure
  for:
  - evidence-1
  - what
- id: ownsig
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 5f5f30905060418351101561060157604051632bb1a9c560e11b815260040160405180910390fd5b7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f908152601c859052603c81209061063a82866107cc565b9050806001600160a01b0316836001600160a01b031603610661576001935050505061046656
  says: the root's eth-signed hash is recovered and must equal the account's own address (ADDRESS)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownraw
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 61066b86866107cc565b9050806001600160a01b0316836001600160a01b0316036106925760019350505050610466565b505f95945050505050
  says: the fallback recovery over the raw root is also compared with the account's own address only
  for:
  - evidence-1
  - what
- id: allgas
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to the precompile with all remaining gas
  for:
  - what
- id: mode
  call: '0x980df04b4e8c40bc728198f998459700d97f083b'
  fn: getMode()(uint8)
  is: '0'
  says: the co-signer contract is in mode 0 at the block
  for:
  - notes
- id: coallow
  bytecode: '0x980df04b4e8c40bc728198f998459700d97f083b'
  has: 6001600160a01b0382165f9081526001602052604090205460ff16
  says: in mode 0 the co-signer contract looks the recovered signer up in its stored allowlist
  for:
  - notes
- id: optx
  tx: '0xb3aa05bbb9c397d98e791b03ac7123ab7e28cafa22a48907c9238e56c66ed6ce'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundler's handleOps transaction to the EntryPoint succeeded in block 26,058,613
  for:
  - evidence-3
- id: oplog
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 26058613
  to: 26058613
  has: 7b121fbb6dde5cf206bfefbc575157d63101fbcc
  says: in that block the EntryPoint logged an operation of this account
  for:
  - evidence-3
- id: replay
  replay: '0x3524ee7460eb33cede39a08e792b20caf37176b400827c2602fbf4660fd35aa1'
  run: eip8151
  ok: true
  says: another delegated account's operation on this code still succeeds under EIP-8151
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7b121fbb, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on unverified ERC-4337 v0.6 logic 0x13e0...9a5a (336 addresses): an operation
    needs co-signer 0x980d...083b''s approval (its own card) and the account''s own signature over a Merkle root,
    compared only with ADDRESS; execute paths are EntryPoint-only; no ERC-1271. As real code the account''s funds
    lock. LOW -> INFORMATIONAL PQ-20, funds-locked, users, candidate (unverified). Refuter agreed with no objection.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated code accepts an operation only when ECDSA recovers the account's own address from its signature. All 19 checks re-ran ok on the node at block 26,438,999."
  claims: "80c4e26e2a9a713895cbfe1b4e406d6fed9228a43451015eba63dfa70527bab7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks ownsig/ownraw compare the recovery with ADDRESS, execno reverts 0xe6fce6a5 for a non-EntryPoint caller, delegation and 0.0378 ETH re-read ok"
  claims: "c9f3fa0c4b20e15bf03f28f69541491369b9d07ecb2fac7193051fafb02d6fd6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Validation needs ECDSA recovering to ADDRESS after the co-signer (merkle, ownsig, ownraw, cosign); call functions answer only the EntryPoint (execgate, execno); funds-locked holds"
  claims: "6138d06fc21fd2a400cb7398a6fe5218066fff0fea123c6d065218c7d0a73e56"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 168 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "12e78679c1481103e12d04e5b4e5166e2a2b721eb41c29e4e2a7a966e6dbe564"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 329, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "b3c2dc4c777f5463aa7364343bbde59524b2458f77e510c91b3ccf21f0dc335f"
related: []
---

## What happens

This account runs unverified ERC-4337 logic via an EIP-7702 delegation, which keeps working. Operations run only via the EntryPoint and need a co-signer's approval and a signature recovering to the account itself. As real code its signatures stop recovering and it cannot send: its funds lock.

## Evidence

- The [delegated code](https://etherscan.io/address/0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a#code) accepts an operation only when ECDSA recovers the account's own address from its signature.
- Its [call functions](https://etherscan.io/address/0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a#code) revert for every caller but EntryPoint 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789.
- The [account](https://etherscan.io/address/0x7b121fbb6dde5cf206bfefbc575157d63101fbcc) holds 0.0378 ETH and ran an operation in [this transaction](https://etherscan.io/tx/0xb3aa05bbb9c397d98e791b03ac7123ab7e28cafa22a48907c9238e56c66ed6ce).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to 0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a (unverified on Etherscan, Sourcify and Blockscout; read from its disassembly). Selector 0x3a871cdd (ERC-4337 v0.6 validateUserOp) reverts unless CALLER is EntryPoint 0x5ff1...2789, splits the operation's signature, and asks the fixed contract 0x980d...083b isValidSignature(hash, co-signature) (a bool). If true, it decodes validUntil, validAfter, a Merkle root, a proof and a signature, checks the proof of keccak(validUntil, validAfter, userOpHash) against the root (0x05c4), then (0x05d9) keeps ADDRESS, recovers the signature over the eth-signed root and over the raw root with OpenZeppelin-style ECDSA (all-gas STATICCALL to 0x01) and returns success only when one equals ADDRESS; otherwise validation data 1. The call functions (0xb61d27f6, 0x47e1da2a and the short aliases 0x0000189a, 0x00004680) revert with 0xe6fce6a5 for any caller but the EntryPoint. Receive only logs incoming ETH. The code has no SLOAD, SSTORE or DELEGATECALL: no stored key, no ERC-1271 path for the account's own key and no self-call path. As a delegation the account keeps signing under EIP-8151 and its key can still send its own transactions; as real code the recovery returns nothing for ADDRESS and EIP-3607 stops its transactions, so no operation validates and the 0.0378 ETH stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 329 accounts delegate to this code (its copies list).
- Ruled out: erc1271 or stored key: the code has no SLOAD and makes no ERC-1271 call for the account's own key; both recoveries compare with ADDRESS only (0x05d9-0x069c). The one ERC-1271 call goes to the co-signer contract and is required in addition, not instead.
- Ruled out: direct path for another party: the call functions revert with 0xe6fce6a5 for any caller but EntryPoint 0x5ff1...2789, and the EntryPoint runs them only after validation passes.
- Ruled out: breaks-by-itself: the recovery forwards all gas; the family's replay 0x3524...5aa1 (account 0xf1f8...0df5) succeeds under EIP-8151 with the delegation in place.
- Ruled out: unused: an EOA with nonce 1 holding 0.0378 ETH, whose operation went through the EntryPoint on 2026-09-26 (block 26,058,613); EIP-7702 accounts get no copy rows.
- Ruled out: co-signer: 0x980df04b4e8c40bc728198f998459700d97f083b (unverified; owner 0xb8a663951791a0586e9edd8677d7489cfb7fdeb0) is in mode 0 and checks a recovered signer against its stored allowlist; its own keys are a stored-key question for that contract, not this account's notice.
- Ruled out: old card: filed LOW, impact liveness; an own-key notice is INFORMATIONAL and funds-locked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 336 -> 329, all accounts on the delegate at the block; keyed by it (#3670).
