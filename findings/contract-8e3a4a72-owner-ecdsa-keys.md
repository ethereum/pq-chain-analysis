---
id: contract-8e3a4a72-owner-ecdsa-keys
format: 2
title: "A quantum attacker with two signer keys empties this fixed-signer wallet"
status: confirmed
severity: MEDIUM
justification: "Two forged keys take everything; the signers' own money is safe once they move it to another wallet."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code
  proxy_of:
  copies: 86
  family: '0x11651291aa4aec0fb6853868eb7657539f545f5b2b502cf43c0bc6481dc3d137'
  upgradeable: "no"
  admin:
value:
  usd: 8438417
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the signers move the money to a wallet that checks post-quantum signatures, before a quantum computer can forge theirs."
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 632079fb9a1461011d5780637df73e271461018a578063959f9114146101e557806397f6c448146101fc57806398f44b9a146102dc578063a0b7967b146103a3578063abe3219c146103ce575b
  says: the code has seven functions, none of which writes the signers
  for:
  - evidence-3
  - justification
  - what
- id: callersigner
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 5b60006108903361043b565b151561089b57600080fd5b
  says: a send reverts unless the caller is a signer
  for:
  - evidence-1
  - what
- id: otherthancaller
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610b3557600080fd5b
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  has: 60206040516020810390808403906000865af11580
  says: the signature goes to the ecrecover precompile with all remaining gas
  for:
  - what
  - evidence-1
  - justification
- id: no1271a
  selector: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: s0
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xb1e92d369c6816726797ef3d2c85a78eea305cf7'
  says: signer 0
  for:
  - notes
- id: s1
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x6791a83771016bc79672ee1a03575b1fc76b13d5'
  says: signer 1
  for:
  - notes
- id: s2
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x26a7426c42965505e4dcc6e2b35c7657565103c4'
  says: signer 2
  for:
  - what
- id: s3
  call: '0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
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
  args: ["0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"]
  is: 5361566669000000000000
  says: "the wallet's ETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f738e3a4a7208aa489cc0a1c7290070811b07e60c875af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c448000000000000000000000000000000000000000000000122a6af3ea8675dd000000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ccabdc6b79096c11d5288179c1ffdd08a38e0cce101f627b3a242f1704294b6e7a7f1955c340f30f5d604a29123f4efd8ed8bc00eabd162c1bc8eb97a59d98ad1b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000b7dbccd94064cda1c260b4bf0bf4f1365b9b1fd0"
  is: "0x000000000000000000000000000000000000000000000122a6af3ea8675dd000"
  says: "with two test keys listed as signers, their signatures send the wallet's whole ETH to the attacker"
  for: [what, evidence-2, justification]
- id: one-short
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f738e3a4a7208aa489cc0a1c7290070811b07e60c875af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c448000000000000000000000000000000000000000000000122a6af3ea8675dd000000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413b87f44e268e56e1dd5c4c684335be50b342b6ba6438dda2e7b91233e93cad58372eae458bd1b97da68d9b66ca06d66d408ad34c4407593adadb1e11266fdf1f1c000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000b7dbccd94064cda1c260b4bf0bf4f1365b9b1fd0"
  reverts: true
  says: "with one signature fewer the payment is refused"
  for: [evidence-2]
- id: same-twice
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f738e3a4a7208aa489cc0a1c7290070811b07e60c875af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c448000000000000000000000000000000000000000000000122a6af3ea8675dd000000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413b87f44e268e56e1dd5c4c684335be50b342b6ba6438dda2e7b91233e93cad58372eae458bd1b97da68d9b66ca06d66d408ad34c4407593adadb1e11266fdf1f1c000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  reverts: true
  says: "one signature given twice does not count as two"
  for: [notes]
- id: not-listed
  call: "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  data: "0x00000000"
  override:
    "0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a":
      code: "0x62000164620000715f395f5f620001645f5f738e3a4a7208aa489cc0a1c7290070811b07e60c875af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff397f6c448000000000000000000000000000000000000000000000122a6af3ea8675dd000000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ccabdc6b79096c11d5288179c1ffdd08a38e0cce101f627b3a242f1704294b6e7a7f1955c340f30f5d604a29123f4efd8ed8bc00eabd162c1bc8eb97a59d98ad1b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "without the test keys on the list, the same call is refused"
  for: [notes]
- id: owner-search
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/deb5a9f714db7475087df1c906fd554771e55eb0/money-owners/five-wallets.md"
  says: "who might own the wallet: what was searched and what it showed"
  for: [notes]
- id: owners-pay
  tx: "0x0cef64246e7d0374699195ebabceb8fab7b5378d0e14c2412beb72da1b13d1a1"
  to: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  ok: true
  says: "the signers paid 3,321 ETH out with their own signature and call, in block 13,036,820"
  for: [action, notes]
- id: owners-pay-run
  call: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  from: "0x6791a83771016bc79672ee1a03575b1fc76b13d5"
  at: 13036819
  data: "0x97f6c4480000000000000000000000000000000000000000000000b4082220968044000000000000000000000000000000000000000000000000000000000000611a7d9900000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000b6755ab841484901708fbbf76367037200c6c3100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410324a794787741477a58e53211f21626f3249965f6fb25e89483e5404f41837c4dda301f4c356b99b9b2a4b232a3d155b4eb1fd5aba315e7d726aa4f2bd4b9da1c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the same signed payment, run again one block earlier, passes"
  for: [action, notes]
- id: signer-new
  nonce: "0x6791a83771016bc79672ee1a03575b1fc76b13d5"
  at: 11561026
  is: 0
  says: "before the payer paid it, signer 1 had never sent a transaction"
  for: [whose, notes]
