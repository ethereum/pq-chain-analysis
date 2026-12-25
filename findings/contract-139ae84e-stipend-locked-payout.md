---
id: contract-139ae84e-stipend-locked-payout
format: 2
title: 'One payee''s code blocks both payees of a two-wallet splitter'
status: confirmed
severity: INFORMATIONAL
justification: 'A split pays both wallets in one call by transfer; if either wallet''s code refuses it, neither is paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x139ae84e57b35948cf3eff9baf1e83e149e23059"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x139ae84e57b35948cf3eff9baf1e83e149e23059#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2440
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay out what is held before either wallet''s account takes code that refuses 2,300 gas; neither wallet can be changed.'
evidence_level: bytecode
checks:
- id: split
  bytecode: '0x139ae84e57b35948cf3eff9baf1e83e149e23059'
  has: '63cfc54848'
  says: 'the code has the split function 0xcfc54848'
  for: [what, evidence-1, justification]
- id: wallets
  bytecode: '0x139ae84e57b35948cf3eff9baf1e83e149e23059'
  has: '73ac12c99ca790aef85e85cdef70282a6d04cb73c3'
  says: 'the first wallet is fixed in the code'
  for: [what, evidence-2, action, notes]
- id: wallet-2
  bytecode: '0x139ae84e57b35948cf3eff9baf1e83e149e23059'
  has: '7304d93a6a04a1ffcc4aa2034e3bfbfa90a099e572'
  says: 'the second wallet is fixed in the code'
  for: [what, evidence-2, action, notes]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73ac12c99ca790aef85e85cdef70282a6d04cb73c331611fe0527fcfc548480000000000000000000000000000000000000000000000000de0b6b3610000527fa764000000000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073139ae84e57b35948cf3eff9baf1e83e149e230595af161200052611fe05173ac12c99ca790aef85e85cdef70282a6d04cb73c33103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000007facf7419d98000'
  says: 'a third party''s split of 1 ETH pays the first wallet 0.575 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73ac12c99ca790aef85e85cdef70282a6d04cb73c331611fe0527fcfc548480000000000000000000000000000000000000000000000000de0b6b3610000527fa764000000000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073139ae84e57b35948cf3eff9baf1e83e149e230595af161200052611fe05173ac12c99ca790aef85e85cdef70282a6d04cb73c33103612020526040612000f3'
    '0xac12c99ca790aef85e85cdef70282a6d04cb73c3':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x04d93a6a04a1ffcc4aa2034e3bfbfa90a099e572'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: payee-2-code
  code: '0xac12c99ca790aef85e85cdef70282a6d04cb73c3'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x139ae84e57b35948cf3eff9baf1e83e149e23059']
  is: 1627514570206407830
  says: 'the contract holds 1.6275 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both stipend transfers revert on failure (CALLs at 0xe9, 0x13d); push runs pay a plain wallet and revert once coded; no owner or setter in the code"
  claims: "3d59ac91b2358403ff91d619939a14d706e547f54a0cc66fd21acbd6d35b0aa1"
related: []
---

## What happens

This splitter pays two wallets fixed in its code, in one call that anyone can make, each with transfer. ETH sent to it is split the same way on arrival. If either wallet's account has code that can't take the 2,300-gas stipend, the split reverts for both, and so does ETH on its way in.

## Evidence

- [The split function](https://etherscan.io/address/0x139ae84e57b35948cf3eff9baf1e83e149e23059#code) is open to anyone and pays both wallets with a 2,300-gas transfer in one call; a refusal reverts it.
- [The contract](https://etherscan.io/address/0x139ae84e57b35948cf3eff9baf1e83e149e23059#code) holds 1.6275 ETH, which anyone can still split between 0xac12c99c and 0x04d93a6a.

## Reviewer notes

### Mechanism

0xcfc54848(amount) sends fixed parts of the amount to 0xac12c99c and then to 0x04d93a6a, each with a CALL that carries the 2,300-gas stipend and reverts on failure; the receive function runs the same split on what arrives. 0x625f3127, also open to anyone, sends the whole balance to 0xac12c99c alone, so that wallet can still be paid when the other one is coded; with code at 0xac12c99c nothing gets out at all. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). The contract was read for #4209 or the 1 to 10 ETH tier and left out because anyone can send the payout; the ruling of 2026-12-22 04:48 on #4338 puts it back in.

Whose money: the two wallets'. Who they are is not established.

At the block: balance 1.6275 ETH. 0xac12c99c: no code; 0x04d93a6a: no code. There is no owner and no setter in the code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a setter for the wallets or an owner: none in the code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; no refused account is established at 26,699,774.
