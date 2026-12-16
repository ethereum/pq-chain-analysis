---
id: hybridresolver-95dea872-rotate-signer-before-migrating
format: 2
title: 'HybridResolver: replace a gateway signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a listed signer moves to real code, and the owner can add another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  name: HybridResolver
  code: verified
  code_url: https://etherscan.io/address/0x95dea87297bcc938e9fb37611e78304a48be9a45#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d5a68d0a558317a3a6e4007d203c7e0c410498b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a listed signer's account takes real code, add a new gateway key with addSigner and remove the old
  one.
evidence_level: source
checks:
- id: addr-lookup
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/HybridResolver.sol
  line: 145
  has: revert OffchainLookup(
  says: resolve sends addr queries to the off-chain gateway through OffchainLookup
  for:
  - what
- id: verify
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/HybridResolver.sol
  line: 158
  has: SignatureVerifier.verify(extraData, response);
  says: resolveWithProof takes the signer from SignatureVerifier.verify
  for:
  - evidence-1
  - what
- id: listed
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/HybridResolver.sol
  line: 159
  has: 'require(signers[signer], ''SignatureVerifier: Invalid sigature'');'
  says: resolveWithProof accepts only a signer on the stored list
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/SignatureVerifier.sol
  line: 37
  has: address signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig);
  says: the signer is recovered from the response with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: refuse-unlisted
  call: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000ffffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002abcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a927b794dc8f7eafb350e90ef8b986ed285519ecbd6ce83e800c812b3371d3856459dfab56274f77b82d5736d58d83ff20a15f949ff8f50267328ed445af1cd91c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000095dea87297bcc938e9fb37611e78304a48be9a4500000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SignatureVerifier: Invalid sigature'
  says: a valid ECDSA response from a key not on the list is refused
  for:
  - what
- id: accept-listed
  call: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000ffffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002abcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a927b794dc8f7eafb350e90ef8b986ed285519ecbd6ce83e800c812b3371d3856459dfab56274f77b82d5736d58d83ff20a15f949ff8f50267328ed445af1cd91c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000095dea87297bcc938e9fb37611e78304a48be9a4500000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x95dea87297bcc938e9fb37611e78304a48be9a45':
      stateDiff:
        '0xa3c1274aadd82e4d12c8004c33fb244ca686dad4fcc8957fc5668588c11d9502': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002abcd000000000000000000000000000000000000000000000000000000000000'
  says: the same response passes once its key is set on the list (storage override)
  for:
  - what
- id: signer-listed
  call: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  fn: signers(address)(bool)
  args:
  - '0x34f35ca03ba2547035c1cd4a2d591bdd38055530'
  is: true
  says: this key is on the signer list at the block
  for:
  - what
- id: signer-code
  code: '0x34f35ca03ba2547035c1cd4a2d591bdd38055530'
  is: empty
  says: that listed key's account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x34f35ca03ba2547035c1cd4a2d591bdd38055530'
  is: 148
  says: that listed key's account has sent 148 transactions
  for:
  - notes
- id: add-src
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/HybridResolver.sol
  lines:
  - 177
  - 180
  has: signers[signer] = true;
  says: addSigner, owner-only, puts a key on the signer list
  for:
  - action
  - evidence-2
- id: remove-src
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/HybridResolver.sol
  lines:
  - 186
  - 189
  has: signers[signer] = false;
  says: removeSigner, owner-only, takes a key off the signer list
  for:
  - action
  - evidence-2
- id: owner
  call: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  fn: owner()(address)
  is: '0x5d5a68d0a558317a3a6e4007d203c7e0c410498b'
  says: the resolver's owner at the block
  for:
  - what
- id: safe-threshold
  call: '0x5d5a68d0a558317a3a6e4007d203c7e0c410498b'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - what
