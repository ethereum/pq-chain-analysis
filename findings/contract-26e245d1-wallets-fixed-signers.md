---
id: contract-26e245d1-wallets-fixed-signers
format: 2
title: 'Fixed owner key: if it takes code, anyone could pass with a junk signature'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes code; it cannot vouch in a stranger's transaction, so a junk signature
  would pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  code: bytecode
  code_url: https://etherscan.io/address/0x26e245d19b59e97d769e1dd2609fccda9b41d6d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: 'No function replaces the owner: move what it holds out and stop using it before the owner key''s account
  takes real code.'
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 5f3560e01c806356c91c6f1161004d57806356c91c6f146102855780638da5cb5b146102a457806395d89b41146102dd578063b07c411f146102f1576100bd565b806306fdde031461020057806318160ddd1461022a578063313ce5671461024b57806354fd4d5014610271576100bd56
  says: the dispatcher lists eight functions (no transfer, approve or permit) and sends anything else to the fallback
  for:
  - action
  - evidence-2
  - what
- id: owner-fn
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 5b5f80546002546001805460408051868152602081018083527fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f1490
  says: owner() recovers the owner from a fixed hash and the v, r and s held in storage slots 0, 2 and 1, zeroing
    the output word first
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the owner the stored signature recovers at the block
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-code
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: 'the owner''s account holds no code at the block: it is a plain key today'
  for:
  - justification
- id: owner-nonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: 3700
  says: 'the owner key has sent 3,700 transactions: it is in use'
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  is: 150000000
  says: the ETH this contract holds
  for:
  - notes
- id: caller-named
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 35606187013560601c33811461035f57
  says: the batch path requires the address in the signed data to be the caller
  for:
  - what
- id: cmp-batch
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff16146104ca57
  says: the batch path continues only when the recovered address equals owner()
  for:
  - evidence-1
  - what
- id: batch-call
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 5b5f604051808303815f865af1
  says: the batch path calls each target with value 0 and all remaining gas
  for:
  - what
- id: mark-used
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 5f908152600360205260409020805460ff19166001908117909155
  says: the batch path marks the signed key used in the mapping at slot 3
  for:
  - what
- id: sweep-caller
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff8216146105cf576040517f3cb959
  says: 0x56c91c6f requires its address argument to be the caller
  for:
  - what
- id: cmp-sweep
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff16146108f7576040517f5cd5d2
  says: 0x56c91c6f reverts unless the recovered address equals owner()
  for:
  - evidence-1
  - what
- id: sweep-send
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 5b5f61065e6106ec565b90505f8173ffffffffffffffffffffffffffffffffffffffff16476040515f6040518083038185875af1
  says: 0x56c91c6f then sends the contract's whole ETH balance to owner()
  for:
  - action
  - what
  - whose
- id: gas-all
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 5b6020604051602081039080840390855afa
  says: the precompile is called with all remaining gas
  for:
  - notes
- id: no-transfer-ownership
  selector: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
- id: owner-zero
  call: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  fn: owner()(address)
  override:
    '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: 'hypothetical for EIP-8151: stored v (slot 0) set to 0 so the owner''s recovery yields nothing; owner()
    then reads zero'
  for:
  - evidence-3
  - what
