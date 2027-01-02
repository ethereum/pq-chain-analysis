---
id: bboft-d459eced-dvn-mint
format: 2
title: "Forged bridge messages mint BB without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd459eceddafcc1d876a3be7290a2e16e801073a3"
  name: "BBOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd459eceddafcc1d876a3be7290a2e16e801073a3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x681a12a2e496fbe469092d7ad029ff3b8cefaafb"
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
  source: "0xd459eceddafcc1d876a3be7290a2e16e801073a3"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xd459eceddafcc1d876a3be7290a2e16e801073a3"
  fn: "symbol()(string)"
  is: "BB"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd459eceddafcc1d876a3be7290a2e16e801073a3"
  fn: "totalSupply()(uint256)"
  is: 1936029344803000000000000
  says: "the supply here is 1,936,029 BB"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xd459eceddafcc1d876a3be7290a2e16e801073a3"
  fn: "peers(uint32)(bytes32)"
  args: [30293]
  is: "0x000000000000000000000000dc9b35d1b4160693827b54fe1f19fd349bbfd386"
  says: "a sender is set for BounceBit, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd459eceddafcc1d876a3be7290a2e16e801073a3", 30293]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BounceBit counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d459eceddafcc1d876a3be7290a2e16e801073a30000000000000000000000000000000000000000000000000000000000007655"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BounceBit counts with two required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd459eceddafcc1d876a3be7290a2e16e801073a3"]
  is: "0x681a12a2e496fbe469092d7ad029ff3b8cefaafb"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d459eceddafcc1d876a3be7290a2e16e801073a3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076550000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x681a12a2e496fbe469092d7ad029ff3b8cefaafb"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d459eceddafcc1d876a3be7290a2e16e801073a3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076550000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x681a12a2e496fbe469092d7ad029ff3b8cefaafb"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x681a12a2e496fbe469092d7ad029ff3b8cefaafb"
  min: 466
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xd459eceddafcc1d876a3be7290a2e16e801073a3"
  fn: "owner()(address)"
  is: "0x681a12a2e496fbe469092d7ad029ff3b8cefaafb"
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
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "the contract on BounceBit holds no BB to release, and sending there is refused"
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BB: two verifiers, four keys; one plain key can switch them; the run mints the supply again; BounceBit holds no BB to release and sending there is refused"
  claims: "b0c8dc9c9e676012b387dafd49c47c2d25a43e8eca9b27f0540c29dad366bbac"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0x681a12a2 as the one switch key; switch passes from it and reverts from another; two verifiers of quorum 2 give four keys; the one-key run mints."
  claims: "66a2ab37e6491a6ca095ae3e93602a0f673c41be9f8500077cdc19d767430010"
related: []
---

## What happens

This contract is the LayerZero bridge of BB: it mints BB when a message from BounceBit says so. The message counts once two verifiers have signed it with ECDSA keys. With four keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker mints BB at will.

## Evidence

- [Its code](https://etherscan.io/address/0xd459eceddafcc1d876a3be7290a2e16e801073a3#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BounceBit through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1,936,029 BB, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain; the run uses BounceBit. Who can change it: 0x681a12a2, a plain account that has sent 466 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,822 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x681a12a2e496fbe469092d7ad029ff3b8cefaafb
- Sourcify for 0xd459eceddafcc1d876a3be7290a2e16e801073a3: verified, name BBOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The token's own code changes only how tokens are burned on the way out; the mint is the library's, with no cap.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the four keys the verifiers need.
- Where forged BB can go: nowhere today. The home contract on BounceBit locks BB, but held none at the last block its public node has, of 19 August 2026, and refused to pay one unit. Sending there is refused too: LayerZero's executor does not serve BounceBit (home).
- Fewest keys: one. 0x681a12a2 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
