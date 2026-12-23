---
id: contract-6d15d581-7702-own-key-only
format: 2
title: Account's signatures stop working if it takes DeBox logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0x6d15d581026927a859d33d83754b28339f5c6960'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x6d15d581026927a859d33d83754b28339f5c6960#code
  proxy_of: null
  copies: 1
  family: '0xec126d2ca91b348ef4ed00726c88756dd0ee29cb76a40cad737a40f74c9c1270'
  upgradeable: null
  admin: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4, DeepSeek
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at the block: the account delegates to 0x5875d41c; the logic has isValidSignature and answers the ERC-1271 magic value to the account's own key and 0xffffffff to another; the account has nonce 1 and 0.304689 USDT; as real code its key recovers nothing and it cannot send, so its funds lock. Candidate with no open question."
  claims: "d213f8155cf5796fbe616b1db2efc97a0d2881dba9b4644364e840735d5de6ab"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Own/other isValidSignature and execute calls show only the account's key (or its own call) works; owner and strangers revert; relayer path read live; refs back EIP-8151/3607."
  claims: "179dbc85c6ae6b9058a2bbb06807c30c42183c1f368c119dee60d6d1bede367d"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "341262eb8a24c774a68fa3c19d5c66af14c9280bffbb268b305f007ba2451a6a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other and the exec-* calls show only the account's own signature or call works; the bytecode has no other acting entry; USDT is priced and value.usd is 0, so liveness holds."
  claims: "4085c3c5add7c1e00ba4e86dcdd86bebd27be2cddcbe3cbc8711eb2c76dcae27"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only four words of What happens changed, to fit 300 characters. Every check re-ran ok: only the account's own signature or call works, USDT is priced and value.usd is 0, so liveness holds."
  claims: "db5202434b3d91e7abb79a1b3816e20e322f160b86d0186b363de8215f9e776d"
related: []
checks:
- id: logiccode
  code: '0x5875d41c1261002786005199dab0cbfc396c680f'
  is: contract
  bytes: 5002
  says: the address holds 5,002 bytes of runtime code
  for:
  - notes
- id: sel
  selector: '0x5875d41c1261002786005199dab0cbfc396c680f'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature selector
  for:
  - what
  - justification
  - evidence-1
- id: own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000412bb53e516cc84ff133fcc4375ad466d8fff90c38b53bd841a1f15648f6e3bfd30060b9f1cc61e91b8b352d28f295ac5d463f1988d3b5551bdbe5f0501d9b5ce71b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: an account given a delegation to this code (one throwaway key) answers the ERC-1271 magic value to a signature
    made by its own key
  for:
  - evidence-1
  - justification
  - what
  - action
- id: other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x1626ba7eaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004148cf35339ae19c2cb7c8dbe85ce3a48053a8697dc87eafa0f6c49179284277665dd958ece0f8fc60d2e37446ab4a5b9e38d6afc3f2b9321d4a6592283b612eab1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same account and hash, with a signature made by another key, gets 0xffffffff, not the magic value
  for:
  - evidence-1
  - what
- id: execsel
  bytecode: '0x5875d41c1261002786005199dab0cbfc396c680f'
  has: '633b9d435a'
  says: the dispatcher routes selector 0x3b9d435a, the logic's execute of a call batch
  for:
  - what
- id: execself
  bytecode: '0x5875d41c1261002786005199dab0cbfc396c680f'
  has: '303303610636'
  says: execute compares ADDRESS with CALLER and runs the batch directly only for the account's own call
  for:
  - what
  - action
- id: execsig
  bytecode: '0x5875d41c1261002786005199dab0cbfc396c680f'
  has: '9060018060a01b03163014'
  says: otherwise the masked recovered signer must equal ADDRESS, the account itself
  for:
  - what
  - justification
  - action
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
  - what
- id: deleg
  code: '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: delegation
  target: '0x5875d41c1261002786005199dab0cbfc396c680f'
  says: the account's code is an EIP-7702 delegation to the logic at 0x5875…680f
  for:
  - what
  - justification
  - action
  - evidence-2
  - name
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: nonce
  nonce: '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: 1
  says: the account has a nonce of 1
  for:
  - evidence-2
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d15d581026927a859d33d83754b28339f5c6960'
  is: '305089'
  says: the account holds 0.305089 USDT
  for:
  - evidence-2