- id: open-sweep
  call: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000003eb5aa0bdac275c72e15d019d96fe4830a2c7a9312c99cf203c765a1735fa9aa0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: 'same hypothetical: 0x56c91c6f from any address with an invalid signature (v=0) does not revert; ETH goes
    to zero'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: closed-today
  call: '0x26e245d19b59e97d769e1dd2609fccda9b41d6d9'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000003eb5aa0bdac275c72e15d019d96fe4830a2c7a9312c99cf203c765a1735fa9aa0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: 'without the hypothetical the same call reverts today: the signature does not recover the owner'
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26e245d1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL (a key holder''s own migration notice): the owner is fixed
    at deployment by ecrecover over stored data and no function replaces it; every signed function needs the owner''s
    signature. Per the lead''s revised ruling, the card states that if the owner''s account takes real code the
    recovered owner and an invalid signature both read zero, so the signed functions accept anyone (impact funds-loss),
    backed by state-override checks with a control that reverts today; action: move holdings out and stop using
    it first, since no function replaces the owner. Refuter agreed and added override checks for the batch path;
    question on tokens received stays open (candidate). Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner fixed at deployment with no setter; override checks show owner() reads zero and both signed paths accept an invalid signature; controls revert today"
  claims: "bef35ce651756755584f8a098d87da7dde9e7ddaf21d5c2c08cd147521ed99d2"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "f0753969e385bf401234ca045c60ed1affcbcb98ae874da6939e0082192ee0b6"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers from a stored signature (owner-fn), no setter or ERC-1271, sweep pays only owner(); owner-zero/open-sweep show a junk signature passes: only the holder loses"
  claims: "595c83f589231224ba74c75a59dc1a290dd1e5b41f0c4efb231a4502a4341476"
related: []
---

## What happens

This unverified contract runs batches of calls and sends its ETH to its owner on the owner's ECDSA signature. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- The [code](https://etherscan.io/address/0x26e245d19b59e97d769e1dd2609fccda9b41d6d9#code) gets its owner by recovering a stored signature, and both signed paths require the signer to equal it.
- The [code](https://etherscan.io/address/0x26e245d19b59e97d769e1dd2609fccda9b41d6d9#code) has no ERC-1271 call and no function that replaces the owner.
- A [call](https://etherscan.io/address/0x26e245d19b59e97d769e1dd2609fccda9b41d6d9#code) with an invalid signature reverts today and goes through once the owner's recovery yields nothing.

## Reviewer notes

### Mechanism

Unverified runtime (2,899 bytes), from its disassembly. owner() (0x8da5cb5b, body at 0x06ec) returns ecrecover(0xa2538e6a..7f14, v=slot0, r=slot2, s=slot1); the constructor stores v=27, r=0x39b6..63f9, s=0x4f1b..39b7, which recover 0x3ef438c34ce51a697a24247fe033c4562c94f0fd offline (the tool's admin). The output word is zeroed before each STATICCALL to 0x01, so a recovery that returns nothing reads as 0. Fallback (0x00bd): with calldata of at least 0x75 bytes, r=cd[0:32], s=cd[32:64], v=cd[64], key=cd[65:97], and cd[97:117] must equal msg.sender (0x0343); used[key] (slot 3 mapping) must be unset; hash = keccak(chainid, this, caller, key, cd[117:]) under the eth_sign prefix; ecrecover must equal owner() (0x049a); then used[key]=1 and each packed (2-byte length, 20-byte target, data) is CALLed with value 0 (0x0172). A failed check does not revert: it logs a deposit event 0xe54c6868... 0x56c91c6f(r,s,v,key,to): to must be msg.sender; hash = keccak(chainid, this, to, key, 0x77) prefixed; used[key] must be unset (0x1f6d5aef), then set; ecrecover must equal owner() (0x5cd5d233); then CALLs owner() with SELFBALANCE (0x0688). Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing. Both SSTOREs (0x04e8, 0x07d6) write only used[key]; slots 0-2 are written only by the constructor. Precompile calls forward all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old claim (a token with a permit-like signed path beside a direct call): the dispatcher has no transfer, approve or permit; totalSupply returns 0 and decimals 18; no function compares msg.sender with owner(), so there is no signed shortcut.
- Ruled out: ERC-1271 for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code (no-1271, no-1271-legacy).
- Ruled out: A gas amount fixed below 6,100: all three precompile calls forward GAS (gas-all).
- Ruled out: Replay across contracts or chains: both signed hashes include chainid and address(this), and used[key] blocks reuse here.
- Ruled out: An owner setter: the dispatcher lists eight functions, none writes slots 0-2, and transferOwnership is absent (dispatch, no-transfer-ownership); the code has no DELEGATECALL, so it cannot be upgraded.

### Questions

- Which tokens has this address ever received, and what are its balances of them at block 26,438,999? Until its token transfer history is read, the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
