---
id: safe-c0614578-owner-ecdsa-keys
format: 2
title: "Four forged owner keys take this Safe's ETH and its validators' stake"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys take its ETH and its validators' stake; the owners can swap in post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: '0xc06145782f31030db1c40b203be6b0fd53410b6d'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 106793737
  basis: escrow
activity: {}
impact: funds-loss
action: Swap owner keys with swapOwner for post-quantum signer contracts answering the legacy isValidSignature(bytes,bytes).
evidence_level: executed
checks:
- id: singleton
  storage: '0xc06145782f31030db1c40b203be6b0fd53410b6d'
  slot: '0x0'
  is: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  says: the proxy runs the Safe 1.4.1 singleton
  for:
  - what
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction runs any call once the signatures pass
  for:
  - justification
  - what
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: a signature with v 27 or 28 is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be in the owner list; the owner's account is not asked
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner signs through ERC-1271 (v = 0)
  for:
  - action
  - justification
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 99
  - 109
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces one owner by another address, callable by the Safe itself
  for:
  - action
  - justification
- id: self
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: authorized functions are reached only through the Safe's own execTransaction
  for:
  - action
  - justification
- id: threshold
  call: '0xc06145782f31030db1c40b203be6b0fd53410b6d'
  fn: getThreshold()(uint256)
  is: 4
  says: four owner signatures are needed
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0xc06145782f31030db1c40b203be6b0fd53410b6d'
  fn: getOwners()(address[])
  is:
  - '0x5ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f'
  - '0xa0988fafe56f4e103c8a592257c1af3f17890597'
  - '0x6d288a7299838ca5ffe759cf4ca320e05a832f59'
  - '0x3644220f89edf06ff8ae85d2652d985c831e6ff4'
  - '0xd3b6160001a6e1941f077ec7a1dd8c05e35d2f68'
  - '0x46df87617f7bc93371c6d969bdbee8c998fc0555'
  - '0xba6be667fc0045f15535f576533fc0cf436905b9'
  says: the Safe has seven owners
  for:
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc06145782f31030db1c40b203be6b0fd53410b6d'
  is: '68501902998958387234392'
  says: the Safe holds 68,502 ETH
  for:
  - what
  - evidence-2
- id: eoa-1
  code: '0x5ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-2
  code: '0xa0988fafe56f4e103c8a592257c1af3f17890597'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-3
  code: '0x6d288a7299838ca5ffe759cf4ca320e05a832f59'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-4
  code: '0x3644220f89edf06ff8ae85d2652d985c831e6ff4'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-5
  code: '0xd3b6160001a6e1941f077ec7a1dd8c05e35d2f68'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-6
  code: '0x46df87617f7bc93371c6d969bdbee8c998fc0555'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-7
  code: '0xba6be667fc0045f15535f576533fc0cf436905b9'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: sent-1
  nonce: '0x5ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f'
  min: 927
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: sent-2
  nonce: '0xa0988fafe56f4e103c8a592257c1af3f17890597'
  min: 6
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: sent-3
  nonce: '0x3644220f89edf06ff8ae85d2652d985c831e6ff4'
  min: 4
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: sent-4
  nonce: '0x46df87617f7bc93371c6d969bdbee8c998fc0555'
  min: 1
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: sent-5
  nonce: '0xba6be667fc0045f15535f576533fc0cf436905b9'
  min: 3
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: module
  call: "0xc06145782f31030db1c40b203be6b0fd53410b6d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0xc06145782f31030db1c40b203be6b0fd53410b6d", 0, 50]
  is: [["0x0a194847ec1164fe51ddabf19dd65b5d4333687b"], 0]
  says: "it has one delegate for this Safe"
  for: [notes]
- id: delegate-tokens
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokens(address,address)(address[])"
  args: ["0xc06145782f31030db1c40b203be6b0fd53410b6d", "0x0a194847ec1164fe51ddabf19dd65b5d4333687b"]
  is: ["0x0000000000000000000000000000000000000000"]
  says: "whose only allowance is for ETH"
  for: [notes]
- id: allowance
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xc06145782f31030db1c40b203be6b0fd53410b6d", "0x0a194847ec1164fe51ddabf19dd65b5d4333687b", "0x0000000000000000000000000000000000000000"]
  is: [0, 0, 0, 0, 1]
  says: "and that allowance is zero, so the delegate can send nothing"
  for: [notes]
- id: no-guard
  storage: "0xc06145782f31030db1c40b203be6b0fd53410b6d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: legacy
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  lines:
  - 5
  - 19
  has: function isValidSignature(bytes memory _data, bytes memory _signature) public view virtual returns (bytes4);
  says: the interface asked is the legacy isValidSignature(bytes,bytes), magic value 0x20c13b0b
  for:
  - action