- id: signer-funded
  tx: "0x91321e295eba4913c97f53c1518b26ce04664f335f094383aeddf0e2efa4687c"
  to: "0x6791a83771016bc79672ee1a03575b1fc76b13d5"
  ok: true
  says: "the payer, 0x14e318c0, sent signer 1 its first ETH in block 11,561,027"
  for: [whose, notes]
- id: signer-deployed
  tx: "0x5f2330c24a2c953e3edf39ce76ea802615da32d37360c30af4784cbeca97a42d"
  ok: true
  says: "signer 1 deployed the wallet with it 18 blocks later"
  for: [whose, notes]
- id: six-deposits
  logs: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 11561089
  to: 11561406
  count: 6
  says: "the wallet took six deposits in these blocks, 20,409 ETH"
  for: [whose, notes]
- id: payer-paid
  logs: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 11561406
  to: 11561406
  has: "0x14e318c09eb7cf77826b359bd8695d040f72ec10"
  says: "the last of them, 3,000 ETH, names 0x14e318c0 as the payer"
  for: [whose, notes]
- id: payer-record
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ad44c39915e3a66dd0ea63c2a4e505648a0342c4/money-owners/fixed-signers.md"
  says: "every payer of the wallet: all six deposits came from 0x14e318c0"
  for: [whose, justification, notes]
- id: not-a-proxy
  storage: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-owner
  selector: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  has: "5af4"
  absent: true
  says: "it never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: payer-paid-1
  logs: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 11561089
  to: 11561089
  has: "0x14e318c09eb7cf77826b359bd8695d040f72ec10"
  says: "the deposit of 10 ETH names 0x14e318c0 as the payer too"
  for: [whose, notes]
- id: payer-paid-2
  logs: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 11561178
  to: 11561178
  has: "0x14e318c09eb7cf77826b359bd8695d040f72ec10"
  says: "the deposit of 2,400 ETH names 0x14e318c0 as the payer too"
  for: [whose, notes]
- id: payer-paid-3
  logs: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 11561229
  to: 11561229
  has: "0x14e318c09eb7cf77826b359bd8695d040f72ec10"
  says: "the deposit of 5,000 ETH names 0x14e318c0 as the payer too"
  for: [whose, notes]
- id: payer-paid-4
  logs: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 11561400
  to: 11561400
  has: "0x14e318c09eb7cf77826b359bd8695d040f72ec10"
  says: "the deposit of 5,000 ETH names 0x14e318c0 as the payer too"
  for: [whose, notes]
- id: payer-paid-5
  logs: "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87"
  topic: "0x0113761859388286b05db53a5354f9ae21375ba9131de67113c0964d7bc397b1"
  from: 11561402
  to: 11561402
  has: "0x14e318c09eb7cf77826b359bd8695d040f72ec10"
  says: "the deposit of 4,999 ETH names 0x14e318c0 as the payer too"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: two forged signer keys send the whole 5,361.57 ETH; no proxy, owner or upgrade changes the fixed signers; whose operator rests on the census's tie 3: MEDIUM."
  claims: "7d7900d392013d1c823da9d05e2658d3ea4982152c9489cc92b9e920e88d836b"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Limb 2 holds: signer 1 (nonce 0 before) was funded by 0x14e318c0 then deployed the wallet; all six deposits name it, and Etherscan shows no other ETH inflow. whose=operator backed."
  claims: "7e1842272cab74456709f1b2c9966d7489407f9686f1a98084672b38b599caf2"
related: [contract-8e3a4a72-custody-wallets-fixed-signers]
---

## What happens

This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. A quantum attacker who recovers two of the keys sends its 5,361 ETH to itself.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- In a simulation, two test keys send all 5,362 ETH of [the wallet](https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87) to the attacker; with one signature fewer it fails.
- [Its seven functions](https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code) include none that adds, removes or replaces a signer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The ETH send (0x97f6c448) hashes the word ETHER, the recipient, the amount, an expiry and a sequence number, recovers the signer, and requires it to be listed and different from the caller. The attacker needs one key to send the transaction and one to sign.

The signers are set at deployment and nothing writes them later. Rated MEDIUM (exposure rubric, step 3): the money reads as the signers' own, and the wallet lets them pay it out to another one.

### Checks

- eth_getCode at block 26,732,540: 3,647 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan for 0x8e3a4a7208aa489cc0a1c7290070811b07e60c87: not verified
- value at block 26,732,540: 5,361.57 ETH + 1 priced token = $8,438,417
- whose: the payer is controlled by a signer (checks `signer-funded`, `signer-deployed`, `payer-paid`), so the balance is read as the signers' own. The chain can't show an agent moving a client's money.
- Whose money, in full: each of the six deposits, 20,409 ETH, names 0x14e318c0 in its own log (checks `payer-paid` and `payer-paid-1` to `payer-paid-5`). The wallet holds 5,361.57 ETH of that and no token.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: a check for `action`; searched for the owner without finding one (#6482).
- 2026-12-29: MEDIUM to CRITICAL: `whose` is open and nobody can change the signers, so step 4 decides (the census on #6482, 2026-12-29 17:20).
- 2026-12-29: CRITICAL to MEDIUM by step 3: checks show that a signer controls the account the money came from, so `whose` is operator (the census on #6497, 2026-12-29 18:55).
- 2026-12-29: checks for no owner and no upgrade.
- 2026-12-30: all six deposits are checked, not only the last (the census on #6632 and #6493). MEDIUM stands.
