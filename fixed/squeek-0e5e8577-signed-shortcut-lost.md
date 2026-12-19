---
id: squeek-0e5e8577-signed-shortcut-lost
format: 2
title: Squeek holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  name: Squeek
  code: bytecode
  code_url: https://etherscan.io/address/0x0e5e85770873d669b2eb8068ec49d637ee2813bc#code
  copies: 3
  family: eb0d5fb87df4f4c27f3727abdbe5bd1e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 333
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: name()(string)
  is: Squeek
  says: the token calls itself Squeek
  for:
  - name
  - what
- id: symbol
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: symbol()(string)
  is: SQK
  says: the token's symbol is SQK
  for:
  - what
- id: supply
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: totalSupply()(uint256)
  is: '105000000000000000000000000'
  says: the token has its whole supply issued at this address
  for:
  - what
- id: permit-fn
  selector: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: ecrecover-call
  bytecode: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile at address 1 and forwards all remaining gas
  for:
  - evidence-1
- id: invalid-signer
  bytecode: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  has: 4b800e46
  says: the code holds the permit's invalid-signer error
  for:
  - notes
- id: no-1271
  bytecode: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-3
  - what
- id: permit-ok
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c1f13665d581dbad89601e9eb6fb7cbb02097417d3ed44d70c5180127507001ad02be32eb2358ef05f5f32a946edd4bc8aa5a8f56be063149c564be49a8cece44'
  from: '0x0000000000000000000000000000000000000003'
  reverts: false
  is: 0x
  says: a signature by one address for itself is accepted when another address sends it
  for:
  - evidence-1
  - what
- id: permit-allowance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000e5e85770873d669b2eb8068ec49d637ee2813bc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e4d505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c1f13665d581dbad89601e9eb6fb7cbb02097417d3ed44d70c5180127507001ad02be32eb2358ef05f5f32a946edd4bc8aa5a8f56be063149c564be49a8cece44000000000000000000000000000000000000000000000000000000000000000000000000000000000e5e85770873d669b2eb8068ec49d637ee2813bc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044dd62ed3e00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: in one call, the permit sets the signer's allowance for the spender to the signed amount
  for:
  - evidence-1
  - justification
  - what
- id: allowance-zero
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: allowance(address,address)(uint256)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000002'
  is: 0
  says: the signer has no allowance for that spender before the permit
  for:
  - evidence-1
- id: permit-wrong-owner
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c1f13665d581dbad89601e9eb6fb7cbb02097417d3ed44d70c5180127507001ad02be32eb2358ef05f5f32a946edd4bc8aa5a8f56be063149c564be49a8cece44'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: '0x4b800e46'
  says: the same signature is refused when the holder named in the call is another address
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-value
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c1f13665d581dbad89601e9eb6fb7cbb02097417d3ed44d70c5180127507001ad02be32eb2358ef05f5f32a946edd4bc8aa5a8f56be063149c564be49a8cece44'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: '0x4b800e46'
  says: the same signature is refused when the signed amount is changed
  for:
  - evidence-1
- id: approve-direct
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 7
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: the holder's own direct approve call succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-tx
  tx: '0xe3c62d36b6420ed676a06d3e68f68cf5e28d2db221f7385c19cc248a41491aec'
  to: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  ok: true
  says: a holder's approve transaction to this token succeeded
  for:
  - evidence-2
- id: approve-log
  logs: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26332607
  to: 26332607
  topics:
  - '0x000000000000000000000000c9de1e6190816d81f3e34fb2f1e91eca175fb9b8'
  - '0x0000000000000000000000000439e60f02a8900a951603950d8d4527f400c3f1'
  count: 1
  has: '0xc835a6020364913915'
  says: that transaction's Approval event sets the sender's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mining
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: mining()(address)
  is: '0xd1982578b3603023a656d7b5a94d4a82b8356cdf'
  says: the token names its mining contract
  for:
  - notes
