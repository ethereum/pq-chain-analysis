---
id: beefyclient-bcbebc20-sender-gas-limits
format: 2
title: BeefyClient submissions run out of gas at the relayer's limit under EIP-8151
status: candidate
severity: LOW
justification: A real call fails at its sender's gas limit under EIP-8151; no gas amount is fixed in code, so a
  new estimate fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  name: BeefyClient
  project: snowbridge
  code: verified
  code_url: https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 327
impact: liveness
action: Re-estimate the relayer's gas limit for submitFiatShamir under the change; the contract fixes no gas amount,
  so the limit has to rise.
evidence_level: executed
checks:
- id: fn
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 539
  has: function submitFiatShamir(
  says: submitFiatShamir takes a commitment, a bitfield, validator proofs and an MMR leaf
  for:
  - evidence-1
  - what
- id: verify
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 573
  has: verifyFiatShamirCommitment(commitmentHash, bitfield, vset, proofs);
  says: the call verifies the validator proofs before it records anything
  for:
  - evidence-1
- id: recover
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 731
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: each proof's signature is recovered with ECDSA and must equal the account it names
  for:
  - evidence-1
  - what
- id: count
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  lines:
  - 708
  - 713
  has: if (proofs.length != requiredSignatures) {
  says: the call must carry exactly the number of proofs the set requires
  for:
  - what
- id: gas
  bytecode: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  has: 82805260015afa15
  says: the recovery is a STATICCALL to the precompile given GAS, not a fixed amount
  for:
  - action
  - justification
  - what
- id: fiat-sigs
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: fiatShamirRequiredSignatures()(uint256)
  is: 103
  says: the Fiat-Shamir path asks for 103 signatures
  for:
  - what
- id: latest
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: latestBeefyBlock()(uint64)
  is: 33923005
  says: the contract has verified Polkadot block 33,923,005, so it is in use
  for:
  - notes
- id: selector
  selector: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: submitFiatShamir((uint32,uint64,(bytes2,bytes)[]),uint256[],(uint8,bytes32,bytes32,uint256,address,bytes32[])[],(uint8,uint32,bytes32,uint64,uint32,bytes32,bytes32),bytes32[],uint256)
  says: the runtime code dispatches submitFiatShamir at selector 0xc7d6e93d
  for:
  - notes
- id: tx
  tx: '0xaa34c7fc073d14be70f83ed71dc718ca76b8379cb328dfbde68429eda4afb732'
  to: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  ok: true
  says: a real transaction from 0xBa9bC9a8Aa87872f7B990031bde984A00b9CEd49 to this contract succeeded
  for:
  - evidence-2
  - what
- id: r-today
  replay: '0xaa34c7fc073d14be70f83ed71dc718ca76b8379cb328dfbde68429eda4afb732'
  run: today
  ok: true
  says: replayed as sent, the transaction reproduces its real receipt
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0xaa34c7fc073d14be70f83ed71dc718ca76b8379cb328dfbde68429eda4afb732'
  run: eip8151
  ok: false
  says: under the change the same transaction fails at the same gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  code: '0xba9bc9a8aa87872f7b990031bde984a00b9ced49'
  is: empty
  says: 'the sender has no code: the limit comes from the software that sends the transaction'
  for:
  - action
- id: gateway
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: BEEFY_CLIENT()(address)
  is: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  says: the Snowbridge gateway is configured with this contract as its BEEFY light client
  for:
  - evidence-3
- id: team
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 20
  has: docs.snowbridge.network
  says: the contract's own documentation link names Snowbridge
  for:
  - project
- id: builtin
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, called without a gas argument
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcbebc20, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BeefyClient (Snowbridge), verified. A real direct call to submitFiatShamir (0xaa34c7fc, 103 validator
    proofs) succeeds today using 2,057,477 of its 2,077,412 gas limit and runs out of gas under EIP-8151 (dossier
    replay), so the relayer''s limit is what fails; the contract gives the recovery GAS and has no ERC-1271. PQ-18,
    LOW, candidate: no eip8151_more_gas run in the dossier, so the fix rests on the code forwarding all gas; the
    card names the two transactions that reach it through 0xF57F9e62 in ruled out. project snowbridge from BeefyClient.sol''s
    docs link and the gateway''s BEEFY_CLIENT() getter. Refuter re-ran all of it and agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified BeefyClient: a real submitFiatShamir with 103 proofs uses 2,057,477 of its 2,077,412 limit today and fails under EIP-8151 in the study's replay; the recovery is given GAS and there is no ERC-1271, so the relayer's limit is what fails. LOW PQ-18, candidate."
  claims: "86d91a0e04447d0679cd9b0c49c147eb3ab8e0b0592ad7ee351235fd1404e9f0"
related: []
---

## What happens

BeefyClient verifies Polkadot BEEFY commitments: submitFiatShamir recovers one ECDSA signature per validator proof and records a new MMR root. A submission carrying 103 proofs used 2,057,477 of its 2,077,412 gas limit. Under EIP-8151 the same call runs out of gas at that limit.

## Evidence

- [submitFiatShamir](https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code) recovers one ECDSA signature per validator proof and reverts when one does not match the account it names.
- [This transaction](https://etherscan.io/tx/0xaa34c7fc073d14be70f83ed71dc718ca76b8379cb328dfbde68429eda4afb732) to BeefyClient succeeded today; replayed under EIP-8151 it runs out of gas at its 2,077,412 limit.
- [Snowbridge's gateway](https://etherscan.io/address/0x27ca963c279c93801941e1eb8799c23f407d68e7#code) is configured with this contract as its BEEFY light client, so the bridge's message verification depends on these submissions.

## Reviewer notes

### Mechanism

submitFiatShamir (BeefyClient.sol:539) takes a commitment, a bitfield, an array of validator proofs and an MMR leaf; verifyFiatShamirCommitment (702-738) requires proofs.length to equal min(fiatShamirRequiredSignatures, length/3+1) and recovers each proof's signature with ECDSA.recover (731) against the account the proof names. fiatShamirRequiredSignatures() is 103 at the block. Transaction 0xaa34c7fc calls it directly with 103 proofs, 103 distinct validator accounts, and a gas limit of 2,077,412; its receipt uses 2,057,477, leaving 19,935 spare. The replay under EIP-8151 fails with OutOfGasError having used the whole 2,077,412. The recovery is Solidity's ecrecover builtin, compiled to PUSH1 0x01 GAS STATICCALL at code offset 0x2e21, so the contract fixes no gas amount for it: the extra cost per recovery is paid out of the sender's limit, and a higher limit is the fix. The study's record holds no run of this transaction with more gas, so whether a higher limit suffices is left as a question.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the runtime code reaches precompile 1 through PUSH1 0x01 GAS STATICCALL, not a constant, so this is the sender's limit and not a fixed-gas fault.
- Ruled out: The address not in use: 327 transactions called it in the 90 days to the block, and latestBeefyBlock() is 33,923,005 at the block, so it is live.
- Ruled out: A proxy or an implementation behind one: the tool reads no proxy, no delegation and no admin, and the code that runs is this address's own.
- Ruled out: Two other failing replays of this code, 0x7727ec89 (limit 140,903, used 139,765) and 0x37539e32 (limit 141,409, used 140,269), send the call through 0xF57F9e62, a contract that forwards it, so this card rests on the direct call 0xaa34c7fc instead.
- Ruled out: A signer taking real code: the run with real code at the recovered signer (eip8151_signer_code) of 0x7727ec89 fails earlier, inside the signature check, which is another issue and not this card.

### Questions

- Does the same transaction pass with a higher gas limit? The study's record holds no run of 0xaa34c7fc with more gas, so the card says the fix rests on the code giving the recovery all but 1/64 of the gas left, not that a measured run passes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
