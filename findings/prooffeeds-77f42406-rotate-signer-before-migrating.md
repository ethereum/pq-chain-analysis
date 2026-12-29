---
id: prooffeeds-77f42406-rotate-signer-before-migrating
format: 2
title: "ProofFeeds takes no new value once its one signer's account has real code"
status: confirmed
severity: INFORMATIONAL
justification: "Nobody is found to lose by it: a search found no contract that reads this feed, and it never recorded a value."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  name: ProofFeeds
  code: verified
  code_url: https://etherscan.io/address/0x77f424061b18d1746b6b4e9ecd34818d10b07558#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Replace the signer with changeOwner, through a privilegedCall it signs, before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  file: contracts/MultipartyCommons.sol
  line: 85
  has: return ECDSA.recover(generateMessageHash(hashStruct), v, r, s) == mpOwner();
  says: isMessageSignatureValid recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-1271
  bytecode: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - notes
- id: no-1271-legacy
  bytecode: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: set-value
  source: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  file: contracts/ProofFeeds.sol
  line: 102
  has: requireValidProof(signedMerkleTreeRoot_, data_);
  says: a value is recorded only with a valid proof, which needs that signature
  for:
  - what
  - evidence-1
  - notes
- id: changeowner-self
  source: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  file: contracts/NonProxiedOwnerMultipartyCommons.sol
  lines:
  - 29
  - 32
  has: selfCall
  says: changeOwner carries the selfCall check
  for:
  - what
  - evidence-2
  - notes
  - action
- id: self-only
  source: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  file: contracts/MultipartyCommons.sol
  line: 17
  has: "require(msg.sender == address(this), \"MP: NO_ACCESS\");"
  says: "selfCall: only the contract itself may call"
  for:
  - what
  - evidence-2
  - notes
- id: privileged
  source: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  file: contracts/MultipartyCommons.sol
  line: 65
  has: checkMessageSignature(
  says: "the call that makes it call itself needs the signer's signature"
  for:
  - what
  - evidence-2
  - notes
  - action
- id: direct-refused
  call: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  data: "0x595c05c1000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x4060c4b55f5001b9062ac3950bbda685e0ef4158"
  reverts_with: "MP: NO_ACCESS"
  says: the signer itself is refused a direct changeOwner
  for:
  - what
  - evidence-2
  - notes
- id: signer
  call: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  fn: mpOwner()(address)
  is: "0x4060c4b55f5001b9062ac3950bbda685e0ef4158"
  says: The signer it keeps in storage is 0x4060c4b55f5001b9062ac3950bbda685e0ef4158 at the block
  for:
  - what
  - evidence-3
  - notes
- id: signer-code
  code: "0x4060c4b55f5001b9062ac3950bbda685e0ef4158"
  is: empty
  says: "the signer's account has no code: an ECDSA key controls it"
  for:
  - evidence-3
  - notes
- id: no-values
  call: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  fn: getMetricsCount()(uint256)
  is: 0
  says: no value was ever recorded
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/2c6b1b1fe9ae8f3faf2eb096ee77e285ba4c5d2c/self-replacing-signers/README.md
  says: "the search for contracts that read this one: calls, code and storage; none found"
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: no-impl
  storage: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
  - upgradeable
- id: no-proxy-admin
  storage: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for:
  - notes
  - upgradeable
- id: no-beacon
  storage: "0x77f424061b18d1746b6b4e9ecd34818d10b07558"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for:
  - notes
  - upgradeable
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultipartyCommons.sol:85 checks mpOwner 0x4060..4158, a plain key; changeOwner is selfCall and only privilegedCall on that signature reaches it, as the refused direct call shows"
  claims: "1ee56950cff13d590eac5b86347e2700550372c6230e2cef1fc0d4f440a7334c"
related: []
---

## What happens

ProofFeeds records a value only with an ECDSA signature of its one stored signer, and only that signer's signature can replace the signer. If the signer's account takes real code, neither works any more. A search found no contract that reads it, and it has never recorded a value.

## Evidence

- [setValue](https://etherscan.io/address/0x77f424061b18d1746b6b4e9ecd34818d10b07558#code) needs a signature that ecrecover returns the stored signer for; the code never asks that account.
- [changeOwner](https://etherscan.io/address/0x77f424061b18d1746b6b4e9ecd34818d10b07558#code) runs only when the contract calls itself, through a privilegedCall the signer signed.
- The signer is [0x4060…4158](https://etherscan.io/address/0x4060c4b55f5001b9062ac3950bbda685e0ef4158), an account without code. The feed's count of values is 0.

## Reviewer notes

### Mechanism

setValue (ProofFeeds.sol, 101) and setValues (112) need a signed root: isMessageSignatureValid (MultipartyCommons.sol, 84-86) compares ECDSA.recover with mpOwner(). changeOwner (NonProxiedOwnerMultipartyCommons.sol, 29) is selfCall, and only privilegedCall (MultipartyCommons.sol, 63) makes the contract call itself, on the same signature. No proxy, no upgrade function. Under EIP-8151 a signer with real code recovers to nothing, so no value and no new signer can be set. Anyone may send setValue, and a reader could not make the signer vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Readers (check `search`): ethPandaOps Xatu, blocks 10,000,000 to 26,800,000. The only transaction that ever called it is its own setup, in block 18,362,740. No contract was found whose code holds its address or that ever stored it. INFORMATIONAL (the census on #6053).
- A reader that only calls it off chain would leave no trace; its answers there depend on the same signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: back from fixed/ (the census on #6053): only its signer's own signature replaces the signer. Stays INFORMATIONAL: a search found no reader. The old confirmation is removed.
