---
id: contract-9fcd2712-rotate-signer-before-migrating
format: 2
title: Squeekchain mining stops if the telemetry signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the telemetry signer's account takes real code; then no batch is accepted until the key
  is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  code: bytecode
  code_url: https://etherscan.io/address/0x9fcd27123ec13668d918d75df6979c433106c5d7#code
  copies: 2
  family: 6d78c578fcc0cb87dee4508cddb62835
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Rotate the telemetry signer with rotateTelemetrySigner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: sel-submit
  selector: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: submitBatch((uint64,uint64,bytes32)[],bytes)
  says: the contract has a submitBatch function that takes a batch of rounds and a signature
  for:
  - what
- id: sel-rotate
  selector: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: rotateTelemetrySigner(address,address)
  says: the contract has a rotateTelemetrySigner(address,address) function
  for:
  - action
  - evidence-2
- id: storage-signer
  storage: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  slot: 6
  is: '0x0000000000000000000000004c63e6365df8471f4f45f1a9614b51b633b9b5a7'
  says: storage slot 6 holds 0x4c63e6365df8471f4f45f1a9614b51b633b9b5a7, the address the telemetrySigner getter
    returns
  for:
  - evidence-1
  - what
- id: signer
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: telemetrySigner()(address)
  is: '0x4c63E6365DF8471f4f45f1A9614b51b633b9B5a7'
  says: the telemetry signer getter returns the same address as slot 6
  for:
  - what
- id: guardian-zero
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: guardian()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no guardian is set at the block
  for:
  - notes
- id: authority
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: authority()(address)
  is: '0xA0Cc486b86C7C6E87DE906e19078bFC57AcE7603'
  says: the contract names 0xA0Cc486b86C7C6E87DE906e19078bFC57AcE7603 as its authority
  for:
  - notes
- id: paused-false
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: active
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: isActive()(bool)
  is: true
  says: 'isActive() is true at the block: the token''s miningContract() is this address'
  for:
  - notes
- id: latest-round
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: latestRound()(uint64)
  is: 0
  says: 'no batch has been submitted yet: the latest round is 0'
  for:
  - notes
- id: token
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: token()(address)
  is: '0x9a59374eb9f7d30946aa7f2ae9d5263bdd8e9c1e'
  says: the contract mints the token at 0x9a59374Eb9F7D30946aa7f2aE9D5263bDD8e9c1E
  for:
  - evidence-3
  - what
- id: token-name
  call: '0x9a59374eb9f7d30946aa7f2ae9d5263bdd8e9c1e'
  fn: name()(string)
  is: Squeekchain
  says: that token is Squeekchain
  for:
  - evidence-3
  - what
- id: token-mining
  call: '0x9a59374eb9f7d30946aa7f2ae9d5263bdd8e9c1e'
  fn: miningContract()(address)
  is: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  says: the token names this address as its mining contract
  for:
  - evidence-3
  - what
