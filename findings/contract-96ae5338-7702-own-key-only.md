---
id: contract-96ae5338-7702-own-key-only
format: 2
title: Account's relayed calls stop if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account installs this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96ae533814f9a128333a2914a631b9ae690e2b0a'
  code: decompiled
  code_url: code/0x4c77a2600385fe3a00a83db7aa1398daa25ea34fcf91e205ad0e2e0d0eff9f12.sol
  copies: 3
  family: '0x849784187129b3d5af7a6c9ff188965117a5a00dc52f4656f45e1784f6b56963'
value:
  usd: 793
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's funds out first, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x96ae533814f9a128333a2914a631b9ae690e2b0a'
  is: delegation
  target: '0x44064ce49bf4b297e9524e293d27a138b66003af'
  says: the account is an EOA delegated by EIP-7702 to this logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: selfcmp
  bytecode: '0x44064ce49bf4b297e9524e293d27a138b66003af'
  has: 5b6001600160a01b0316146105a4576040516337e8456b
  says: the recovered address is compared with ADDRESS (pushed before the recovery) and a mismatch reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x44064ce49bf4b297e9524e293d27a138b66003af'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: relgate
  bytecode: '0x44064ce49bf4b297e9524e293d27a138b66003af'
  has: 33739ccc2f3ecde026230e11a5c8799ac7524f2bb29414
  says: the signed function accepts only calls from the fixed contract 0x9ccc2f3e
  for:
  - what
- id: wg-disp
  bytecode: '0x44064ce49bf4b297e9524e293d27a138b66003af'
  has: 63813f3f44146101a457
  says: the dispatcher sends selector 0x813f3f44, withdrawGas(address,uint256), to its body
  for:
  - notes
- id: wg-gate
  bytecode: '0x44064ce49bf4b297e9524e293d27a138b66003af'
  has: 336001600160a01b037f00000000000000000000000014e1959161bf23a8ce548d91ab01e7dcfeff8fa916146103d157
  says: withdrawGas goes on only when the caller is the fixed key 0x14e19591, an immutable in the code
  for:
  - notes
- id: wg-send
  bytecode: '0x44064ce49bf4b297e9524e293d27a138b66003af'
  has: 5b5f826001600160a01b0316826040515f6040518083038185875af1
  says: it then makes a plain CALL with value to the address given, with no signature check on the way
  for:
  - notes
- id: nonce
  nonce: '0x96ae533814f9a128333a2914a631b9ae690e2b0a'
  is: 41256
  says: the account has sent 41,256 transactions
  for:
  - evidence-2
  - whose
- id: nonceold
  nonce: '0x96ae533814f9a128333a2914a631b9ae690e2b0a'
  is: 41229
  at: 26000000
  says: the account was still sending transactions after block 26,000,000
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96ae533814f9a128333a2914a631b9ae690e2b0a'
  is: '439082305058153910'
  says: the account holds about 0.44 ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96ae5338, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to unverified logic 0x44064ce4: its onCall, callable only by
    one fixed contract (0x9ccc2f3e, a live proxy), recovers a signature with all gas and reverts unless it is the
    account''s own address; no ERC-1271 selector. If the account installed this logic as real code, its own signatures
    would stop counting; the delegation keeps working: a migration notice (PQ-20), re-rated from the old LOW to
    INFORMATIONAL, a candidate on bytecode evidence. Impact liveness: the logic''s immutable OWNER 0x14e19591 can
    send the account''s ETH out with withdrawGas, no signature (the refuter''s bytecode checks). In use: nonce 41,229
    at block 26,000,000, 41,256 at the block. This address only, not its 3 copies. The refuter agreed. Read by the
    reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate bytecode (0x44064ce4) recovers and reverts unless the signer equals ADDRESS (selfcmp/rec), matching PQ-20's own-key-only account logic."
  claims: "d92eb7fc14d1b6467b82782c56429e7850f0e774296cbd20152a72cbd72ac642"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Delegate code (unverified) compares the recovered address with the account itself and reverts otherwise. All 7 checks re-ran ok on the node at block 26,438,999."
  claims: "2d3430f504c0508487880604e8de5a91e2d4c3f0c1c8375ee7eb2401a78e1cea"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok). The new checks wg-disp, wg-gate and wg-send back the notes: withdrawGas (0x813f3f44) runs only for the immutable key 0x14e19591 and sends ETH to the address given with a plain CALL, with no signature. impact stays liveness: that exit survives real code."
  claims: "577d908aef4f2fdd91f1b1c45b1e2b74ab6cc6efe629efec8c0df33f83f7db0f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "fff9ed7f1c69b357b4d37c1911507a29867f368100580896546477661308cb49"
related: []
---

## What happens

This account delegates to logic whose relayed call, sent by one fixed contract, recovers a signature and accepts it only when it is the account's own key. If the account takes this logic as real code, those signatures stop counting; the delegation keeps working.

## Evidence

- [Delegate code](https://etherscan.io/address/0x44064ce49bf4b297e9524e293d27a138b66003af#code) (unverified) compares the recovered address with the account itself and reverts otherwise.
- [The account](https://etherscan.io/address/0x96ae533814f9a128333a2914a631b9ae690e2b0a) is an active key with an EIP-7702 delegation and holds about 0.44 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x44064ce4 (unverified). Selector 0xab98c5f8 first requires msg.sender to be the fixed contract 0x9ccc2f3e, builds an EIP-712 digest, recovers the signer by a STATICCALL to the precompile with all remaining gas, compares the result with ADDRESS (the account itself) and reverts with 0x37e8456b on a mismatch, then makes a call to the fixed contract 0x5c7bcd6e. withdrawGas (0x813f3f44) is gated on msg.sender being the fixed key 0x14e19591 and sends the account's ETH to the address it is given, with no signature (checks wg-disp, wg-gate, wg-send). The account still sends its own transactions with its key.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 or other key: the only comparison after the recovery is with ADDRESS (bytes 1405-1428).
- Ruled out: a fixed gas amount: the precompile call forwards GAS (bytes 2183-2206), so the new price breaks nothing.
- Ruled out: dormancy: the account's nonce rose from 41,229 at block 26,000,000 to 41,256; the relayed path itself shows no call in the study's 90-day window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: the withdrawGas exit is backed by checks of the delegate's code (#3895).
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
