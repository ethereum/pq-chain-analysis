---
id: btcboft-2297aebd-dvn-mint
format: 2
title: "Forged LayerZero messages mint BTC.b without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint BTC.b at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2297aebd383787a160dd0d9f71508148769342e3"
  name: "BTCbOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2297aebd383787a160dd0d9f71508148769342e3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa36b7e7894acfaa6c35a8a0ec630b71a6b8a6d22"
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
  source: "0x2297aebd383787a160dd0d9f71508148769342e3"
  file: "@layerzerolabs/solidity-examples/contracts/token/oft/v2/fee/OFTWithFee.sol"
  line: 40
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x2297aebd383787a160dd0d9f71508148769342e3"
  fn: "token()(address)"
  is: "0x2297aebd383787a160dd0d9f71508148769342e3"
  says: "it is the token itself, BTC.b"
  for: [what]
- id: "supply"
  call: "0x2297aebd383787a160dd0d9f71508148769342e3"
  fn: "totalSupply()(uint256)"
  is: 11162462
  says: "the supply here is 0.1116 BTC.b"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x2297aebd383787a160dd0d9f71508148769342e3"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [106]
  is: "0x2297aebd383787a160dd0d9f71508148769342e32297aebd383787a160dd0d9f71508148769342e3"
  says: "a sender is trusted on Avalanche"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x2297aebd383787a160dd0d9f71508148769342e3"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x2297aebd383787a160dd0d9f71508148769342e3"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000002297aebd383787a160dd0d9f71508148769342e3000000000000000000000000000000000000000000000000000000000000006a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts once three verifiers confirm it"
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
- id: "owner"
  call: "0x2297aebd383787a160dd0d9f71508148769342e3"
  fn: "owner()(address)"
  is: "0xa36b7e7894acfaa6c35a8a0ec630b71a6b8a6d22"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-safe"
  call: "0xa36b7e7894acfaa6c35a8a0ec630b71a6b8a6d22"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "a Safe that needs two signatures"
  for: [what, evidence-2, notes]
- id: "switch"
  call: "0x2297aebd383787a160dd0d9f71508148769342e3"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa36b7e7894acfaa6c35a8a0ec630b71a6b8a6d22"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x2297aebd383787a160dd0d9f71508148769342e3"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/Lz1Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/routes.txt"
  says: "every chain with a trusted sender, the verifiers each needs and their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/lz1routes.py"
  says: "the script that read them"
  for: [notes]
- id: "owner-owners"
  call: "0xa36b7e7894acfaa6c35a8a0ec630b71a6b8a6d22"
  fn: "getOwners()(address[])"
  is: ["0x01c28a1b29098175fd5c74f6dd9225b0853325fe", "0xbc1420cad002ed3d572d0ef4ce8218e27ccf9465", "0x73d4365fca757d2b3dd4b1b981e120b77ab18050", "0xba8fbe8ede29dccd189854532b890969f5adf9ed"]
  says: "the Safe's four owners"
  for: [justification, notes]
- id: "owner-key-01c28a1b"
  code: "0x01c28a1b29098175fd5c74f6dd9225b0853325fe"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-bc1420ca"
  code: "0xbc1420cad002ed3d572d0ef4ce8218e27ccf9465"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-73d4365f"
  code: "0x73d4365fca757d2b3dd4b1b981e120b77ab18050"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-ba8fbe8e"
  code: "0xba8fbe8ede29dccd189854532b890969f5adf9ed"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFTWithFee.sol:40; Avalanche needs 3 DVNs, 5 keys, fewest of 8 routes (routes); Safe 2 of 4, all four owners codeless, passes setConfig, others revert; run minted 0.1116"
  claims: "0b86151277300168fc468861a101cf77be258bfbeff8e02b7b94544b31de4680"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFTWithFee.sol:40; Avalanche needs 3 DVNs, 5 keys, fewest of 8 routes (routes); Safe 2 of 4, all four owners codeless, passes setConfig, others revert; run minted 0.1116"
  claims: "4b8e609fccf2dc258557cc85b50dbcaea694ef2059d0afe5d183228576436668"
related: []
---

## What happens

This LayerZero v1 bridge mints BTC.b when a message from Avalanche or another chain says so. Five forged verifier keys on that route are enough, or two forged keys of the owner's Safe, which can switch the verifiers first. Either way a quantum attacker mints BTC.b at will.

## Evidence

- [Its code](https://etherscan.io/address/0x2297aebd383787a160dd0d9f71508148769342e3#code) mints whatever amount a delivered transfer states.
- [A Safe that needs two of 4 signatures](https://etherscan.io/address/0xa36b7e7894acfaa6c35a8a0ec630b71a6b8a6d22) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Avalanche through once three have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 0.1116 BTC.b, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (OFTWithFee.sol line 40). The route from Avalanche needs three verifiers: 0x38027580, 0x589dedbd, 0xa59ba433; together they need five keys. Trusted senders are set for eight chains: 101 needs four verifiers, six keys; 102, 106, 108, 109, 110, 111 and 153 need these three, five keys, the fewest. A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the owner, a Safe that needs two of four signatures, sets the verifiers through the app's setConfig. That is two keys, fewer than the route's five (switch, refused from another account).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,415 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa36b7e7894acfaa6c35a8a0ec630b71a6b8a6d22
- Sourcify for 0x2297aebd383787a160dd0d9f71508148769342e3: verified, name BTCbOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 101, 102, 106, 108, 109, 110, 111, 153. Runs: Avalanche (run). Not run: the other routes, which need as many keys or more, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every open route read; the front names the owner's two keys, which can switch the verifiers first (#7194).