- id: token-mint
  call: '0x9a59374eb9f7d30946aa7f2ae9d5263bdd8e9c1e'
  fn: mint(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000000000000000
  from: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  is: 0x
  says: the token lets this address mint
  for:
  - what
- id: reward-receiver
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: rewardReceiver()(address)
  is: '0x9FA28AF1C9622835677F944cEb500476E613394A'
  says: the minted reward goes to the reward receiver stored in slot 8
  for:
  - what
- id: bytecode-mint
  bytecode: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  has: 40c10f19
  says: the contract's code carries the token's mint(address,uint256) selector
  for:
  - what
- id: bytecode-ecrecover
  bytecode: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all gas (PUSH1 0x01 ... GAS STATICCALL), so the recovery has
    no fixed gas budget
  for:
  - evidence-1
  - what
- id: bytecode-authority
  bytecode: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  has: a0cc486b86c7c6e87de906e19078bfc57ace7603
  says: the authority 0xA0Cc486b86C7C6E87DE906e19078bFC57AcE7603 is a constant in the code, not a stored owner
  for:
  - evidence-2
- id: no-erc1271
  selector: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no isValidSignature(bytes32,bytes) selector, so it has no ERC-1271 check
  for:
  - what
- id: code-signer
  code: '0x4c63e6365df8471f4f45f1a9614b51b633b9b5a7'
  is: empty
  says: 'the telemetry signer has no code at the block: it is a plain account'
  for:
  - justification
  - what
- id: nonce-signer
  nonce: '0x4c63e6365df8471f4f45f1a9614b51b633b9b5a7'
  is: 0
  says: the telemetry signer has never sent a transaction
  for:
  - what
- id: submit-rejects
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  data: '0x52ad5d79000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xA0Cc486b86C7C6E87DE906e19078bFC57AcE7603'
  reverts_with: '0x42d750dc0000000000000000000000006c65ca001271e858adf6b7021b87e021df1f2c7c0000000000000000000000004c63e6365df8471f4f45f1a9614b51b633b9b5a7'
  says: a 65-byte signature that recovers another address is refused with that address and the stored telemetry
    signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate-ok
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: rotateTelemetrySigner(address,address)()
  args:
  - '0x4c63E6365DF8471f4f45f1A9614b51b633b9B5a7'
  - '0x1111111111111111111111111111111111111111'
  from: '0xA0Cc486b86C7C6E87DE906e19078bFC57AcE7603'
  is: 0x
  says: the authority's call that replaces the stored signer with a new one does not revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-wrong
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: rotateTelemetrySigner(address,address)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x4c63E6365DF8471f4f45f1A9614b51b633b9B5a7'
  from: '0xA0Cc486b86C7C6E87DE906e19078bFC57AcE7603'
  reverts_with: '0x24c4fe43'
  says: the rotation refuses a first argument that is not the current stored signer
  for:
  - action
- id: rotate-unauth
  call: '0x9fcd27123ec13668d918d75df6979c433106c5d7'
  fn: rotateTelemetrySigner(address,address)
  args:
  - '0x4c63E6365DF8471f4f45f1A9614b51b633b9B5a7'
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8e4a23d6'
  says: an account other than the authority, with no guardian set, cannot replace the stored signer
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9fcd2712, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Squeekchain''s mining contract at 0x9fcd2712 mints SQK to its reward receiver for batches of mining
    rounds. submitBatch recovers the batch''s 65-byte signature and requires it to equal the telemetry signer stored
    in slot 6, reverting with both addresses otherwise; the recovery is the ecrecover precompile called with all
    gas, and the code holds no ERC-1271 selector. rotateTelemetrySigner replaces the stored key and requires the
    old key; its caller, the authority 0xA0Cc…7603, is a live account with no code. The Squeekchain token names
    this address as its mining contract. The path is open (unpaused, SQK still mintable) but no batch has ever been
    submitted (latestRound 0). A signer whose account takes real code is refused: PQ-17 migration notice, INFORMATIONAL;
    the code is unverified, so the card is a candidate.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. submitBatch recovers the 65-byte batch signature and requires it to equal the telemetry signer stored in slot 6, reverting with both addresses otherwise; the selector exists, the compare is in the runtime code, and the code holds no ERC-1271 selector. rotateTelemetrySigner is authority-only and succeeds from the authority account in an eth_call while another caller is refused, so the key can be replaced. The Squeekchain token names this address as its mining contract, which is what gives the notice a subject, and the path is open but unused (isActive true, unpaused, latestRound 0), which the card states. The code has no verified source, so a candidate with bytecode evidence is correct."
  claims: "5328c57dd7cd09f0539693d705a82480aeb7138ba8f99c480d01d6d01b1a5503"
related: []
---

## What happens

Squeekchain's mining contract mints SQK to its reward receiver for batches of mining rounds. A batch needs a signature from the key stored as the telemetry signer. If that account takes real code, the signature stops recovering and every batch is refused until the key is replaced.

## Evidence

- [The contract's code](https://etherscan.io/address/0x9fcd27123ec13668d918d75df6979c433106c5d7#code) recovers the batch signer and refuses any address but the stored telemetry signer.
- [rotateTelemetrySigner](https://etherscan.io/address/0x9fcd27123ec13668d918d75df6979c433106c5d7#code) replaces that stored key, and the contract's authority can call it.
- [The Squeekchain token](https://etherscan.io/address/0x9a59374eb9f7d30946aa7f2ae9d5263bdd8e9c1e#code) names this address as its mining contract.

## Reviewer notes

### Mechanism

submitBatch (0x52ad5d79) first requires isActive (the token's miningContract() is this address), then that the paused bit is clear (slot 8, bit 176), then 1 to 144 rounds. It builds an EIP-712 digest over the batch and recovers the signer from the 65-byte signature with the ecrecover precompile, called with GAS (PUSH1 0x01 ... GAS STATICCALL). The recovered address must equal telemetrySigner in storage slot 6 (PUSH1 0x06 SLOAD at 0x1497); otherwise it reverts UnauthorizedSigner (0x42d750dc) carrying both addresses, and a signature that recovers nothing reverts ECDSAInvalidSignature (0xf645eedf). On success it writes slots 2 to 5 and calls the token's mint(rewardReceiver, reward) (0x40c10f19, receiver from slot 8). rotateTelemetrySigner (0x952c0de6) requires isActive, msg.sender == guardian if a guardian is set else the constant authority 0xa0cc486b86c7c6e87de906e19078bfc57ace7603, and its first argument equal to the current signer (0x24c4fe43), then writes the second argument into slot 6. No other function writes slot 6, and the code has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: 0x1626ba7e is absent from the code and the stored signer has no code at the block (code empty, nonce 0), so only an ECDSA signature from that key is accepted.
- Ruled out: Fixed gas: the precompile is called with GAS, not a constant, so the recovery has no gas budget fixed in the code.
- Ruled out: Dormant or closed path: isActive is true and paused is false at the block, and a 65-byte signature that recovers another address reverts at the signer comparison, not earlier, so the path reaches the check; no batch has been submitted yet (latestRound 0).
- Ruled out: The signature is checked in the same call that uses it, so no other party holds it while a later check decides on it.
- Ruled out: The row covers two addresses with this code; the storage, keys and use stated here are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
