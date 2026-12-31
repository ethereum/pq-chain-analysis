---
id: ibc-1bb668d3-oracle-signer-keys
format: 2
title: Three forged oracle signatures mint Acurast's ACU without limit
status: confirmed
severity: MEDIUM
justification: Three forged keys mint ACU at will; its owner can switch to a new contract that checks other signatures.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  name: Ibc
  project: acurast
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x1bb668d33d367702adbe81346d57d5e5083fa346#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x95d490789d043d32fd33aa058afe1c8772c61e48'
value:
  usd: 167
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Deploy a message contract that checks post-quantum oracle signatures and point ACU's bridge at it.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix is the token bridge's owner Safe (4 of 7, plain accounts) pointing it at a new message contract: `switch` runs, a stranger is refused. Both mint runs re-ran ok. MEDIUM fits."
  claims: "c339da35fb8e4073b02dd3a256edbba9fb406053d03ef4b798519348b8e76b45"
related:
- ibc-1bb668d3-rotate-signer-before-migrating
- ibc-1bb668d3-sender-gas-limits
checks:
- id: recover
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 284
  has: address recoveredSigner = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(messageHash), signatures[i]);
  says: each oracle signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: oracle
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 287
  has: require(oraclePublicKeys[recoveredSigner], "Invalid signature");
  says: the signer must be a registered oracle
  for:
  - what
  - evidence-1
  - notes
- id: pass-on
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 239
  has: '"processMessage(bytes32,bytes)",'
  says: the message goes on to the contract it names
  for:
  - what
  - notes
- id: fees
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 194
  has: feeReceiver.transfer(feeAmount);
  says: the ether here is the fee of messages sent out, paid to whoever relays them and not returned
  for:
  - whose
  - notes
- id: config
  call: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  fn: config()(uint8,uint8,uint256,uint256,uint256)
  is:
  - 3
  - 3
  - 20
  - 200
  - 30
  says: three signatures are enough for a message (the second number)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: oracle-1
  call: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  fn: oraclePublicKeys(address)(bool)
  args:
  - '0x00246c27bf283970185fff1f5bd08c820726e5fc'
  is: true
  says: an oracle in use
  for:
  - notes
- id: oracle-2
  call: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  fn: oraclePublicKeys(address)(bool)
  args:
  - '0x00e8e0ba9af3635499942592865a1664b41880b7'
  is: true
  says: an oracle in use
  for:
  - notes
- id: oracle-3
  call: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  fn: oraclePublicKeys(address)(bool)
  args:
  - '0x0186d73cb83f068bcc8bf792b6ddc3645aa5af3e'
  is: true
  says: an oracle in use
  for:
  - notes
- id: mints
  source: '0xb36f54267dae670eff17154ac9bb19df8fe89d3b'
  file: contracts/bridge/HyperdriveTokenBridge.sol
  line: 193
  has: token.crosschainMint(dest, amount);
  says: the token bridge mints what the message states
  for:
  - what
  - evidence-2
  - notes
- id: trusts
  call: '0xb36f54267dae670eff17154ac9bb19df8fe89d3b'
  fn: ibcContract()(address)
  is: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  says: the token bridge takes its messages from this contract
  for:
  - what
  - justification
  - action
  - notes
- id: role
  call: '0x216b3643ff8b7bb30d8a48e9f1bd550126202add'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21a6e99c7a4b091041cf86a1445e6a86b27310f027e35beee9952395b383f478'
  - '0xb36f54267dae670eff17154ac9bb19df8fe89d3b'
  is: true
  says: and may mint ACU
  for:
  - what
  - notes
- id: supply
  call: '0x216b3643ff8b7bb30d8a48e9f1bd550126202add'
  fn: totalSupply()(uint256)
  is: 172274304519750603824
  says: ACU's supply on Ethereum (12 decimals)
  for:
  - evidence-2
  - notes
