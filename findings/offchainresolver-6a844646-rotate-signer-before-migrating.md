---
id: offchainresolver-6a844646-rotate-signer-before-migrating
format: 2
title: Offchain ENS resolver fails if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a listed key moves to real code, and the owner can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x6a844646443f29df2fd47f92e3520b61f3fc0754#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signing key with addSigner and remove the old one before the gateway's key moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  file: SignatureVerifier.sol
  line: 29
  has: address signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig);
  says: the gateway's answer is checked by recovering its signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  file: ECDSA.sol
  lines:
  - 172
  - 175
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns zero is an invalid signature, so the answer is refused
  for:
  - justification
  - what
- id: require
  source: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  file: OffchainResolver.sol
  lines:
  - 89
  - 94
  has: '(address signer, bytes memory result) = SignatureVerifier.verify(extraData, response); require( signers[signer],
    "SignatureVerifier: Invalid sigature"); return result;'
  says: resolveWithProof returns the answer only when the recovered signer is in the list
  for:
  - evidence-1
  - what
- id: reject
  call: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  data: '0xf4d4d2f8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041555046523f7a2ab3a02fd8720cb2ba9369ddffba07af76180c57a2e4cf5dfecd308cfd97632d82673fde4165d81e4b7cb1c4d4f75352ce89e9f128c228fc3ff01b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006a844646443f29df2fd47f92e3520b61f3fc07540000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SignatureVerifier: Invalid sigature'
  says: a valid, unexpired signature by a key not in the list (private key 1) is refused
  for:
  - evidence-1
  - what
- id: url
  call: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  fn: url()(string)
  is: https://ens-gate.main.smartlayer.network/{sender}/{data}.json
  says: the gateway URL the resolver sends lookups to is set
  for:
  - what
- id: add
  source: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  file: OffchainResolver.sol
  lines:
  - 39
  - 40
  has: function addSigner(address _newSigner) public onlyOwner { signers[_newSigner] = true;
  says: the owner can add a signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  file: OffchainResolver.sol
  lines:
  - 46
  - 47
  has: function removeSigner(address _signer) public onlyOwner { signers[_signer] = false;
  says: the owner can remove a signing key
  for:
  - action
  - evidence-2
- id: owner
  call: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  fn: owner()(address)
  is: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
  says: the owner who can add and remove signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
  is: 60
  says: the owner has sent 60 transactions, so it is a live key
  for:
  - justification
- id: add-owner
  call: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x9c4171b69e5659647556e81007ef941f9b042b1a'
  is: ''
  says: a call of addSigner from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deploy
  tx: '0xa1c49771c2417376330233cdf69df0db2806830d8adaafc78e96812382774963'
  ok: true
  says: the deployment transaction of the resolver
  for:
  - evidence-2
- id: deploy-logs
  logs: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 18989658
  to: 18989658
  count: 1
  has: c9a39015cb7c64c743815e55789ab63a321fb249
  says: the deployment set 0xc9a39015cb7c64c743815e55789ab63a321fb249 as signer (NewSigners)
  for:
  - evidence-2
- id: signer-listed
  call: '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  fn: signers(address)(bool)
  args:
  - '0xc9a39015cb7c64c743815e55789ab63a321fb249'
  is: true
  says: the key set at deployment is still a signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0xc9a39015cb7c64c743815e55789ab63a321fb249'
  is: empty
  says: the listed key's account has no code yet
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a844646443f29df2fd47f92e3520b61f3fc0754'
  is: 0
  says: the resolver holds no ETH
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
- who: r-6a844646, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): OffchainResolver (ENS CCIP-read gateway resolver) accepts
    a gateway answer only if ECDSA recovers a listed signer, with no ERC-1271 branch; the owner, a keyless account
    with 60 transactions, can addSigner/removeSigner (both pass from the owner at the block), so the key can be
    replaced before it migrates. whose and project left empty. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signed path recovers with ECDSA and compares with the stated stored signer, no ERC-1271 path exists, the owner or admin can replace the key as the calls at the block show, and no other card covers this address."
  claims: "e7a59e213e8b139fce35b5fef3bd2f83a71398e13dcb20b3d639f636a85ba071"
related: []
---

## What happens

This ENS resolver sends lookups to an offchain gateway and accepts an answer only if a key in its signer list signed it with ECDSA. If that key's account moves to real code, lookups fail until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x6a844646443f29df2fd47f92e3520b61f3fc0754#code) recovers the gateway's signature with ECDSA and refuses a signer not in its list.
- The [owner](https://etherscan.io/address/0x9c4171b69e5659647556e81007ef941f9b042b1a) can add and remove signers; the key set at [deployment](https://etherscan.io/tx/0xa1c49771c2417376330233cdf69df0db2806830d8adaafc78e96812382774963) is still listed.

## Reviewer notes

### Mechanism

resolve always reverts with OffchainLookup pointing clients to the gateway URL stored in url. The client calls resolveWithProof with the gateway's answer: SignatureVerifier.verify (lines 29-33) recovers the signer with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol lines 172-175, 25-26), and resolveWithProof (OffchainResolver.sol lines 89-94) requires signers[signer]. Under EIP-8151 a listed key whose account has real code recovers to zero, so every answer is refused. addSigner and removeSigner (lines 39-49) are onlyOwner; the owner 0x9c41...2b1a is an account without code that has sent 60 transactions, and a call of addSigner from it succeeds at the block. The deployment (tx 0xa1c4...4963, block 18,989,658, sent by the owner) emitted NewSigners with 0xc9a39015cb7c64c743815e55789ab63a321fb249, which signers() still returns true for; that account has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover (ECDSA.sol line 172), which forwards the remaining gas; no constant gas appears in the source.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof has none (lines 89-94).
- Ruled out: a direct path without a signature: resolveWithProof is the only function that returns a result, and it needs the signature.
- Ruled out: funds: the contract holds 0 ETH and has no payable or withdrawal function; what depends on it is name resolution only, so whose is left empty.
- Ruled out: a random key: a well-formed signature by the key of private key 1 (0x7E5F...5Bdf) is refused with 'SignatureVerifier: Invalid sigature', so the list is enforced.
- Ruled out: other signers: only the deployment block's logs were read; keys added later through addSigner were not listed, and no card sentence depends on them. Which ENS names use this resolver was not read (lookups are calls, not transactions, so 0 transactions in 90 days says nothing about use).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
