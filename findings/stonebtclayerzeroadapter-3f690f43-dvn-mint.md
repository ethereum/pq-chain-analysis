---
id: stonebtclayerzeroadapter-3f690f43-dvn-mint
format: 2
title: "Forged bridge messages mint SBTC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3f690f43a9fca689829a22bf925c89b7a48ca57f"
  name: "StoneBTCLayerZeroAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f690f43a9fca689829a22bf925c89b7a48ca57f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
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
  source: "0x3f690f43a9fca689829a22bf925c89b7a48ca57f"
  file: "StoneBTCLayerZeroAdapter.sol"
  line: 3565
  has: "IStoneBTC(address(innerToken)).mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x3f690f43a9fca689829a22bf925c89b7a48ca57f"
  fn: "token()(address)"
  is: "0x094c0e36210634c3cfa25dc11b96b562e0b07624"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x094c0e36210634c3cfa25dc11b96b562e0b07624"
  fn: "symbol()(string)"
  is: "SBTC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x094c0e36210634c3cfa25dc11b96b562e0b07624"
  fn: "totalSupply()(uint256)"
  is: 550187297801715062777
  says: "the supply here is 550 SBTC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3f690f43a9fca689829a22bf925c89b7a48ca57f"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000007122985656e38bdc0302db86685bb972b145bd3c"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3f690f43a9fca689829a22bf925c89b7a48ca57f", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003f690f43a9fca689829a22bf925c89b7a48ca57f0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3f690f43a9fca689829a22bf925c89b7a48ca57f"]
  is: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f690f43a9fca689829a22bf925c89b7a48ca57f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f690f43a9fca689829a22bf925c89b7a48ca57f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  min: 1290
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x3f690f43a9fca689829a22bf925c89b7a48ca57f"
  fn: "owner()(address)"
  is: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "redeem"
  call: "0x7dbac0aa440a25d7fb43951f7b178ff7a809108d"
  data: "0xf3fef3a3000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf00000000000000000000000000000000000000000000000003bbd717ce0f3800"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x094c0e36210634c3cfa25dc11b96b562e0b07624":
      stateDiff:
        "0x89ba97a3b851030a81c4397de9305fa42f2f80bfa6472ff362be1037ebb85716": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  is: "0x"
  says: "a stranger with 0.269 SBTC takes all the cbBTC in the token's vault, one for one"
  for: [what, notes]
- id: "redeem-pot"
  call: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7dbac0aa440a25d7fb43951f7b178ff7a809108d"]
  is: 26904510
  says: "the vault had 0.269 cbBTC to pay with at the block"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "no contract on the other chains that were read locks SBTC; the vault is open to anyone for cbBTC"
  for: [notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SBTC: one verifier, two keys; the key 0xc1364ad8 can switch it; the run mints the supply again; the daily cap limits only sends; the vault pays cbBTC to anyone"
  claims: "8caee7272559ef290e4c696fa275c37773b81de37d89d5e717e541a4d752fce9"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0xc1364ad8 as the one switch key; switch passes from it and reverts from another; one verifier gives two keys; the one-key run mints."
  claims: "8765d6f6670fe751c783d058d027c39a7ad04f6b9620974f1de45bef49f98491"
related: []
---

## What happens

This LayerZero bridge mints SBTC on messages from BNB Chain. One counts once one verifier signs it with ECDSA keys. With two keys, or its owner's plain key, which can first switch the verifiers, a quantum attacker mints SBTC at will. Its vault here pays cbBTC for it while it has some.

## Evidence

- [Its code](https://etherscan.io/address/0x3f690f43a9fca689829a22bf925c89b7a48ca57f#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 550 SBTC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at StoneBTCLayerZeroAdapter.sol line 3565.

Peers are set for 9 chains; the run uses BNB Chain. Who can change it: 0xc1364ad8, a plain account that has sent 1,290 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,392 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xc1364ad857462e1b60609d9e56b5e24c5c21a312
- Sourcify for 0x3f690f43a9fca689829a22bf925c89b7a48ca57f: verified, name StoneBTCLayerZeroAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the two keys the verifiers need.
- Where forged SBTC can go: its vault 0x7dbac0aa pays cbBTC for it to anyone, one for one, as far as it has any: 0.269 at the block (redeem, redeem-pot). WBTC and FBTC are for listed accounts. The other ends mint and hold none locked; two of the nine could not be read (home).
- Fewest keys: one. 0xc1364ad8 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