- id: forged-mint
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000004200000000000000000000000001bb668d33d367702adbe81346d57d5e5083fa3460000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000003442f99ddcd6d6f646c687970746f6b656e00000000000000000000000000000000000000007b005b9cd47c82983c45628678e0a695fc1b271bdbd239daf91249ed55c2c7aa0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000b36f54267dae670eff17154ac9bb19df8fe89d3b00000000000000000000000000000000000000000000000000000000000000e00101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000340000000000000000000000056bc75e2d63100000000000008000000000000007bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041c5c0b6a6ea167a6c8cfe235925407448c7462c1ad261706b296d20fd6d3a73302c60d424dc55440e1ce0122b49b1df1cb90f98815af6a9466ac8debb15cc8fc21c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004139de54516a5e74a5648e77ea980df4e5e95434edcdc042450b3dcaa1bd2eb174220a9b48b094d04424c2392f2862bc87430b98954c92984a488f5252f8b326cf1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004186953d55a522a2f61918295820ed3181c1b095d2b9ed10b882541e6d83df9a916cd0a11d0e824146f537cc1dec65ae54990dd9cdcbf2ca8624e4a91fc51558691c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000216b3643ff8b7bb30d8a48e9f1bd550126202add00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0x1bb668d33d367702adbe81346d57d5e5083fa346':
      stateDiff:
        '0xd844bbe5bfae38f3c110c0b9339e01c028d47aabfecc3af5ef84f74b80ecc411': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc4d1412ffcd82ada977f876b5fbaa8878a5c60f16b9ef8285316972bd3ce022d': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xecb0dbb544ed62be8df24c5cb69f5b0d5fe632343cf33b820030729ff9e52431': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000056bc75e2d63100000'
  says: three test oracle keys pass a forged message that mints 100,000,000 ACU
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-short
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000003800000000000000000000000001bb668d33d367702adbe81346d57d5e5083fa3460000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002a42f99ddcd6d6f646c687970746f6b656e00000000000000000000000000000000000000007b005b9cd47c82983c45628678e0a695fc1b271bdbd239daf91249ed55c2c7aa0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000b36f54267dae670eff17154ac9bb19df8fe89d3b00000000000000000000000000000000000000000000000000000000000000e00101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000340000000000000000000000056bc75e2d63100000000000008000000000000007bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041c5c0b6a6ea167a6c8cfe235925407448c7462c1ad261706b296d20fd6d3a73302c60d424dc55440e1ce0122b49b1df1cb90f98815af6a9466ac8debb15cc8fc21c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004139de54516a5e74a5648e77ea980df4e5e95434edcdc042450b3dcaa1bd2eb174220a9b48b094d04424c2392f2862bc87430b98954c92984a488f5252f8b326cf1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000216b3643ff8b7bb30d8a48e9f1bd550126202add00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000'
  override:
    '0x1bb668d33d367702adbe81346d57d5e5083fa346':
      stateDiff:
        '0xd844bbe5bfae38f3c110c0b9339e01c028d47aabfecc3af5ef84f74b80ecc411': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc4d1412ffcd82ada977f876b5fbaa8878a5c60f16b9ef8285316972bd3ce022d': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xecb0dbb544ed62be8df24c5cb69f5b0d5fe632343cf33b820030729ff9e52431': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006408c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000154e6f7420656e6f756768207369676e6174757265730000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: with two signatures nothing is minted
  for:
  - evidence-2
  - notes
- id: owner
  call: '0xb36f54267dae670eff17154ac9bb19df8fe89d3b'
  fn: owner()(address)
  is: '0x95d490789d043d32fd33aa058afe1c8772c61e48'
  says: the token bridge's owner
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: safe
  call: '0x95d490789d043d32fd33aa058afe1c8772c61e48'
  fn: getThreshold()(uint256)
  is: 4
  says: is a Safe that needs four signatures
  for:
  - evidence-3
  - notes
- id: safe-owners
  call: '0x95d490789d043d32fd33aa058afe1c8772c61e48'
  fn: getOwners()(address[])
  is:
  - '0x5c58ae39ee8956fd79f47e4668578dd26d19cd58'
  - '0x25cbefb497f7e3058f7f7e39e5f9efc4a2f8796b'
  - '0x4fb7498faba6854bdb6fbc92a488759f0e953694'
  - '0xa55a62b3755a99081de94c5240076e52cfb4256e'
  - '0xa841250c7b5ac0f21900babc1c222c33792e2e1b'
  - '0x78a5cc8e0b2d479cc866a293a71b5efb2c6f844a'
  - '0x3b59514537522acd4a94bb8a214ef513929ac1c3'
  says: of its owners
  for:
  - evidence-3
  - notes
- id: switch
  call: '0xb36f54267dae670eff17154ac9bb19df8fe89d3b'
  data: '0xd318ed47000000000000000000000000c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0'
  from: '0x95d490789d043d32fd33aa058afe1c8772c61e48'
  is: 0x
  says: the Safe can point the token bridge at another message contract
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: stranger
  call: '0xb36f54267dae670eff17154ac9bb19df8fe89d3b'
  data: '0xd318ed47000000000000000000000000c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x118cdaa7000000000000000000000000bebebebebebebebebebebebebebebebebebebebe'
  says: another account cannot
  for:
  - notes
