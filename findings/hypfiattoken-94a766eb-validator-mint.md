---
id: hypfiattoken-94a766eb-validator-mint
format: 2
title: "Forged Hyperlane validator signatures mint eXRD on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Three forged validator keys mint eXRD; the owner can switch the security module once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  name: "HypFiatToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94a766ebdfbbff21428b6c504be7405e74c02774#code
  proxy_of: "0x135c3940bce091d19163391d08dd7fa4ff88d566"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x60b958d77570d007644083cf098211cae46e791e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route at a security module that checks post-quantum signatures, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x135c3940bce091d19163391d08dd7fa4ff88d566"
  file: "contracts/token/extensions/HypFiatToken.sol"
  line: 30
  has: 'IFiatToken(address(wrappedToken)).mint(_recipient, _amount),'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: wrapped
  call: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  fn: "wrappedToken()(address)"
  is: "0x6468e79a80c0eab0f9a2b574c8d5bc374af59414"
  says: "the token the router mints"
  for: [what, evidence-1]
- id: is-minter
  call: "0x6468e79a80c0eab0f9a2b574c8d5bc374af59414"
  fn: "isMinter(address)(bool)"
  args: ["0x94a766ebdfbbff21428b6c504be7405e74c02774"]
  is: true
  says: "eXRD lets the router mint"
  for: [what, evidence-1, notes]
- id: symbol
  call: "0x6468e79a80c0eab0f9a2b574c8d5bc374af59414"
  fn: "symbol()(string)"
  is: "eXRD"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x6468e79a80c0eab0f9a2b574c8d5bc374af59414"
  fn: "totalSupply()(uint256)"
  is: 894649144398451509597378095
  says: "894,649,144 eXRD exist"
  for: [evidence-3, notes]
- id: router
  call: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  fn: "routers(uint32)(bytes32)"
  args: [8453]
  is: "0x000000000000000000000000574134917e3d78705ed865b6ec58fa67f95f9a7e"
  says: "a router is enrolled for Base, so transfers from there are accepted"
  for: [what, notes]
- id: own-ism
  call: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  fn: "interchainSecurityModule()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "it names no module of its own, so the Mailbox's default decides"
  for: [what, notes]
- id: mailbox
  call: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  fn: "mailbox()(address)"
  is: "0xc005dc82818d67af737725bd4bf75435d065d239"
  says: "its Mailbox"
  for: [notes]
- id: default
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "defaultIsm()(address)"
  is: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the Mailbox's default module"
  for: [evidence-2, notes]
- id: path1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x030000000100002105000000000000000000000000574134917e3d78705ed865b6ec58fa67f95f9a7e0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c0277400000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x123039db6c480f8383e2c6bc6e164233aac94f88", "0x5777ee08c03e71a7381166d263bd67319a323adf"], 2]
  says: "it needs both of two modules for a message from Base"
  for: [evidence-2, notes]
- id: pause
  call: "0x123039db6c480f8383e2c6bc6e164233aac94f88"
  fn: "paused()(bool)"
  is: false
  says: "the first is a pause switch, not paused"
  for: [notes]
