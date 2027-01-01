---
id: contract-794c60af-owner-ecdsa-keys
format: 2
title: "A quantum attacker with two signer keys empties this fixed-signer wallet"
status: candidate
severity: CRITICAL
justification: "Two forged keys take everything; nobody can change the signers, and it isn't shown whose money it is."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x794c60af4541a30e6c7e9684c96331b1d55e282f#code
  proxy_of:
  copies: 86
  family: '0x11651291aa4aec0fb6853868eb7657539f545f5b2b502cf43c0bc6481dc3d137'
  upgradeable: "no"
  admin:
value:
  usd: 178628
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the signers move the money to a wallet that checks post-quantum signatures, before a quantum computer can forge theirs."
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 632079fb9a1461011d5780637df73e271461018a578063959f9114146101e557806397f6c448146101fc57806398f44b9a146102dc578063a0b7967b146103a3578063abe3219c146103ce575b
  says: the code has seven functions, none of which writes the signers
  for:
  - evidence-3
  - justification
  - what
- id: callersigner
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 5b60006108903361043b565b151561089b57600080fd5b
  says: a send reverts unless the caller is a signer
  for:
  - evidence-1
  - what
- id: otherthancaller
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610b3557600080fd5b
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 60206040516020810390808403906000865af11580
  says: the signature goes to the ecrecover precompile with all remaining gas
  for:
  - what
  - evidence-1
  - justification
- id: no1271a
  selector: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: s0
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xa77a720aa6cdc73f2a72faaaf49a2b75613a1402'
  says: signer 0
  for:
  - notes
- id: s1
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x61238e7fe866164f51150dfe18af7c50042134d6'
  says: signer 1
  for:
  - notes
- id: s2
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x33b7e0a953d8bc91a961abd00b38921c852e561d'
  says: signer 2
  for:
  - what
- id: s3
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - what
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x794c60af4541a30e6c7e9684c96331b1d55e282f"]
  is: 113495773406000000000
  says: "the wallet's ETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x794c60af4541a30e6c7e9684c96331b1d55e282f":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000b7dbccd94064cda1c260b4bf0bf4f1365b9b1fd0"
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73794c60af4541a30e6c7e9684c96331b1d55e282f5af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c4480000000000000000000000000000000000000000000000062711fc961cdb2c00000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c308ab5933c4f4cca098f5615723890a68442352be213209eefcaa43dca6e3df6c2b0f71502d3821a486399220f0767e6ced71b196ecd73e009f231a510d1e901b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  is: "0x0000000000000000000000000000000000000000000000062711fc961cdb2c00"
  says: "with two test keys listed as signers, their signatures send the wallet's whole ETH to the attacker"
  for: [what, evidence-2, justification]
- id: one-short
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x794c60af4541a30e6c7e9684c96331b1d55e282f":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000b7dbccd94064cda1c260b4bf0bf4f1365b9b1fd0"
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73794c60af4541a30e6c7e9684c96331b1d55e282f5af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c4480000000000000000000000000000000000000000000000062711fc961cdb2c00000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414cfbba709aff05163949138b1d69ad83b1f6b2944413e0fcce627a7af1b908f61d2c99c1985c2a50b77a9dd7ffbc24ea4010ece9d5823c1734e18d3e52b7131f1b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "with one signature fewer the payment is refused"
  for: [evidence-2]
- id: same-twice
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x794c60af4541a30e6c7e9684c96331b1d55e282f":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73794c60af4541a30e6c7e9684c96331b1d55e282f5af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c4480000000000000000000000000000000000000000000000062711fc961cdb2c00000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414cfbba709aff05163949138b1d69ad83b1f6b2944413e0fcce627a7af1b908f61d2c99c1985c2a50b77a9dd7ffbc24ea4010ece9d5823c1734e18d3e52b7131f1b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "one signature given twice does not count as two"
  for: [notes]
- id: not-listed
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f73794c60af4541a30e6c7e9684c96331b1d55e282f5af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c4480000000000000000000000000000000000000000000000062711fc961cdb2c00000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000d00000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c308ab5933c4f4cca098f5615723890a68442352be213209eefcaa43dca6e3df6c2b0f71502d3821a486399220f0767e6ced71b196ecd73e009f231a510d1e901b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "without the test keys on the list, the same call is refused"
  for: [notes]
- id: owners-pay
  tx: "0x109ad745bb9154d8148be19226bae32755ec14b4badf8ab63517729700e24b74"
  to: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  ok: true
  says: "the signers paid 0.1 ETH out with their own signatures, in block 23,605,047"
  for: [action, notes]
- id: owners-pay-run
  call: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  from: "0x61238e7fe866164f51150dfe18af7c50042134d6"
  at: 23605046
  data: "0x97f6c448000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000000000068f3a72900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000c40f234513f667e1df1d412c4d745df00d79e28200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004112a79c0527e59ec23e7cdcbf16fd0945be474778b1fe5bc37ac822e0a489c7413227e0a5f21367cac527ebee876ae1223db74728415ce3f2e035f18babce540f1c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the same signed payment, run again one block earlier, passes"
  for: [action, notes]
- id: not-a-proxy
  storage: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-owner
  selector: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x794c60af4541a30e6c7e9684c96331b1d55e282f"
  has: "5af4"
  absent: true
  says: "it never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a38b083c62599cefd01d808a9239e9cf532ee735/validator-withdrawals/validators/794c60af.tsv"
  says: "its 61 validators with 1,952 ETH at block 26,738,500"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-794c60af-custody-wallets-fixed-signers]
---

## What happens

This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. A quantum attacker who recovers two of the keys sends its 113.50 ETH to itself.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x794c60af4541a30e6c7e9684c96331b1d55e282f#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- In a simulation, two test keys send all 113.50 ETH of [the wallet](https://etherscan.io/address/0x794c60af4541a30e6c7e9684c96331b1d55e282f) to the attacker; with one signature fewer it fails.
- [Its seven functions](https://etherscan.io/address/0x794c60af4541a30e6c7e9684c96331b1d55e282f#code) include none that adds, removes or replaces a signer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The ETH send (0x97f6c448) hashes the word ETHER, the recipient, the amount, an expiry and a sequence number, recovers the signer, and requires it to be listed and different from the caller. The attacker needs one key to send the transaction and one to sign.

The signers are set at deployment and nothing writes them later. Rated CRITICAL (exposure rubric, step 4): the one thing left to the signers is to pay the money out, and that is a fix only if the money is theirs, which nothing shows.

### Checks

- It is also the withdrawal address of 61 validators with 1,952 ETH, not in `value.usd`. The wallet can't order them out: its payment carries no data, and an exit or a merge needs data. The ETH arrives here once the validators' own keys end them, and the same two keys then take it.
- eth_getCode at block 26,732,540: 3,647 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan for 0x794c60af4541a30e6c7e9684c96331b1d55e282f: not verified
- value at block 26,732,540: 113.50 ETH + 1 priced token = $178,628

### Questions

Is the money the signers' own, or deposits of other people? The chain does not show it. A check that shows it is the signers' own makes the card MEDIUM.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: MEDIUM to CRITICAL: `whose` is open and nobody can change the signers, so step 4 decides (the census on #6482, 2026-12-29 17:20).
- 2026-12-29: checks for no owner and no upgrade.
- 2026-12-31: its validators' stake named in the notes (#209).