- id: sel-legacy
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: '0x20c13b0b'
  says: the singleton's code holds the legacy magic value 0x20c13b0b
  for:
  - action
- id: sel-final
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is absent from the singleton, so an owner contract that answers only
    that one does not count
  for:
  - action
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/c0614578.tsv"
  says: "the Safe's 34 active validators at the block, with 69,658 ETH; the credentials name this Safe"
  for: [what, evidence-3, justification, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "four test keys order all 34 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, justification, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: merge-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/output.txt"
  says: "four test keys order one of its validators merged into another wallet's validator, and the request goes out"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-c0614578, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-12): a 4-of-7 Safe 1.4.1 (68,320 ETH); owners are plain ECDSA
    keys, five exposed; checkNSignatures never asks the owner''s account; fix: swapOwner to post-quantum signer
    contracts answering the legacy isValidSignature(bytes,bytes) (Claude named the interface after settling; a fresh
    refuter agrees, as two did before on the rest). The Allowance Module''s one delegate has a 0 ETH allowance.
    Claude read the sheet.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "2fa2ecdf2beb3c5621804648669b8a273fd51fb16cc81ec0e455ef5e1e417f2d"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "3dfcc4e25a5c2a27e13c69f371c49e6517d1f516adc87e44984615d0d13a8efb"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "a03be2600996a9a737010c7e25b4a56c4f6110543f73b7e04376479053451a69"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All node and source checks hold; the records show 34 validators with 69,658.04 ETH, and a fork run where four test keys order all 34 to exit and three are refused."
  claims: "a0689a3c14950f6d72282bd282e41f9d8d673dc85ed1332fa5c534e99dda95e1"
related: []
---

## What happens

This Safe obeys four of its seven owners, all ECDSA keys. A quantum attacker who derives four of them takes the 68,502 ETH it holds. It can also order the Safe's validators to exit, and their 69,658 ETH then arrives in the Safe three to four weeks later.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) accepts an owner's ECDSA signature and never asks the owner's account.
- [The Safe](https://etherscan.io/address/0xc06145782f31030db1c40b203be6b0fd53410b6d) holds 68,502 ETH and needs 4 of its 7 owners; five owners have sent transactions, so their public keys are on-chain.
- The [active validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/c0614578.tsv) pay out to this Safe. On a fork, four test keys in the owners' places order [all 34](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; with one key fewer it's refused.

## Reviewer notes

### Mechanism

The SafeProxy delegates to the Safe 1.4.1 singleton (slot 0). execTransaction hashes the Safe transaction, increments the nonce and calls checkSignatures, which needs threshold (4) signatures in checkNSignatures. For v = 27/28 (and v > 30, eth_sign) the signer is ecrecover's result; it only has to be in the owners list and in ascending order (line 331). v = 0 asks a contract owner through ERC-1271; v = 1 accepts an approved hash or msg.sender == owner, both from the owner's own key. Nothing asks an EOA owner's account, so an owner that moves its account to post-quantum authorisation at the same address is still forgeable here. The fix is swapOwner (self-call via execTransaction with 4 signatures) to contract owners that verify post-quantum signatures through ERC-1271; this needs at least four of the seven owners replaced and the owners acting together, hence MEDIUM (fix by owners migrating / several parties).

The Safe is also the withdrawal address of 34 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, this Safe's own take 1.2 more at 256 ETH an epoch, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

The Safe can also order the stake merged into a validator of the attacker's (EIP-7251), and then it never passes through the Safe. An order for one of its validators ran on a fork. What the beacon chain does with either order follows from its spec and wasn't run.

### Checks

- `value.usd` is the stake the run orders out, 69,658.04 ETH at $1,533.11 (census ruling on #209, 2026-12-31). The Safe itself holds 68,501.90 ETH.
- Header facts: this address alone, at block 26,738,500.
- Ruled out: key-state: all seven owners are EOAs with empty code; five have sent transactions (nonces 928, 6, 4, 1, 3), so four keys are exposed even ignoring signatures posted in Safe calldata.
- Ruled out: another way in. The Allowance Module is enabled, with one delegate, whose allowance is zero (module to allowance). No guard is set (no-guard).

### History

- 2026-12-13: back to candidate: whose not established (task #2283).
- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: the validators' stake added, and every state read again at block 26,738,500 (#6709).

### Questions

- Whose money is it? The ETH it holds and the stake could be its owners' own or others'; no read shows which.