- id: mint-gate
  call: '0x0e5e85770873d669b2eb8068ec49d637ee2813bc'
  fn: mintForCheckpoint(uint64,uint256)(uint256)
  args:
  - 1
  - '1000000000000000000'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: '0xd26e8858'
  says: minting is refused to anyone but the mining contract, without a signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e5e8577, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Squeek (SQK), unverified, 5,304 bytes, not a proxy, holds nothing. Stock OpenZeppelin ERC20Permit:
    permit recovers with ecrecover and reverts InvalidSigner unless the recovered address is the named holder, then
    sets the allowance; approve sets the caller''s own allowance with no guard. A holder whose account takes real
    code loses the permit way and keeps approve. PQ-19, INFORMATIONAL, liveness: a way of signing is lost, no right.
    The permit is live at the block (a signature by 0x7099 accepted from another sender set an allowance in a Multicall3
    call; the same signature with another owner reverts), no ERC-1271 selector is in the code, and no fixed gas
    amount or other signature path exists. Evidence level bytecode, so the card stays a candidate; the refuter re-ran
    every check at the block. The two other addresses running this code were not read; this card is this address''s
    own.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ecrecover and reverts unless it equals the named holder (a real signature sets an allowance; another holder is refused), approve works by direct call, and neither ERC-1271 selector is in the code."
  claims: "0c8523d42d30e402ecc369633b7db56f749f3902faa3217ab59e01f48c5c8a01"
related: []
---

## What happens

Squeek is an ERC-20 token: a holder can set a spender's allowance with an ECDSA-signed permit, which a third party can send, or with a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x0e5e85770873d669b2eb8068ec49d637ee2813bc#code) takes an ECDSA signature for the holder named in the call: one holder's signature sets its allowance, and the same signature is refused for another holder or amount.
- [approve](https://etherscan.io/tx/0xe3c62d36b6420ed676a06d3e68f68cf5e28d2db221f7385c19cc248a41491aec) sets the caller's own allowance with no signature.
- [The code](https://etherscan.io/address/0x0e5e85770873d669b2eb8068ec49d637ee2813bc#code) has neither ERC-1271 signature check (0x1626ba7e nor the legacy 0x20c13b0b), so it cannot ask a holder with real code to sign another way.

## Reviewer notes

### Mechanism

The code is unverified; this was read from its bytecode and from calls at the block. Its one call instruction is a STATICCALL to the ecrecover precompile at address 1 that forwards all remaining gas, and permit is the function that takes a signature. permit builds the EIP-2612 digest (eip712Domain() reports name Squeek, version 1, chain 1, this address) and reverts with ERC2612InvalidSigner unless the recovered address is the owner argument; on success it writes allowance[owner][spender]. approve (0x095ea7b3) writes the caller's own allowance. Neither ERC-1271 selector is present, so a holder that has real code has no contract-signature path here.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector is in the code, and permit takes only v, r and s.
- Ruled out: a fixed gas amount on the recovery: the code's only call instruction is the ecrecover STATICCALL, which forwards all remaining gas, so nothing fails for everyone.
- Ruled out: another signed function: the only other privileged function, mintForCheckpoint, is gated on msg.sender being the mining contract 0xd1982578b3603023a656d7b5a94d4a82b8356cdf, not on a signature, and reverts for anyone else.
- Ruled out: a proxy or an implementation used alone: the address runs its own code with no proxy slot, the token's supply is issued at it, and it is called (an approve transaction at block 26,332,607).
- Ruled out: the other addresses that run this code: the study's tables count three in this family; this card is this address's own, and their state was not read here.
- Ruled out: a rated finding instead of a notice: the permit is checked in the same call that uses it, and the holder keeps approve, so nothing is locked.
- Ruled out: a real permit transaction to cite: none was found among the token's recent incoming transactions, so the permit path is shown by read-only calls at the block, not by a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
