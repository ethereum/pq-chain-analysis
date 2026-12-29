---
id: contract-01e82b67-rotate-signer-before-migrating
format: 2
title: "A token bridge's money locks if two of its four guardians take real code"
status: confirmed
severity: HIGH
justification: "Users can't make a guardian vouch; two lost keys lock the bridge, and only the guardians can sign a fix first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01e82b67367de9f805e55de730d5007a752912a8'
  name: "Implementation"
  label: 'deployed by Alephium: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x01e82b67367de9f805e55de730d5007a752912a8#code
  proxy_of: '0x092d8e03f672300359e035ba174a922ed414123e'
  copies: 2
  family: 1b36dfa322c1634831ba47a91be9a212
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 644
impact: funds-locked
unfixed: third-party
action: Install a new guardian set with submitNewGuardianSet before any guardian moves its signing account to real
  code.
evidence_level: executed
checks:
- id: gset
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 0
  is:
  - - '0x214f15d574a4d7895eed709f80f7b49e5fe5ad29'
    - '0x78c7b8dd49cedd6311f03357bbd7299b4d747852'
    - '0x4b2cbea0e19473d90e41581d4f39fa44b5fb88fb'
    - '0x9efb0cd728d59ba13eabe2f17cebf9f3ab6989a1'
  - 0
  says: guardian set 0 holds four keys
  for:
  - evidence-2
  - what
- id: gindex
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 0
  says: guardian set 0 is the current set
  for:
  - notes
- id: quorum
  call: '0x01e82b67367de9f805e55de730d5007a752912a8'
  fn: quorum(uint256)(uint256)
  args:
  - 4
  is: 3
  says: four guardians need three signatures
  for:
  - evidence-2
  - what
- id: noquorum
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 6e6f2071756f72756d
  says: the code reverts with 'no quorum' when too few valid signatures are given
  for:
  - what
- id: bridge
  call: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  fn: wormhole()(address)
  is: '0x01e82b67367de9f805e55de730d5007a752912a8'
  says: the token bridge called in the replayed transaction uses this address as its core
  for:
  - what
  - whose
- id: tx
  tx: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  to: '0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43'
  ok: true
  says: a real transfer redeemed through the token bridge succeeded
  for:
  - evidence-1
  - whose
- id: replay-code
  replay: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  run: eip8151_signer_code
  ok: false
  says: with real code at guardian 0x214f15d5 the transfer reverts under EIP-8151
  for:
  - evidence-1
  - justification
  - what
- id: replay-deleg
  replay: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that guardian the transfer still succeeds
  for:
  - evidence-1
  - what
- id: replay-plain
  replay: '0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the transfer succeeds
  for:
  - notes
- id: rotate
  selector: '0x092d8e03f672300359e035ba174a922ed414123e'
  fn: submitNewGuardianSet(bytes)
  says: the code has a function that installs a new guardian set
  for:
  - action
  - evidence-2
  - justification
- id: rotate-auth
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 6e6f74207369676e65642062792063757272656e7420677561726469616e20736574
  says: governance messages must be signed by the current guardian set
  for:
  - action
  - evidence-2
  - justification
- id: rotate-empty
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 6e657720677561726469616e2073657420697320656d707479
  says: a guardian set upgrade refuses an empty set
  for:
  - action
- id: upgrade
  selector: '0x092d8e03f672300359e035ba174a922ed414123e'
  fn: submitContractUpgrade(bytes)
  says: the code is replaced by a guardian-signed governance message
  for:
  - notes
- id: admin
  storage: '0x01e82b67367de9f805e55de730d5007a752912a8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the proxy has no ERC-1967 admin
  for:
  - notes
- id: no1271
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 1626ba7e
  absent: true
  says: the code never asks a guardian through ERC-1271
  for:
  - notes
- id: no1271old
  bytecode: '0x092d8e03f672300359e035ba174a922ed414123e'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: g1
  code: '0x214f15d574a4d7895eed709f80f7b49e5fe5ad29'
  is: empty
  says: guardian 0x214f15d5 has no code
  for:
  - notes
- id: g2
  code: '0x78c7b8dd49cedd6311f03357bbd7299b4d747852'
  is: empty
  says: guardian 0x78c7b8dd has no code
  for:
  - notes
- id: g3
  code: '0x4b2cbea0e19473d90e41581d4f39fa44b5fb88fb'
  is: empty
  says: guardian 0x4b2cbea0 has no code
  for:
  - notes
