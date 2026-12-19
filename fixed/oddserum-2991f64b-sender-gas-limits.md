---
id: oddserum-2991f64b-sender-gas-limits
format: 2
title: OddSerum mints run out of gas under EIP-8151 at their senders' tight limits
status: candidate
severity: LOW
justification: A real mint fails at its sender's gas limit under EIP-8151; a higher limit is the fix, no code change.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  name: OddSerum
  code: verified
  code_url: https://etherscan.io/address/0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613#code
  copies: 1
  upgradeable: 'no'
  admin: '0x077e709fea2edeaf3bd73c98634619e1cc45bd32'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 546
impact: liveness
action: Re-estimate the gas limit of mintWithPoints transactions under EIP-8151 instead of a limit close to today's
  use.
evidence_level: executed
checks:
- id: src-recover
  source: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  file: OddSerum.sol
  line: 69
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: mintWithPoints recovers the signer of the caller's allowance with ECDSA
  for:
  - evidence-2
  - what
- id: src-compare
  source: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  file: OddSerum.sol
  line: 70
  has: require(recoveredSigner == signerAddress
  says: the recovered address must equal the stored signer key
  for:
  - evidence-2
  - what
- id: src-mint
  source: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  file: OddSerum.sol
  line: 79
  has: _safeMint(msg.sender, tokenId);
  says: the tokens are minted to the caller, who sends the transaction
  for:
  - what
  - whose
- id: src-ec
  source: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all remaining gas
  for:
  - action
  - justification
- id: supply
  call: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  fn: totalSupply()(uint256)
  is: '612'
  says: 612 tokens are minted at the block
  for:
  - what
- id: max
  call: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  fn: MAX_SUPPLY()(uint256)
  is: '953'
  says: the supply cap is 953
  for:
  - what
- id: signer
  call: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  fn: signerAddress()(address)
  is: '0x3daf39d9674cc33a88519cc4ce242bb48916cb86'
  says: the signer key is set at the block
  for:
  - evidence-2
- id: tx1
  tx: '0x5f2eddc5396cddffd078a994c0c87f27190b3725900c6931e125e89c3c4f31e2'
  to: '0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613'
  ok: true
  says: a real mint called this contract and succeeded
  for:
  - evidence-1
- id: r1-today
  replay: '0x5f2eddc5396cddffd078a994c0c87f27190b3725900c6931e125e89c3c4f31e2'
  run: today
  ok: true
  says: the mint succeeds in today's rules on the fork engine
  for:
  - evidence-1
  - what
- id: r1-8151
  replay: '0x5f2eddc5396cddffd078a994c0c87f27190b3725900c6931e125e89c3c4f31e2'
  run: eip8151
  ok: false
  says: under EIP-8151 the same mint fails (out of gas at its sender's limit)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r2-today
  replay: '0xed92f8eff0494bcc2aaff3df952c6eb0895928f04533d4eb204eefe84124b005'
  run: today
  ok: true
  says: a second mint succeeds in today's rules
  for:
  - what
- id: r2-8151
  replay: '0xed92f8eff0494bcc2aaff3df952c6eb0895928f04533d4eb204eefe84124b005'
  run: eip8151
  ok: false
  says: under EIP-8151 the second mint fails too (out of gas)
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2991f64b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: OddsErum mintWithPoints: two real mints left about 900 gas spare and run out under EIP-8151; the
    recovery forwards all gas: LOW under PQ-18. Stays a candidate: no more-gas replay. Refuter agreed; no reader
    corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithPoints recovers via ecrecover with all gas (OddSerum.sol:69-70, ECDSA.sol:190); both cited mints left only 901 and 881 gas spare (node receipts), below the up to 3,100 added"
  claims: "e1905360c9055fb453e8ec51baf8dc182d5d35d8e803583c711ba972a436df5b"
related: []
---

## What happens

OddSerum mints NFTs to a caller when the team's signing key has signed that caller's allowance; 612 of 953 are minted. Under EIP-8151 a recovery costs more gas, and real mints sent with a limit close to today's use run out of gas.

## Evidence

- [This mint](https://etherscan.io/tx/0x5f2eddc5396cddffd078a994c0c87f27190b3725900c6931e125e89c3c4f31e2) succeeded, and runs out of gas when replayed under EIP-8151.
- [mintWithPoints](https://etherscan.io/address/0x2991f64bb44bfee20e54d764f8c9ef0fa57b1613#code) recovers the signer with ECDSA and compares it with the stored signer key.

## Reviewer notes

### Mechanism

mintWithPoints (OddSerum.sol, lines 54-83) hashes msg.sender and maxAllowed, recovers the signer with OpenZeppelin ECDSA.recover (line 69), requires it to equal signerAddress (line 70), then mints quantity tokens to msg.sender (line 79). ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 190), which forwards all remaining gas to the precompile, so the contract fixes no gas amount. Tx 0x5f2edd... (block 26,429,140) had a gas limit of 81,113 and used 80,212, 901 spare; tx 0xed92f8... (block 26,429,688) had 76,039 and used 75,158, 881 spare. Both succeed in the unmodified replay and run out of gas in the EIP-8151 replay, which raises the recovery cost by up to 3,100. At the block 612 of 953 tokens are minted, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 190).
- Ruled out: a closed path: totalSupply is 612 of MAX_SUPPLY 953 at the block, and signerAddress is set.
- Ruled out: the signer-code replay of tx 0x5f2edd... reverts: that is the signer key moving to real code, which the owner (0x077e709f..., nonce 57) can replace with setSignerAddress (lines 132-136); it is a separate migration notice on this contract, not folded here.
- Ruled out: an ERC-1271 path: mintWithPoints has none; it matters only for the separate notice.

### Questions

- No replay with more gas is in the dossier; that a higher gas limit lets these mints pass rests on the code forwarding all gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