- id: path2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  fn: "route(bytes)(address)"
  args: ["0x030000000100002105000000000000000000000000574134917e3d78705ed865b6ec58fa67f95f9a7e0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c0277400000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: "0x53718f08187a75325fa5383cc1cef135510e48a0"
  says: "the second sends a message from Base to 0x53718f08"
  for: [evidence-2, notes]
- id: path3
  call: "0x53718f08187a75325fa5383cc1cef135510e48a0"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x030000000100002105000000000000000000000000574134917e3d78705ed865b6ec58fa67f95f9a7e0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c0277400000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5", "0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f"], 1]
  says: "which takes either of two multisigs"
  for: [evidence-2, notes]
- id: validators
  call: "0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x030000000100002105000000000000000000000000574134917e3d78705ed865b6ec58fa67f95f9a7e0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c0277400000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x34a14934d7c18a21440b59dfe9bf132ce601457d", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xb8cf45d7bab79c965843206d5f4d83bb866d6e86", "0xe957310e17730f29862e896709cce62d24e4b773"], 3]
  says: "the message-id multisig needs 3 of 5 validators"
  for: [what, evidence-2, justification, notes]
- id: root-validators
  call: "0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x030000000100002105000000000000000000000000574134917e3d78705ed865b6ec58fa67f95f9a7e0000000100000000000000000000000094a766ebdfbbff21428b6c504be7405e74c0277400000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"]
  is: [["0x34a14934d7c18a21440b59dfe9bf132ce601457d", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xb8cf45d7bab79c965843206d5f4d83bb866d6e86", "0xe957310e17730f29862e896709cce62d24e4b773"], 3]
  says: "the Merkle-root multisig has the same validators and threshold"
  for: [notes]
- id: multisig-code
  bytecode: "0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f"
  has: '735371942d3ed75b10d77f0f4184ddc85cc35a14205af4'
  says: "the multisig delegates to the multisig code 0x5371942d"
  for: [evidence-2, notes]
- id: recover
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "AbstractMultisigIsm.sol"
  line: 87
  has: 'address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));'
  says: "each validator signature is recovered with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: owner
  call: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  fn: "owner()(address)"
  is: "0xa365bf3da1f1b01e2a80f9261ec717b305b2eb8f"
  says: "the owner, who may change the security module"
  for: [justification, action, notes]
- id: set-ism
  call: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  data: "0x0e72cc06000000000000000000000000eb2a48ddc7d660ffb79a71b201cb6fd8daba850f"
  from: "0xa365bf3da1f1b01e2a80f9261ec717b305b2eb8f"
  is: "0x"
  says: "called by the owner, a change of the security module succeeds"
  for: [justification, action, notes]
- id: set-ism-other
  call: "0x94a766ebdfbbff21428b6c504be7405e74c02774"
  data: "0x0e72cc06000000000000000000000000eb2a48ddc7d660ffb79a71b201cb6fd8daba850f"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: owner-key
  code: "0xa365bf3da1f1b01e2a80f9261ec717b305b2eb8f"
  is: "empty"
  says: "the owner is a plain key"
  for: [notes]
- id: owner-sent
  nonce: "0xa365bf3da1f1b01e2a80f9261ec717b305b2eb8f"
  min: 17
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/run-7.txt"
  says: "the run on a fork: minted with test keys, and refused with one key fewer"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/MintersBelow7.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read: default module to the 3-of-5 multisig, ECDSA line, minting right, and the plain key that sets the module; the run mints with three test keys, not with two"
  claims: "d4722455533d47fd937eea4043d8ed4eec8dc0d1d099e182d2fbe2c88b6c2877"
related: []
---

## What happens

This contract is eXRD's Hyperlane router on Ethereum: it mints eXRD when a transfer message from another chain arrives. A message from Base passes on ECDSA signatures of 3 of 5 validators. A quantum attacker who derives those keys mints eXRD to itself, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x94a766ebdfbbff21428b6c504be7405e74c02774#code) mints the eXRD a delivered message states, through the token's mint function.
- [Its security module](https://etherscan.io/address/0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f) asks 3 of 5 validators to sign a message from Base; each signature is recovered with ECDSA.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/f713c80e1674acbf263599957059a67f706009d9/message-minters-below/run-7.txt), three test keys push a forged message from Base through the real contracts and mint 894,649,144 eXRD, as many as existed; with two, nothing.

## Reviewer notes

### Mechanism

Mailbox.process asks the recipient's security module to verify the message, then calls handle, which decodes a receiver and an amount and mints at HypFiatToken.sol line 30. The router names no module, so the Mailbox's default 0x9890de74 decides. It needs both the pause switch 0x123039db, which is not paused, and the routing module 0x5777ee08, which sends a message from Base to 0x53718f08; that takes either a Merkle-root or a message-id multisig of the same 3 of 5 validators. The run gives metadata only to the message-id multisig 0xeb2a48dd, replaces the first 3 validator addresses in its code with test keys, and changes nothing else.

Who can change it: 0xa365bf3d, a plain account, owns the router and sets its security module. It has sent 17 transactions.

Rating: the owner sets the security module, one setting, but no module checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,882 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x135c3940bce091d19163391d08dd7fa4ff88d566
- EIP-1967 admin slot at block 26,738,500: 0x60b958d77570d007644083cf098211cae46e791e
- Sourcify for 0x94a766ebdfbbff21428b6c504be7405e74c02774: verified, name TransparentUpgradeableProxy
- Sourcify for 0x135c3940bce091d19163391d08dd7fa4ff88d566: verified, name HypFiatToken
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 894,649,144 eXRD; what they would sell for was not measured.
- Refused in the run: the same message with 2 test keys.
- Not run: the other routes (domain 1633970780, whose multisig needs 2 of 3).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
