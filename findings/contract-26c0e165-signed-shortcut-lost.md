---
id: contract-26c0e165-signed-shortcut-lost
format: 2
title: wLINK holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26c0e165a265200431f93048372753cfbabeb87e'
  code: bytecode
  code_url: https://etherscan.io/address/0x26c0e165a265200431f93048372753cfbabeb87e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve by a direct call, not a signed permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x26c0e165a265200431f93048372753cfbabeb87e'
  is: contract
  bytes: 2762
  says: the address holds 2,762 bytes of real code
  for:
  - notes
- id: rec
  bytecode: '0x26c0e165a265200431f93048372753cfbabeb87e'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x26c0e165a265200431f93048372753cfbabeb87e'
  has: 6001600160a01b038116158015906106355750896001600160a01b0316816001600160a01b0316145b61068157
  says: permit continues only if the recovered address is non-zero and equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revstr
  bytecode: '0x26c0e165a265200431f93048372753cfbabeb87e'
  has: 5065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ''Permit: invalid signature'''
  for:
  - evidence-1
- id: permitcall
  bytecode: '0x26c0e165a265200431f93048372753cfbabeb87e'
  has: 5b61068c8a8a8a61069856
  says: after the signature check permit calls the internal approve with owner, spender and value
  for:
  - what
- id: appr
  bytecode: '0x26c0e165a265200431f93048372753cfbabeb87e'
  has: 5f61029e33848461069856
  says: approve calls the same internal approve with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dl
  bytecode: '0x26c0e165a265200431f93048372753cfbabeb87e'
  has: 5b834211156104ce57
  says: permit's first step compares block.timestamp with the deadline
  for:
  - what
- id: nonce
  bytecode: '0x26c0e165a265200431f93048372753cfbabeb87e'
  has: 5b6001600160a01b0387165f9081526005602052604081208054
  says: permit's next step loads the owner's nonce from the slot-5 mapping
  for:
  - what
- id: no1271
  selector: '0x26c0e165a265200431f93048372753cfbabeb87e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never names the ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271old
  selector: '0x26c0e165a265200431f93048372753cfbabeb87e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never names the legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: name
  call: '0x26c0e165a265200431f93048372753cfbabeb87e'
  fn: symbol()(string)
  is: wLINK
  says: the token's symbol is wLINK
  for:
  - notes
- id: bal
  call: '0x26c0e165a265200431f93048372753cfbabeb87e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd575b1f723f59a684774e855b2cbeb8e9b404b55'
  is: '500000000000000000000'
  says: account 0xd575…4b55 holds 500 wLINK
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26c0e165a265200431f93048372753cfbabeb87e'
  is: '0'
  says: the token contract holds 0 ETH
  for:
  - whose
- id: tx
  tx: '0x80c892720bb089fae89078f1619e9d4563606c17ee83bc8af883018cd6933248'
  to: '0x26c0e165a265200431f93048372753cfbabeb87e'
  ok: true
  says: a call to the token at block 25,922,312 (2026-09-07) succeeded
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26c0e165, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: wLINK permit is ECDSA-only, direct approve open; the refuter agrees
    with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "bf1e65353fb17be31ccd438377c84a733ab84388aec64329f9b95ff548299d87"
related: []
---

## What happens

Permit sets an allowance when an ECDSA signature recovers to the named holder; it never asks the holder via ERC-1271. Holders whose accounts take real code lose permit but still call approve; EIP-7702 delegations keep working. Permit checks only deadline, nonce and signature; last call 2026-09-07.

## Evidence

- The [bytecode](https://etherscan.io/address/0x26c0e165a265200431f93048372753cfbabeb87e#code) recovers the permit signer with ecrecover and reverts "Permit: invalid signature" unless it is the holder.
- The [bytecode](https://etherscan.io/address/0x26c0e165a265200431f93048372753cfbabeb87e#code) has no ERC-1271 selector; approve sets the caller's own allowance directly.
- The [latest call](https://etherscan.io/tx/0x80c892720bb089fae89078f1619e9d4563606c17ee83bc8af883018cd6933248) to the token in the 90 days to the block succeeded on 2026-09-07.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (code hash 0x9626…cf4, as in the dossier). permit (selector 0xd505accf) enters at 0x48c: it reverts if block.timestamp is past the deadline (0x48c-0x494), loads and increments nonces[owner] in slot-5 mapping (0x4ce-0x51d), builds the EIP-712 digest with the Permit typehash and DOMAIN_SEPARATOR, calls precompile 0x01 with all gas (0x5da-0x5f0), and requires the recovered address to be non-zero and equal to owner, else reverts 'Permit: invalid signature' (0x60d-0x680). It then calls the internal approve at 0x698, which writes allowance[owner][spender] (slot-4 mapping) and emits Approval. approve (0x095ea7b3) calls the same internal function with CALLER as owner (0x293-0x29d). No other gate sits on the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL forwards GAS (0x5ef-0x5f0).
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL; the scaffold reads it as not upgradeable.
- Ruled out: the code read matches the dossier's code hash 0x9626826a6ccf1ddece87d7b267e78838da40e43636db1d3b9533f56f3acabcf4.
- Ruled out: a signature that another party holds and the contract checks later: an allowance is set at once, and the holder can change it by approve, so it is not rechecked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