- id: relayer-owner
  call: '0x6d15d581026927a859d33d83754b28339f5c6960'
  fn: setRelayer(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
  reverts_with: '0x72674b42'
  says: the logic's fixed owner calling setRelayer on the account reverts ImplementationOnly
  for:
  - what
  - notes
- id: relayers-owner
  call: '0x6d15d581026927a859d33d83754b28339f5c6960'
  fn: setRelayers(address[],bool)()
  args:
  - - '0x000000000000000000000000000000000000dead'
  - true
  from: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
  reverts_with: '0x72674b42'
  says: the logic's fixed owner calling setRelayers on the account reverts ImplementationOnly
  for:
  - what
  - notes
- id: relayer-stranger
  call: '0x6d15d581026927a859d33d83754b28339f5c6960'
  fn: setRelayer(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: any other caller of setRelayer on the account reverts Unauthorized
  for:
  - what
  - notes
- id: relayer-live
  call: '0x5875d41c1261002786005199dab0cbfc396c680f'
  fn: isRelayer(address)(bool)
  args:
  - '0x661ea8f8aa3beec62232287d255fdd1a5e651863'
  is: true
  says: 0x661ea8f8 is a listed relayer of the logic
  for:
  - notes
- id: exec-own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x3b9d435a0000000000000000000000000000000000000000000000000000000000000080111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417876e530bd96f197fd4fc891228873fcb874a991e599a7255204c18758004a5c1c09c3c7102224811ccb0b4fdea7cb520eb1381621b4769bbb966c3e0a7a829d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x661ea8f8aa3beec62232287d255fdd1a5e651863'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  is: 0x
  says: a relayer's execute at a test account delegated to this logic runs with the test account's own signature
  for:
  - what
  - notes
- id: exec-other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x3b9d435a0000000000000000000000000000000000000000000000000000000000000080111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004129bad06c0d92f151ea69448c75d916f8c2c99e7319373f6ec809512358e2624445152b0413716e717be34b41ab26259d26299d28e995c0495d7d12291a6fab301b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x661ea8f8aa3beec62232287d255fdd1a5e651863'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  reverts_with: '0x82b42900'
  says: the same execute, signed by another key, reverts Unauthorized
  for:
  - what
  - justification
  - action
  - notes
- id: exec-owner
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x3b9d435a0000000000000000000000000000000000000000000000000000000000000080111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004129bad06c0d92f151ea69448c75d916f8c2c99e7319373f6ec809512358e2624445152b0413716e717be34b41ab26259d26299d28e995c0495d7d12291a6fab301b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  reverts_with: '0x82b42900'
  says: the same execute sent by the logic's fixed owner reverts Unauthorized
  for:
  - what
  - action
  - notes
- id: exec-stranger
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x3b9d435a0000000000000000000000000000000000000000000000000000000000000080111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004129bad06c0d92f151ea69448c75d916f8c2c99e7319373f6ec809512358e2624445152b0413716e717be34b41ab26259d26299d28e995c0495d7d12291a6fab301b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef01005875d41c1261002786005199dab0cbfc396c680f'
  reverts_with: '0x82b42900'
  says: the same execute sent by any other caller reverts Unauthorized
  for:
  - what
  - action
  - notes
- id: debox-name
  bytecode: '0x5875d41c1261002786005199dab0cbfc396c680f'
  has: 4465426f78373730324163636f756e74
  says: the logic's code carries the name DeBox7702Account, which its eip712Domain() returns
  for:
  - what
  - notes
- id: debox-version
  call: '0x5875d41c1261002786005199dab0cbfc396c680f'
  fn: VERSION()(string)
  is: v0.4.0
  says: the logic's VERSION() is v0.4.0
  for:
  - notes
- id: unknown-sel
  call: '0x6d15d581026927a859d33d83754b28339f5c6960'
  data: '0xdeadbeef'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a call of an unknown selector to the account reverts
  for:
  - notes
---
## What happens

This account delegates to unverified DeBox logic at 0x5875d41c through EIP-7702, which keeps working. Its ERC-1271 answer accepts a signature only when it recovers to the account itself. As real code its own signature recovers nothing, and it cannot send transactions, so it can no longer act.

## Evidence

- The [logic](https://etherscan.io/address/0x5875d41c1261002786005199dab0cbfc396c680f#code) answers the ERC-1271 success value to the account's own key and refuses another key's signature.
- The [account](https://etherscan.io/address/0x6d15d581026927a859d33d83754b28339f5c6960) delegates to this logic, has a nonce of 1 and holds 0.305089 USDT.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation to 0x5875d41c1261002786005199dab0cbfc396c680f, unverified DeBox7702Account v0.4.0 (5,002 bytes). Its isValidSignature(bytes32,bytes) entry (selector 0x1626ba7e) returns the ERC-1271 magic value when the signature recovers address(this) and 0xffffffff for another key; the call checks own and other differ only in the signing key. Its execute entry also takes a call from a submitter other than the account only when that submitter is a relayer listed at the logic (bytecode 0x645, 0xc16), and the signature must still recover address(this) (0xcde): the relayer list narrows who may submit, not who signs. The relayer path is live at the block: a listed relayer exists. As a delegation address(this) is the account and ecrecover still returns it under EIP-8151; as real code the account's own signature would recover nothing, and EIP-3607 stops it sending, so the account can no longer act. The 0.305089 USDT it holds rounds to $0, so the impact is liveness (the lead's ruling on #3785).

### Checks

Header facts read at block 26,650,000 by tools/new_finding.py: the account's code is a 23-byte delegation to this logic; value $0 (0 ETH and 0.305089 USDT; value.usd rounds to 0); nonce 1. The logic's call checks and selector check were re-run at the block. The study's delegate scan lists 1 account delegated to this logic at the block; this card is it and has no copies. Ruled out: another key path (own and other differ only in the signing key); a fixed gas amount (the logic's recovery is ECDSA.recover from Solidity).
- Reviewer (#3522): execute 0x3b9d435a runs a call batch for the account's own call, or for a caller submitting a signature that must recover ADDRESS (bytecode 0x4dc and 0xcde).
- Reviewer (#3522): the logic dispatches eleven entries. Besides execute and isValidSignature, setRelayer and setRelayers revert at the account for the fixed owner (ImplementationOnly) and for anyone else (Unauthorized); the other entries are 309e2330, hashActions, usedNonces, isRelayer, owner, eip712Domain and VERSION. An unknown selector reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: re-filed on this delegating account from the delegate-logic card (task #3490); scaffolded at block 26,650,000.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-22: #3530: the title and text follow that impact: they no longer say that funds lock.