- id: safe-owner-1-plain
  code: '0x5c58ae39ee8956fd79f47e4668578dd26d19cd58'
  is: empty
  says: an owner of the Safe that is a plain account
  for:
  - justification
  - action
  - notes
- id: safe-owner-2-plain
  code: '0x25cbefb497f7e3058f7f7e39e5f9efc4a2f8796b'
  is: empty
  says: an owner of the Safe that is a plain account
  for:
  - justification
  - action
  - notes
- id: safe-owner-3-plain
  code: '0x4fb7498faba6854bdb6fbc92a488759f0e953694'
  is: empty
  says: an owner of the Safe that is a plain account
  for:
  - justification
  - action
  - notes
- id: safe-owner-4-plain
  code: '0xa55a62b3755a99081de94c5240076e52cfb4256e'
  is: empty
  says: an owner of the Safe that is a plain account
  for:
  - justification
  - action
  - notes
- id: safe-owner-5-plain
  code: '0xa841250c7b5ac0f21900babc1c222c33792e2e1b'
  is: empty
  says: an owner of the Safe that is a plain account
  for:
  - justification
  - action
  - notes
- id: safe-owner-6-plain
  code: '0x78a5cc8e0b2d479cc866a293a71b5efb2c6f844a'
  is: empty
  says: an owner of the Safe that is a plain account
  for:
  - justification
  - action
  - notes
- id: safe-owner-7-plain
  code: '0x3b59514537522acd4a94bb8a214ef513929ac1c3'
  is: empty
  says: an owner of the Safe that is a plain account
  for:
  - justification
  - action
  - notes
- id: team
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 11
  has: 'A constant that represents this chain as a recipient. It''s the enum index of this Acurast enum:'
  says: the code names Acurast, whose messages it takes
  for:
  - project
  - notes
---

## What happens

This contract brings messages from the Acurast chain to Ethereum, and ACU's bridge mints whatever amount they state. A message counts once three registered oracles have signed it with ECDSA. A quantum attacker with three oracle keys mints ACU without limit, at every holder's expense.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x1bb668d33d367702adbe81346d57d5e5083fa346#code) recovers each signature with ECDSA; three registered oracles are enough.
- In a simulation, three test oracle keys make [ACU's bridge](https://etherscan.io/address/0xb36f54267dae670eff17154ac9bb19df8fe89d3b#code) mint 100 million ACU, on a supply of 172,274,305; two keys mint nothing.
- A [Safe](https://etherscan.io/address/0x95d490789d043d32fd33aa058afe1c8772c61e48) that needs four of 7 signatures can point ACU's bridge at another message contract.

## Reviewer notes

### Mechanism

receiveMessage is open to anyone. It hashes the sender, nonce, recipient and payload, needs config.minReceiptSignatures different oracles, and calls processMessage on the recipient. HyperdriveTokenBridge.processMessage takes calls only from this contract and only for the sender it has on file, both of which the forged message states, then calls ACU.crosschainMint. The bridge and the token set no limit on the amount. All of it fits in one transaction.

The owner's log shows 163 oracles added, all of them active at the block, so any three of those keys will do.

### Checks

- eth_getCode at block 26,740,000: 14,715 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x95d490789d043d32fd33aa058afe1c8772c61e48
- Sourcify for 0x1bb668d33d367702adbe81346d57d5e5083fa346: verified, name Ibc
- value at block 26,740,000: 0.11 ETH + 0 priced tokens = $167
- The simulation adds three test keys to the oracles (mapping slot 9) with an override; every contract runs its real code.
- Who can make the fix: the Safe 0x95d49078, with four of 7 owners; 7 of them are plain accounts, so nothing shows that their keys are out of use.
- Rated MEDIUM: a new message contract has to be deployed first; then the owner's Safe switches the token bridge to it. New oracles are no fix, since this contract only checks ECDSA.
- Value: the fees of messages sent out, which go to relayers. At stake is what ACU's holders own. A price source put ACU at $0.084 on 2026-12-30, some $14.5 million for the supply on Ethereum; the two pools there held about $23,000, so an attacker could sell far less than that at once.
- The cards in fixed/ on this contract cover what EIP-8151 changes, not a forged signature. ACU's LayerZero adapter 0x4ad11f4d has its own card.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: judgment, checks and runs written (#209), from a search for contracts that control $1M or more on a signature.
