---
id: contract-027c6c57-dvn-mint
format: 2
title: "Forged bridge messages mint KRW1 without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"
  name:
  project: bdacs
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x0f25045d15c163478bb67c56c5d9d602628f4f62"
  file: "contracts/ERC20F.sol"
  line: 214
  has: "function mint(address to, uint256 amount) external virtual onlyRole(MINTER_ROLE) {"
  says: "the token's code mints for holders of MINTER_ROLE"
  for: [what, evidence-1]
- id: "minter-role"
  call: "0xb83fc84df7028251066c25f5d61d12fd9d9c8be4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"]
  is: true
  says: "this bridge holds MINTER_ROLE on the token"
  for: [what, evidence-1, notes]
- id: "token-impl"
  storage: "0xb83fc84df7028251066c25f5d61d12fd9d9c8be4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000f25045d15c163478bb67c56c5d9d602628f4f62"
  says: "the token runs the ERC20F code cited above"
  for: [what, evidence-1, notes]
- id: "token-not-paused"
  call: "0xb83fc84df7028251066c25f5d61d12fd9d9c8be4"
  fn: "paused()(bool)"
  is: false
  says: "the token is not paused"
  for: [notes]
- id: "token"
  call: "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"
  fn: "token()(address)"
  is: "0xb83fc84df7028251066c25f5d61d12fd9d9c8be4"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xb83fc84df7028251066c25f5d61d12fd9d9c8be4"
  fn: "symbol()(string)"
  is: "KRW1"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xb83fc84df7028251066c25f5d61d12fd9d9c8be4"
  fn: "totalSupply()(uint256)"
  is: 4104991097086000000000000
  says: "the supply here is 4,104,991 KRW1"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000727ee96622b80139aaedf58b56c6382b6dd15940"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000027c6c575dcde02d9192cfb53ed5187dcd39a3a2000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"]
  is: "0x12c6681f1b50dc3ecddd1ed0df505add30156635"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000027c6c575dcde02d9192cfb53ed5187dcd39a3a2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x12c6681f1b50dc3ecddd1ed0df505add30156635"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000027c6c575dcde02d9192cfb53ed5187dcd39a3a2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x12c6681f1b50dc3ecddd1ed0df505add30156635"
  is: "delegation"
  target: "0x0000fb7702036ff9f76044a501ac1aa74cbab16b"
  says: "that account is a key with an EIP-7702 delegation"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x12c6681f1b50dc3ecddd1ed0df505add30156635"
  min: 17
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "owner() returns the zero address"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "peer-30109"
  call: "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x0000000000000000000000002b2bd0425b6f8bb66b7df798f7a1e4a5b64b2fa5"
  says: "a sender is set for Polygon"
  for: [notes]
- id: "verifiers-30109"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000027c6c575dcde02d9192cfb53ed5187dcd39a3a2000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the route from Polygon carries the same verifier set"
  for: [notes]
- id: "peer-30417"
  call: "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"
  fn: "peers(uint32)(bytes32)"
  args: [30417]
  is: "0x000000000000000000000000fbfe9fd1d1333e1683b51fa8ed9c365eeabccf4c"
  says: "a sender is set for a third chain (eid 30417)"
  for: [notes]
- id: "verifiers-30417"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000027c6c575dcde02d9192cfb53ed5187dcd39a3a200000000000000000000000000000000000000000000000000000000000076d1"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the third route carries the same verifier set"
  for: [notes]
- id: "mint-line"
  source: "0x0f25045d15c163478bb67c56c5d9d602628f4f62"
  file: "contracts/ERC20F.sol"
  line: 216
  has: "_mint(to, amount);"
  says: "the token's mint adds the amount asked with no supply cap"
  for: [notes]
- id: "not-paused"
  call: "0x027c6c575dcde02d9192cfb53ed5187dcd39a3a2"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: "token-name"
  call: "0xb83fc84df7028251066c25f5d61d12fd9d9c8be4"
  fn: "name()(string)"
  is: "KRW1"
  says: "the token this bridge mints is named KRW1 on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/99cb0c8c57604e6660208dd28c8d06e3ed0a9a47/money-owners/project-pages/bdacs.md"
  says: "BDACS's own site names KRW1 and its issuer BDACS"
  for: [project, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d47c-3413-70c1-91f8-20b9ccdb18d5, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran: three routes each need four verifiers (six ECDSA keys), the token mints for the bridge with no cap or rate limit, owner() is zero, and the delegate key can switch verifiers."
  claims: "5108191f76d05d6a91f89fc461b6c316a6167aa242098754812eeb465507e28f"
related: []
---

## What happens

This contract is the LayerZero bridge of KRW1: it mints KRW1 on a message from Avalanche, and one message minted the whole supply again. Four verifiers sign a message with ECDSA keys; six keys in all. A quantum attacker who recovers six keys mints KRW1 at will.

## Evidence

- The bridge's own code is unverified, but [the token](https://etherscan.io/address/0xb83fc84df7028251066c25f5d61d12fd9d9c8be4#readContract) lets it mint, and the simulation below shows a delivered message minting.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 4,104,991 KRW1, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library's settings approve it. The bridge's code is unverified, so the path was read by running it: a delivered message has the token mint the amount it states. The token is a proxy of ERC20F (token-impl), which mints for holders of MINTER_ROLE (ERC20F.sol line 214); the bridge holds that role (minter-role) and the token is not paused (token-not-paused). The token's mint adds the amount asked with no supply cap (mint-line), and the bridge's bytecode carries no credit-limit setter (the verified BridgeableToken's setDailyCreditLimit and setGlobalCreditLimit selectors are absent); the run's single message minted the whole supply again (4,104,991 KRW1), so no rate limit stopped it. The bridge's owner() is the zero address (owner), so no owner can pause or set limits.

Peers are set for 3 chains: Avalanche (30106), peer 0x727ee966 (peer); Polygon (30109), peer 0x2b2bd042 (peer-30109); and eid 30417, peer 0xfbfe9fd1 (peer-30417). Every route read carries the same verifier set (verifiers; verifiers-30109, verifiers-30417): four required verifiers and no optional, 0x38027580 (quorum 2), 0x589dedbd (quorum 2), 0xa4fe5a5b (quorum 1) and 0xa59ba433 (quorum 1), six ECDSA keys in all (quorums). The run uses Avalanche.

Who can change the verifiers: the endpoint delegate 0x12c6681f, a key with an EIP-7702 delegation that has sent 17 transactions (delegate, delegate-code, delegate-sent), sets them (switch; switch-other). The bridge's owner is zero, so no owner can name another delegate. A shorter way in: the delegate's one key is fewer than the verifiers' six.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode: 17,257 bytes; EIP-1967/1822, beacon, ZeppelinOS slots empty; not a clone; no DELEGATECALL or upgrade selector
- owner() at block 26,740,000: the zero address; Sourcify and Etherscan: not verified (code stays `bytecode`)
- value: $0 (0.00 ETH + 0 priced tokens); `whose` stays empty; `value.basis` `held`, as on #7305
- The token is named KRW1; BDACS's own site names KRW1 and its issuer BDACS (project-page, token-name); the token's verified source is Fireblocks' ERC20F, the vendor
- Peers and receive settings read for all 3 open routes at the block: the same verifier set on each; the run uses Avalanche
- The run minted 4,104,991 KRW1, the whole supply again, with test keys; one verifier short, refused
- Not run: a pause by the team

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed for #7440; all routes, verifiers, limits and setters read; team from BDACS's own page.