- id: g4
  code: '0x9efb0cd728d59ba13eabe2f17cebf9f3ab6989a1'
  is: empty
  says: guardian 0x9efb0cd7 has no code
  for:
  - notes
- id: implempty
  call: '0x092d8e03f672300359e035ba174a922ed414123e'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 0
  is:
  - []
  - 0
  says: the implementation alone has no guardians, so it is not used on its own
  for:
  - notes
- id: "users-money"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43"]
  is: 160088056548
  says: "the token bridge that asks this contract holds 160,088 USDT, among other tokens"
  for: [what, evidence-3, notes]
- id: "relayed"
  tx: "0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca"
  to: "0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43"
  ok: true
  says: "a relayer that is no guardian redeemed a transfer with three guardians' signatures"
  for: [what, evidence-3, notes]
- id: users-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43"]
  is: 14838826083
  says: "the token bridge holds 14,838 USDC"
  for: [notes]
- id: users-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43"]
  is: 4607083320000000000
  says: "the token bridge holds 4.6 WETH"
  for: [notes]
- id: users-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x579a3bde631c3d8068cbfe3dc45b0f14ec18dd43"]
  is: 26635051
  says: "the token bridge holds 0.27 WBTC"
  for: [notes]
- id: self-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x01e82b67367de9f805e55de730d5007a752912a8"]
  is: 0
  says: "this address holds no ETH"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01e82b67, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the bridge core needs 3 of 4 guardian ECDSA signatures; the guardians can install
    a new set with submitNewGuardianSet before any moves. LOW to INFORMATIONAL; replay 0x847fc84e reverts with real
    code at a guardian and passes with a delegation. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3 of 4 guardian keys by ECDSA, rotate needs the current set; step 6: live, no pause, current set 0 of code-less keys, the dossier's plain replay passes"
  claims: "53a8b5a3d3bdb35d3609c9c0cae930e3759935ae445f52c3f07928ebd334ceb5"
- who: "skylenet:T-01a2bf91-99cb-70cb-8be2-5f00e3de5956, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gset/quorum 3-of-4, replay with code at guardian fails, submitNewGuardianSet/submitContractUpgrade guardian-signed, bridge balances settle the lock; upgrade path keeps HIGH."
  claims: "a7557b194084086b15854705675df4c7524c50d9f9843c22148da1f81014ab4a"
related:
- implementation-01e82b67-signer-quorum
---

## What happens

This contract checks messages for a token bridge that holds users' tokens, 160,088 USDT among them. Three of its four guardians must sign each with ECDSA. If two take real code, no transfer pays out, and no new guardian or upgrade passes either. Users can't make a guardian vouch.

## Evidence

- The [code](https://etherscan.io/address/0x092d8e03f672300359e035ba174a922ed414123e#code) recovers each guardian signature with ecrecover and refuses a message below the quorum of three.
- A [new guardian set](https://etherscan.io/address/0x01e82b67367de9f805e55de730d5007a752912a8#code), and an upgrade, need a message the current guardians signed.
- [A relayed transfer](https://etherscan.io/tx/0x847fc84e77895c5b4e21b7778fba37533f23dde4625b402edbfa819d57f66fca) passed; replayed with real code at one of its guardians, it reverts.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to Wormhole-style core code. parseAndVerifyVM and verifySignatures recover each guardian signature with ecrecover and compare it with the key at its index in guardian set 0; below quorum(4) = 3 the code reverts with 'no quorum'. The token bridge 0x579a3bde names this address as its wormhole() and asks it in completeTransfer. submitNewGuardianSet and submitContractUpgrade take only a message the current set signed, and the ERC-1967 admin slot is zero. So with two of four guardians on real code nothing passes again.

Who loses: the bridge's users. At the block it held 160,088 USDT, 14,838 USDC, 4.6 WETH and 0.27 WBTC, read from their balances; this address holds no ETH. Relayers submit the messages, not the guardians, and no direct call replaces a guardian: unfixed third-party (patterns.md, PQ-17).

Rated HIGH like bridgeimplementation-3ee18b22 (the owner, 2026-12-26, #5325): users' funds lock, and the only prevention is a change the guardians sign first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for guardians with code: neither selector is in the implementation's code.
- Ruled out: a guardian already on real code: all four hold no code at the block.
- Ruled out: an admin that could replace the guardians without their signatures: the admin slot is zero, and no owner function was found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: users lose and can't make a signer vouch (#6011).
- 2026-12-28: the bridge's other balances are now read (#6034).
