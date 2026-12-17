---
id: offchainresolver-70e27fe8-rotate-signer-before-migrating
format: 2
title: OffchainResolver signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x70e27fe870a96162b6ae23cbdb8d76f9f382a809#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any signer key with removeSigner and addSigner before its holder moves that account to real code.
evidence_level: source
checks:
- id: gateway
  source: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  file: contracts/OffchainResolver.sol
  lines:
  - 13
  - 16
  has: Implements an ENS resolver that directs all queries to a CCIP read gateway.
  says: the contract is an ENS resolver that directs queries to an off-chain gateway
  for:
  - what
- id: resolve
  source: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  file: contracts/OffchainResolver.sol
  lines:
  - 61
  - 71
  has: OffchainResolver.resolveWithProof.selector
  says: resolve() reverts with the gateway URL and the resolveWithProof callback
  for:
  - what
- id: verify
  source: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  file: contracts/SignatureVerifier.sol
  line: 29
  has: address signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig);
  says: the response signature is recovered with ECDSA over the request hash
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  file: contracts/ECDSA.sol
  line: 172
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered signer comes from the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  source: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  file: contracts/OffchainResolver.sol
  lines:
  - 89
  - 94
  has: signers[signer],
  says: resolveWithProof returns the result only when the recovered signer is in the signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  file: contracts/OffchainResolver.sol
  lines:
  - 39
  - 49
  has: function removeSigner(address _signer) public onlyOwner
  says: addSigner and removeSigner, both onlyOwner, change the signer set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  fn: owner()(address)
  is: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
  says: the owner account that can call addSigner and removeSigner
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
  is: 60
  says: the owner account has sent 60 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: signer
  call: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  fn: signers(address)(bool)
  args:
  - '0xc9a39015cb7c64c743815e55789ab63a321fb249'
  is: true
  says: 0xc9a3...b249 is in the signer set at the block
  for:
  - evidence-2
- id: signer-code
  code: '0xc9a39015cb7c64c743815e55789ab63a321fb249'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: contract-code
  code: '0x70e27fe870a96162b6ae23cbdb8d76f9f382a809'
  is: contract
  bytes: 4850
  says: the address runs 4,850 bytes of contract code
  for:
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
- who: r-70e27fe8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: OffchainResolver.resolveWithProof (OffchainResolver.sol 89-95) verifies
    gateway answers with SignatureVerifier.verify (SignatureVerifier.sol 26-34), recovering the signer with ECDSA.recover
    and requiring signers[signer] (91-93); addSigner and removeSigner are onlyOwner (39-49) and the owner 0x9c4171b69e5659647556e81007ef941f9b042b1a
    is a live account (nonce 60). Signer 0xc9a39015cb7c64c743815e55789ab63a321fb249 is in the set and has no code
    at the block. resolveWithProof is a view call, so its 0 transactions in 90 days do not make the signed path
    dormant. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms ECDSA.recover checked against signers[] in resolveWithProof with onlyOwner addSigner/removeSigner; node: signer 0xc9a3\u2026b249 in set, owner 0x9c41\u202642b1a live, path live."
  claims: "c2b3686c6f418be0d6919138df5fc5df1cd629b5820ea7a4045c223b51a50028"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms ECDSA.recover checked against signers[] in resolveWithProof with onlyOwner addSigner/removeSigner; node: signer 0xc9a3\u2026b249 in set, owner 0x9c41\u202642b1a live, path live."
  claims: "c2b3686c6f418be0d6919138df5fc5df1cd629b5820ea7a4045c223b51a50028"
related: []
---

## What happens

This ENS resolver points clients to an off-chain gateway and accepts an answer whose ECDSA signature matches a stored signer. The owner adds or removes signers. A signer whose account takes real code stops being accepted, so the owner replaces that key first; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x70e27fe870a96162b6ae23cbdb8d76f9f382a809#code) recovers the response signer with ECDSA and requires it in the signer set, which the owner edits with addSigner and removeSigner.
- Signer 0xc9a39015cb7c64c743815e55789ab63a321fb249 is in the signer set and has no code; the [owner](https://etherscan.io/address/0x9c4171b69e5659647556e81007ef941f9b042b1a) account has sent 60 transactions.

## Reviewer notes

### Mechanism

OffchainResolver.resolve (contracts/OffchainResolver.sol lines 61-71) reverts with OffchainLookup naming the stored gateway url and resolveWithProof as the callback. resolveWithProof (lines 89-95) calls SignatureVerifier.verify (contracts/SignatureVerifier.sol lines 26-34), which decodes (result, expires, sig) from response and (extraData, sender) from request, recovers signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig), requires expires >= block.timestamp, and returns the signer. ECDSA.recover (contracts/ECDSA.sol line 172) calls the ecrecover precompile. resolveWithProof then requires signers[signer] (lines 91-93). The signers mapping (line 19) is set in the constructor (lines 26-32) and changed by addSigner (lines 39-44) and removeSigner (lines 46-49), both onlyOwner (Ownable.sol lines 35, 50-51). At block 26,438,999 the owner is 0x9c4171b69e5659647556e81007ef941f9b042b1a (no code, nonce 60) and signers[0xc9a39015cb7c64c743815e55789ab63a321fb249] is true, that account having no code. Under EIP-8151 ecrecover returns no address when the recovered account has real code, so this signer's responses revert in ECDSA.recover until the owner removes it with removeSigner and adds another with addSigner; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not fixed-gas: the source calls Solidity's ecrecover builtin; the runtime bytecode's staticcall to 0x01 is preceded by GAS (0x5a), forwarding the remaining gas.
- Ruled out: Not rechecked-later: resolveWithProof verifies the signature and returns the result in the same view call; no other party relies on it in a separate on-chain step.
- Ruled out: No ERC-1271 path: SignatureVerifier.verify calls ECDSA.recover only, and resolveWithProof compares the recovered address with signers[signer].
- Ruled out: No direct-call alternative for the signer: the signer has no function here; its only role is signing gateway responses checked in resolveWithProof.
- Ruled out: Not an implementation or a copy: the dossier's facts show no proxy or upgrade slot, no DELEGATECALL and no upgrade function; the code here is OffchainResolver itself (4,850 bytes), and the scan lists no copies.
- Ruled out: The stored gateway url (url()) is https://ens-gate.main.smartlayer.network/{sender}/{data}.json; the verified source does not name a team, so no project is set.
- Ruled out: No replay is cited: the dossier has no scan or replay record for this row, and no real transaction was checked.
- Ruled out: No transactions called this address in the 90 days to the block (dossier use); resolveWithProof is view and called by CCIP-read clients, so that count does not make the signed path dormant: signers[0xc9a39015cb7c64c743815e55789ab63a321fb249] is true and the owner is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