- id: safe-owners
  call: '0x5d5a68d0a558317a3a6e4007d203c7e0c410498b'
  fn: getOwners()(address[])
  is:
  - '0xd2af8ccd9cfa829b4ed184531377f51cd3e84237'
  - '0x05cb1f7c781aca7a232cbe0cd78ba96a140d42ed'
  - '0x980abf154694fe3fea424ed095b04c6365e92f9b'
  says: the owner Safe has three owners
  for:
  - what
- id: safe-version
  call: '0x5d5a68d0a558317a3a6e4007d203c7e0c410498b'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner runs Safe 1.4.1
  for:
  - notes
- id: add-owner
  call: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  data: '0xeb12d61e000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x5d5a68d0a558317a3a6e4007d203c7e0c410498b'
  is: 0x
  says: addSigner called from the owner Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-owner
  call: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  data: '0x0e316ab700000000000000000000000034f35ca03ba2547035c1cd4a2d591bdd38055530'
  from: '0x5d5a68d0a558317a3a6e4007d203c7e0c410498b'
  is: 0x
  says: removeSigner called from the owner Safe succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: add-other
  call: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  data: '0xeb12d61e000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x34f35ca03ba2547035c1cd4a2d591bdd38055530'
  reverts_with: '0x82b42900'
  says: addSigner called by the listed key itself reverts as unauthorized
  for:
  - evidence-2
- id: view-only
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/HybridResolver.sol
  line: 157
  has: ) external view returns (bytes memory) {
  says: resolveWithProof is a view function and stores nothing
  for:
  - notes
- id: expiry
  source: '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  file: src/contracts/resolver/SignatureVerifier.sol
  line: 38
  has: 'require(expires >= block.timestamp, ''SignatureVerifier: Signature expired'');'
  says: the response must carry an expiry not yet passed
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95dea87297bcc938e9fb37611e78304a48be9a45'
  is: 0
  says: the resolver holds no ETH at the block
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
- who: r-95dea872, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: in scope (it gates payers resolving stealth names; two names still use it), answers
    count only from a listed ECDSA key, and the 2-of-3 owner Safe can add and remove signers. PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers check at HybridResolver.sol:159 after ECDSA.recover (SignatureVerifier.sol:37); live via listed codeless key 0x34f35ca0; onlyOwner add/removeSigner calls from the Safe pass"
  claims: "3c322c190187b415e064a54a55fcfc2d01d490602ea57c45a4c4227cb000d8c6"
related: []
---

## What happens

HybridResolver accepts an off-chain ENS address answer only if a key on its signer list signed it with ECDSA. A key whose account takes real code is refused; an EIP-7702 delegation still works. The path is live: a listed key has no code, and the owner, a 2-of-3 Safe, can add or remove keys.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x95dea87297bcc938e9fb37611e78304a48be9a45#code) recovers the gateway's signature with ECDSA and accepts it only from a key on the signer list.
- [addSigner and removeSigner](https://etherscan.io/address/0x95dea87297bcc938e9fb37611e78304a48be9a45#code) change the list; a call from the owner Safe succeeds, one from another account reverts.

## Reviewer notes

### Mechanism

resolve (HybridResolver.sol, lines 138-147) answers addr queries by reverting OffchainLookup to the gateway URL. resolveWithProof (lines 154-160) calls SignatureVerifier.verify, which recovers the signer with OpenZeppelin ECDSA.recover (SignatureVerifier.sol, line 37) and requires an unexpired response (line 38); line 159 then requires signers[signer]. A call with a test key's signature reverts with the list's error, and passes once that key is set on the list by a storage override. addSigner and removeSigner (lines 177-191) are onlyOwner; the owner is a Safe 1.4.1 with threshold 2 and three owners. A listed key (0x34f35ca0) is an account that has no code and nonce 148.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a direct path for the same act: the addr branch of resolve reverts to the gateway (line 145) rather than reading a stored address.
- Ruled out: pending signed requests: resolveWithProof is a view function (line 157) and keeps no state, so nothing signed waits on chain.
- Ruled out: a closed path: the expiry is chosen by the signer inside the signed response, and a far-future expiry passes at the block.
- Ruled out: funds: the address holds 0 ETH at the block; the card makes no claim about tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
