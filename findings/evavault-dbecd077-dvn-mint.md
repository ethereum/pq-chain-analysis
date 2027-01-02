---
id: evavault-dbecd077-dvn-mint
format: 2
title: "Forged bridge messages mint evaETH without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  name: "EvaVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c#code
  proxy_of: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x247aa660ca957c6c488982a0310353abbef02911"
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  file: "src/EvaOFTUpgradeable.sol"
  line: 52
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "symbol()(string)"
  is: "evaETH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "totalSupply()(uint256)"
  is: 1026059365100082471
  says: "the figure totalSupply() reports is 1.03 evaETH, a count the vault keeps, not the tokens minted"
  for: [evidence-3, notes]
- id: "supply-override"
  source: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  file: "EvaVault.sol"
  lines: [95, 96]
  has: "return EvaStorage.layout().virtualShares;"
  says: "totalSupply() returns a count the vault keeps, which a bridge mint does not move"
  for: [notes]
- id: "peer"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
  args: ["0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"]
  is: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "owner"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "owner()(address)"
  is: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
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
- id: "mint-any"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000759a000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c00000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000c7379001ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a message for the most units it can state is accepted"
  for: [what, justification, notes]
- id: "delegate-owners"
  call: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  fn: "getOwners()(address[])"
  is: ["0x5dd3af8e6983d9f3bced6472124957be2083795e", "0x42e24c894dc784276828fe74f47b35b0c8a676fd", "0xb3bfb32977cfd6200ab9537e3703e501d8381c9b"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x5dd3af8e6983d9f3bced6472124957be2083795e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x42e24c894dc784276828fe74f47b35b0c8a676fd"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xb3bfb32977cfd6200ab9537e3703e501d8381c9b"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "redeem-min"
  source: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  file: "EvaVault.sol"
  line: 193
  has: "if (expectedOutput < $.minAmount) revert Errors.MinAmount();"
  says: "a request below the minimum is refused"
  for: [notes]
- id: "redeem-min-is"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "minAmount()(uint256)"
  is: 2000000000000000000
  says: "the minimum is 2 ETH"
  for: [notes]
- id: "redeem-count"
  source: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  file: "EvaVault.sol"
  line: 196
  has: "$.virtualShares -= _amountOfShares;"
  says: "a request can't exceed what the vault counts as issued"
  for: [notes]
- id: "redeem-refused"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  data: "0xaa2f892d0000000000000000000000000000000000000000000000001bc16d674ec80000"
  from: "0x00000000000000000000000000000000c7379001"
  override:
    "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c":
      stateDiff:
        "0xebcf28a121d26c43513ace26bcb213ffffc1030c0a6f906c955a4a0f27ebf19c": "0x0000000000000000000000000000000000000000000000001bc16d674ec80000"
  reverts: true
  says: "a stranger with 2 evaETH, the minimum, asks for ETH and is refused"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/56fa572f2295c0c4a1e99df8fedb11abf72c905a/minter-homes-7402/README.md"
  says: "the redemption attempts, and what the other ends hold"
  for: [notes]
- id: "redeem-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/56fa572f2295c0c4a1e99df8fedb11abf72c905a/minter-homes-7402/evaeth-run.txt"
  says: "a fork: with 2 ETH deposited and 1.03 forged evaETH, a stranger is paid 3.03 ETH once the operator queues it"
  for: [what, notes]
- id: "whose-deposits"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "totalAssets()(uint256)"
  is: 1026059365100082471
  says: "the vault owes its depositors 1.026 ETH"
  for: [whose, notes]
- id: "whose-excess"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "excess()(uint256)"
  is: 338187288722254
  says: "what the operator may take as yield is 0.0003 ETH, under 1%"
  for: [whose, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every re-runnable check holds: two verifiers of three keys; any amount minted; forged evaETH alone is refused, and with 2 ETH deposited first the recorded fork run pays 3.03 ETH"
  claims: "7b565942cb2cb6c22d991a4858cba4f244452db005378f35c384822ee52fad21"
related: []
---

## What happens

This contract is the LayerZero bridge of evaETH: it mints evaETH when a message from Avalanche says so. It counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys mints evaETH at will, and can claim the ETH that others deposited here with it.

## Evidence

- [Its code](https://etherscan.io/address/0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1.03 evaETH to a stranger, the figure totalSupply() reports. One verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at EvaOFTUpgradeable.sol line 52.

Peers are set for 6 chains; the run uses Avalanche. Who can change it: 0xc672cb22, a Safe that needs 2 of 3 owners, sets the verifiers.

- Where forged evaETH can go: anyone may ask this contract for ETH, from 2 evaETH up (redeem-min-is) and never for more than it counts as issued (redeem-count), which is 1.03 (supply). So forged evaETH alone is refused (redeem-refused). But a forger who first deposits 2 ETH can ask for 3.03, and on a fork he was paid all of it: his own and the 1.03 ETH of others (redeem-run). The vault's operator has to queue the request. On the other chains the token burns and mints too, and none is locked (home).
- A shorter way in: two ECDSA keys of that Safe can name other verifiers at once (switch). The verifiers need three.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29
- EIP-1967 admin slot at block 26,740,000: 0x247aa660ca957c6c488982a0310353abbef02911
- Sourcify for 0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c: verified, name TransparentUpgradeableProxy
- Sourcify for 0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29: verified, name EvaVault
- value at block 26,740,000: 0.00 ETH + 1 priced token = $6
- `value.usd` is what the contract itself holds. The run minted as many as totalSupply() reports; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- The run's "supply grew" line reads the overridden totalSupply(), so it shows 0; the stranger's balance rose by 1.03 evaETH.
- Not run: the other routes, and a pause by the team.
- Whose money: the vault owes depositors 1.026 ETH (whose-deposits). The operator may take 0.0003 ETH of yield, under 1% (whose-excess). So the money is read as the depositors'.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: how evaETH is redeemed, with a run, the Safe's owners and the any-amount run added; confirmed for #7402.
