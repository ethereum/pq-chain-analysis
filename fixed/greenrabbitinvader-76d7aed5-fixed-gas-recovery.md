---
id: greenrabbitinvader-76d7aed5-fixed-gas-recovery
format: 2
title: GreenRabbitInvader's fixed 3,000-gas recovery stops every attack for good
status: confirmed
severity: CRITICAL
justification: The gas is a literal with no proxy; the kingdom accepts only this address, set once.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  name: GreenRabbitInvader
  project: greenrabbit
  code: verified
  code_url: https://etherscan.io/address/0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 98
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the balance from the admin account and warn players that attacks paid after EIP-8151 never land.
evidence_level: source
checks:
- id: project
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 2
  has: https://GreenRabbit.site
  says: the contract's own header links the GreenRabbit project
  for: [notes, project]
- id: gas
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1172
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1011
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1048
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same recovery call
  for:
  - notes
- id: cb
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1264
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0) {
  says: the callback attacks only when the Ledger proof passes; otherwise it returns doing nothing
  for:
  - action
  - evidence-2
  - what
- id: fwd
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1275
  has: require(kingdom.attackKingdom(kingdomInvaders[_queryId], randomNumber));
  says: a passed proof sends the attack to the kingdom
  for:
  - evidence-2
  - what
- id: cost
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1280
  has: require (msg.value == attackCost);
  says: each attack pays the attack cost up front
  for:
  - what
- id: costv
  storage: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  slot: '0x7'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000'
  says: attackCost is 0.01 ETH
  for:
  - what
- id: once
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1291
  has: require (kingdomAddress == address(0));
  says: the kingdom address can be set only once
  for:
  - justification
- id: kingdom
  storage: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  slot: '0x6'
  is: '0x000000000000000000000000e27c0965e4c58eba534db8c8a2a4c3822599c942'
  says: the kingdom is 0xe27c...c942
  for:
  - evidence-3
  - justification
- id: konly
  bytecode: '0xe27c0965e4c58eba534db8c8a2a4c3822599c942'
  has: 5b7376d7aed5ab1c4a5e210d0ccac747d097f9d5896633
  says: the kingdom's attack function compares the caller with this invader's address, a constant in its code
  for:
  - evidence-3
  - justification
- id: no-proxy
  storage: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: fee
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1301
  has: //Remainder of attack payment is admin fee
  says: the balance left after oracle fees is the admin's fee
  for:
  - whose
- id: wdline
  source: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  file: GreenRabbitInvader.sol
  line: 1302
  has: msg.sender.transfer(address(this).balance);
  says: withdraw sends the whole balance to the admin
  for:
  - whose
- id: admin
  storage: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  slot: '0x5'
  is: '0x00000000000000000000000043bb21d0a700a9c8fef4fa86993591c3fe1274a4'
  says: the admin is 0x43bb...74a4
  for:
  - action
- id: admincodeg
  code: '0x43bb21d0a700a9c8fef4fa86993591c3fe1274a4'
  is: empty
  says: the admin is an account with no code
  for:
  - action
- id: adminnonce
  nonce: '0x43bb21d0a700a9c8fef4fa86993591c3fe1274a4'
  is: 11
  says: the admin has sent transactions
  for:
  - action
- id: wd
  call: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  fn: withdraw()()
  from: '0x43bb21d0a700a9c8fef4fa86993591c3fe1274a4'
  is: ''
  says: a simulated withdraw from the admin succeeds
  for:
  - action
  - whose
- id: wdx
  call: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  fn: withdraw()()
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  is: '54533795493934000'
  says: ETH held at the block
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: kadmin
  storage: '0xe27c0965e4c58eba534db8c8a2a4c3822599c942'
  slot: '0x0'
  is: '0x00000000000000000000000043bb21d0a700a9c8fef4fa86993591c3fe1274a4'
  says: the kingdom's slot 0 holds the same admin
  for:
  - notes
- id: kstart
  storage: '0xe27c0965e4c58eba534db8c8a2a4c3822599c942'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000069d2d9df'
  says: the kingdom's game start is 2026-04-05
  for:
  - notes
- id: kage
  call: '0xe27c0965e4c58eba534db8c8a2a4c3822599c942'
  fn: getGameAge()(uint256)
  is: '227'
  says: the game is unpaused (age 227 days at the block)
  for:
  - what
- id: kcount
  call: '0xe27c0965e4c58eba534db8c8a2a4c3822599c942'
  fn: getKingdomsCount()(uint256)
  is: '0'
  says: the kingdom holds no kingdoms at the block
  for:
  - what
- id: katt
  call: '0xe27c0965e4c58eba534db8c8a2a4c3822599c942'
  fn: attackKingdom(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '12345'
  from: '0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966'
  reverts: true
  says: an attack forwarded by the invader reverts at the block (random % 0 kingdoms)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-76d7aed5-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: GreenRabbit invader: the proof recovery gets a fixed 3,000 gas, no proxy, the kingdom address
    is set once and the kingdom accepts calls only from this address: no update path, so every attack stops under
    EIP-8151; Provable dormant. Attacks are dormant today too (0 kingdoms; a forwarded attack reverts); the game
    was restarted by the live admin, who withdraws: liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. The
    first refuter''s objection (the dormancy) was applied by the author; a second round agreed.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GreenRabbitInvader.sol:2 names the project; 1172 fixes recovery gas, 1260-1275 gates attacks on the proof, and pinned reads confirm the dormant game and admin withdrawal."
  claims: "146f758d206cdc6b4dd8aa22324f0220ac1e6bccad6d4fa24de7a8d8e8309e21"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: greenrabbit: GreenRabbitInvader.sol:2 reads \"https://GreenRabbit.site\"; all 36 checks and the header facts hold on the node"
  claims: "cc8535dd8ba469822c6df3d61e631e0479d56646b6be445356f47c2cfc99bba8"
related: []
---

## What happens

Each 0.01 ETH attack lands only after a Ledger proof whose ecrecover gets a fixed 3,000 gas; EIP-8151 fails every proof. Today the kingdom holds 0 kingdoms and attacks revert. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x76d7aed5ab1c4a5e210d0ccac747d097f9d58966#code) attacks the kingdom only when the Ledger proof passes; a failed proof returns without effect.
- [The kingdom](https://etherscan.io/address/0xe27c0965e4c58eba534db8c8a2a4c3822599c942#code) accepts attacks only from this address, fixed in its code.

## Reviewer notes

### Mechanism

attackKingdom (line 1279, payable, no pause) takes exactly attackCost (0.01 ETH) and sends a Provable random query. __callback (line 1260) checks the Provable sender, then oraclize_randomDS_proofVerify__returnCode (line 1264). The Ledger proof's signatures go through verifySig (line 1011 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1172. Under EIP-8151 a recovery costs 3,200 to 6,100 gas, the call fails, verifySig returns false, the return code is non-zero and the callback returns without calling the kingdom; the fee is not refunded. The gas is a literal, there is no proxy, setKingdomAddress works only once, and the kingdom (0xe27c...c942) compares the caller with this address as a constant in its code, so neither side can switch to a path without the recovery. The kingdom's game was restarted by the same admin on 2026-04-05 and is open, but it holds 0 kingdoms, so a forwarded attack reverts today (random % 0): attacks are dormant. The balance leaves through withdraw, admin only, a 2,300-gas transfer to the admin, an account with no code. The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Team attribution: GreenRabbitInvader.sol:2 links https://GreenRabbit.site in the contract's own header.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, setKingdomAddress is one-time and the kingdom hard-codes this invader.
- Ruled out: locked funds: the admin can withdraw the whole balance with withdraw (simulated), without a signature.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: Attacks are dormant at the block: the kingdom holds 0 kingdoms and a forwarded attack reverts; the same live admin restarted the game in 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
