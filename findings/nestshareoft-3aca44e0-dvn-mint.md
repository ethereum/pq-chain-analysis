---
id: nestshareoft-3aca44e0-dvn-mint
format: 2
title: "Forged bridge messages mint nRE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3aca44e0052b2125f1d446c1c2eee891fe91834f"
  name: "NestShareOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3aca44e0052b2125f1d446c1c2eee891fe91834f#code
  proxy_of: "0xcbd5eb27176db6b261196ed3431a612e0b5a82f6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa75a39d46389b0dcdeb9fd7294a0771717bf9166"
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
  source: "0xcbd5eb27176db6b261196ed3431a612e0b5a82f6"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x3aca44e0052b2125f1d446c1c2eee891fe91834f"
  fn: "symbol()(string)"
  is: "nRE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3aca44e0052b2125f1d446c1c2eee891fe91834f"
  fn: "totalSupply()(uint256)"
  is: 5012146755
  says: "the supply here is 5,012 nRE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3aca44e0052b2125f1d446c1c2eee891fe91834f"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x420cde5177e0664ef58ef2c329dc2ea5c2eadbba413c9543ca9c6a93a97b5724"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3aca44e0052b2125f1d446c1c2eee891fe91834f", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003aca44e0052b2125f1d446c1c2eee891fe91834f00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with three required verifiers, no optional one"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3aca44e0052b2125f1d446c1c2eee891fe91834f"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003aca44e0052b2125f1d446c1c2eee891fe91834f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003aca44e0052b2125f1d446c1c2eee891fe91834f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [notes]
- id: "owner"
  call: "0x3aca44e0052b2125f1d446c1c2eee891fe91834f"
  fn: "owner()(address)"
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "redeem-open"
  call: "0xb91ac68716c9de0d32cf2a4d512e47142273a08c"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0x2a8e1c2be9a2efcaec03cbc980b963ebc7dadcf7", "0x77a84317"]
  is: true
  says: "anyone may redeem nRE at once at the vault 0x2a8e1c2b"
  for: [notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3aca44e0052b2125f1d446c1c2eee891fe91834f"]
  is: 9955
  says: "0.01 USDC were there to pay with at the block"
  for: [notes]
- id: "vault-share"
  call: "0x2a8e1c2be9a2efcaec03cbc980b963ebc7dadcf7"
  fn: "share()(address)"
  is: "0x3aca44e0052b2125f1d446c1c2eee891fe91834f"
  says: "that vault redeems nRE"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "redemption at once is open to anyone; on Solana and Plume the other ends mint"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: nRE: three verifiers, five keys; a 3-of-6 Safe can switch them; redemption for USDC is open but the pot had one cent"
  claims: "2bbe8afd7a7177e37fb4570af274b286c9278a492f2f68a91fd5fa191449979a"
related: []
---

## What happens

This contract is the LayerZero bridge of nRE: it mints nRE when a message from Solana says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys mints nRE at will.

## Evidence

- [Its code](https://etherscan.io/address/0xcbd5eb27176db6b261196ed3431a612e0b5a82f6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 5,012 nRE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Peers are set for 2 chains; the run uses Solana. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xcbd5eb27176db6b261196ed3431a612e0b5a82f6
- EIP-1967 admin slot at block 26,740,000: 0xa75a39d46389b0dcdeb9fd7294a0771717bf9166
- Sourcify and Etherscan (a Similar Match only) for 0x3aca44e0052b2125f1d446c1c2eee891fe91834f: not verified; Etherscan shows only a Similar Match of 0xac002355fe37c73e9e53be8296d4a75eecc257ef, a lead
- Sourcify for 0xcbd5eb27176db6b261196ed3431a612e0b5a82f6: verified, name NestShareOFT
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The token's own code has no cap on the mint.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the five keys the verifiers need.
- Where forged nRE can go: anyone may redeem it for USDC at once at the vault 0x2a8e1c2b (redeem-open), as far as this contract has USDC: 0.01 at the block (redeem-pot). Larger redemptions wait for the team. On Solana the other end mints, and on Plume the same contract runs (home).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
