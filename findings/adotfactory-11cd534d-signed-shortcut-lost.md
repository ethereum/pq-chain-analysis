---
id: adotfactory-11cd534d-signed-shortcut-lost
format: 2
title: Adot factory's signed deploy stops for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed, signed deploy breaks for a user who moves to real code; the direct deploy stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11cd534dba5fb9899dfaedae7e08a3db24ef11df'
  name: AdotFactory
  code: verified
  code_url: https://etherscan.io/address/0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e#code
  proxy_of: '0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e'
  copies: 2
  family: 611d0f37b7155d8862754fb1a6877104
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell users whose accounts take real code to call deployProxy themselves; the signed delegacyDeployProxy
  rejects them.
evidence_level: source
checks:
- id: recover
  source: '0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e'
  file: contracts/collection/AdotFactory.sol
  line: 60
  has: .recover(_signature);
  says: verify recovers the signer of an EIP-712 request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e'
  file: contracts/collection/AdotFactory.sol
  line: 61
  has: return signer == _req.from;
  says: the recovered address must equal the user named in the request
  for:
  - evidence-1
  - justification
  - what
- id: relayed
  source: '0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e'
  file: contracts/collection/AdotFactory.sol
  lines:
  - 71
  - 76
  has: _deployProxyDeterministic(_req.from, _req.contractType, _data);
  says: delegacyDeployProxy deploys for req.from once its signature verifies
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct
  source: '0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e'
  file: contracts/collection/AdotFactory.sol
  lines:
  - 66
  - 68
  has: _deployProxyDeterministic(msg.sender, _type, _data);
  says: deployProxy deploys for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: impl
  storage: '0x11cd534dba5fb9899dfaedae7e08a3db24ef11df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e'
  says: the proxy runs the AdotFactory implementation
  for:
  - notes
- id: multisig
  call: '0x11cd534dba5fb9899dfaedae7e08a3db24ef11df'
  fn: multisig()(address)
  args: []
  is: '0xce68A565C0f46c99BA5596CF369DDea741B677a5'
  says: the factory is initialized and its multisig is set
  for:
  - notes
- id: multisig-eoa
  code: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  is: empty
  says: the multisig is an account with no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11cd534dba5fb9899dfaedae7e08a3db24ef11df'
  is: '0'
  says: the factory holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11cd534d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: aDOT factory proxy: the relayed delegacyDeployProxy accepts only an ECDSA signature from req.from
    with no ERC-1271 path, so a user whose account takes real code loses the relayed deploy; the direct deployProxy
    does the same deploy without a signature and is in use (tx 0x456bb21c at block 26405431). Re-rated LOW to INFORMATIONAL
    PQ-19 (lost signed shortcut, direct path remains). Upgrade multisig 0xce68...77a5 is an account without code
    with 21 transactions. Refuter agreed with no objections; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show verify recovering an EIP-712 signature with ECDSA and requiring req.from, delegacyDeployProxy deploying for req.from, and deployProxy doing the same for msg.sender without a signature; the proxy runs AdotFactory. A lost signed shortcut with a direct path: INFORMATIONAL PQ-19."
  claims: "d94c3108fa05ccd05661df59170d1a7f42af2258b48055a56fd97e90fa47a6db"
related: []
---

## What happens

Adot's factory deploys a contract for a user, either when the user calls it or when anyone relays the user's ECDSA-signed request. A user whose account takes real code loses the relayed path and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e#code) recovers the signer with ECDSA and accepts only the address named in the request.
- [deployProxy](https://etherscan.io/address/0xbc6bfd76ed7f574ea3e8419ebf7cc778f5219d8e#code) deploys for the caller with no signature, the same act as the signed delegacyDeployProxy.

## Reviewer notes

### Mechanism

The proxy delegates to AdotFactory (UUPS). delegacyDeployProxy (lines 71-76) checks the data hash and the nonce of req.from, then verify (lines 59-62), which recovers an EIP-712 signature with OpenZeppelin ECDSA and requires it to equal req.from, then calls _deployProxyDeterministic for req.from. deployProxy (lines 66-68) calls the same internal function with msg.sender, so it uses the same nonce as salt and gives the same result without a signature. Under EIP-8151 the recovery fails for a from address with real code, so only the relayed path is lost. Upgrades are gated by onlyMultisig (line 55); the multisig at the block is 0xce68a565c0f46c99ba5596cf369ddea741b677a5, an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: verify has none (lines 59-62).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: a signature held by another party and checked later: the signature only lets a relayer deploy for the signer now; nothing is held or released later.
- Ruled out: funds at stake: the address holds no ETH at the block (Multicall3 getEthBalance returns 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
