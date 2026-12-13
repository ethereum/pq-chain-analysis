---
id: contract-343eadbd-fixed-gas-recovery
format: 2
title: Unused plasma chain will reject every transfer signature under EIP-8151
status: candidate
severity: CRITICAL
justification: The signature check gets a fixed 3,000 gas and the code cannot change, so it fails for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  code: bytecode
  code_url: https://etherscan.io/address/0x343eadbdff2eee8fea52e8204d6e58491a9e931a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Leave this contract unused and do not set it up; its fixed-gas signature check cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  has: 602060c0608061476060006001610bb8f15060c05161458051146110a157600080fd
  says: precompile 0x01 gets a constant 3,000 gas, its success flag is dropped, and the code reverts unless the
    output equals the sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: unset
  call: '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  fn: isSetup()(bool)
  is: false
  says: the plasma chain was never set up
  for:
  - what
- id: no-operator
  call: '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no operator is set
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: open-setup
  call: '0x343eadbdff2eee8fea52e8204d6e58491a9e931a'
  data: '0xf00e5686000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: setup(address,uint256,address) succeeds when an arbitrary account calls it
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-14
reviews:
- who: r-343eadbd, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-loss, not liveness. The fixed-gas check kills challengeSpentCoin, challengeInvalidHistoryWithTransaction,
    respondTransactionInclusion and respondInvalidHistoryTransaction, while beginExit and finalizeExit stay open.
    Once the chain is used, a spent coin can be exited unchallenged and an honest exit of a received coin can be
    cancelled. What happens (what-2) should say this, not only that the check reverts. (the card was edited after
    this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Plasma Group style plasma chain (Vyper): its transfer-signature check, inside public function
    0x53f3c871 (checkTransactionProofAndGetTypedTransfer, body 0x8ae-0x11ab), calls the recovery with a constant
    3,000 gas, drops the success flag and reverts unless the output equals the sender; under EIP-8151 it always
    reverts. No proxy, no upgrade function. Kept as PQ-14 CRITICAL (a fixed gas amount with no update path is CRITICAL
    whatever the contract holds); a candidate on bytecode evidence. It was never set up, has no operator and holds
    no ETH; anyone can call setup. Correction on the refuter''s objection: impact changed from liveness to funds-loss,
    because challengeSpentCoin, challengeInvalidHistoryWithTransaction, respondTransactionInclusion and respondInvalidHistoryTransaction
    self-call 0x53f3c871 and revert when it fails, while beginExit makes no self-call, so once the chain is in use
    a spent coin could exit unchallenged; I located the fixed-gas sequence (0x107f) inside 0x53f3c871''s dispatcher
    range myself. Card text unchanged.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode shows CALL to 0x01 with 0x0bb8 gas, success popped, output compared to sender with revert; no proxy or upgradeTo, and setup is still open to anyone"
  claims: "99f884d0d6d2936253b0986427feb32ece00d02a048b1649ccff80ae48e3940a"
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode 0x107f-0x10a0 calls recovery with 3000 gas and reverts on mismatch; pinned reads show setup is open, no operator and no ETH; the impact now states liveness."
  claims: "af6f2c301c62ce143044fdb86c8ac746f8e8672206ead701eec99330e8fc4c24"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x108f: CALL(3000, 0x01), POP, then MLOAD(0xc0) EQ MLOAD(0x4580) else REVERT, as the card says; node checks hold (not set up)"
  claims: "498dc5a8fcf005c3fd045a6d7fdda30c864bd32e186318e246442f42604f1688"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime 0x1073-0x10a1: PUSH2 0x0bb8 CALL to 0x01, success popped, output must equal the sender or REVERT; no proxy or upgradeTo; never set up and no ETH, so liveness holds."
  claims: "657335c780753b055514e4580da9f6b2f989f4f689f7d2972125911de1b80dbb"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "f552be8fa4fb2a077b8161b8ff7dea90d951f3bcd475e7339cda08287dd6656d"
related: []
---

## What happens

This plasma chain contract checks transfer signatures by calling the recovery with a fixed 3,000 gas and reverts unless its output matches the sender. EIP-8151 makes every recovery cost more, so that check always reverts. It was never set up and holds no ETH, but anyone can still call setup.

## Evidence

- The [deployed code](https://etherscan.io/address/0x343eadbdff2eee8fea52e8204d6e58491a9e931a#code) calls the recovery with 3,000 gas, drops the result flag and reverts unless the output equals the sender.

## Reviewer notes

### Mechanism

Unverified Vyper code. At 0x1073-0x10a1 the transaction check calls precompile 0x01 with a constant 3,000 gas (PUSH2 0x0bb8 CALL), pops the success flag, then compares the word at memory 0xc0 (the call's output buffer) with the sender stored at 0x4580 (read just before from the serializer contract named in slot 0x11) and reverts on mismatch. Under EIP-8151 a recovery needs 3,200 or 6,100 gas, so the call fails and 0xc0 still holds the storage key hashed just before (a 256-bit slot number, not an address), so the comparison fails and the check reverts. Function 0x53f3c871 holds this check, and four other entry points call 0x53f3c871 on this contract (PUSH4 0x53f3c871 at 0x2716, 0x2e2b, 0x34bd, 0x3e11). At the block isSetup() is false, operator() and serializer() are zero, nextPlasmaBlockNumber() is 0, and setup(address,uint256,address) succeeds from an arbitrary caller in eth_call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector; the tool found no DELEGATECALL.
- Ruled out: a handled failure: the success flag is popped and the comparison against the sender reverts on mismatch.
- Ruled out: not in use as implementation code: no proxies or copies point here; it is a standalone deployment whose setup is still open to anyone, so the path is not closed for good.
- Ruled out: the earlier note's claim that challenges against spent coins fail (funds loss): the four callers cannot be named from unverified bytecode, so the card states liveness only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
- 2026-12-08: OpenAI second reading narrows impact to liveness; the bytecode check demonstrates a revert, not the earlier review's claimed loss path.

### Questions

- Whose money is at stake? The plasma chain was never set up and holds nothing; no call or source shows a depositor or an operator.
