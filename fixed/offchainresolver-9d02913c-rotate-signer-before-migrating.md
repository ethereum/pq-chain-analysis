---
id: offchainresolver-9d02913c-rotate-signer-before-migrating
format: 2
title: ENS off-chain resolver stops answering once its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d02913c7963ce018f07a4db605417a50775791a'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigners and switch the gateway to it before the signer's account takes real
  code.
evidence_level: source
checks:
- id: ens
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  line: 885
  has: Implements an ENS resolver that directs all queries to a CCIP read gateway.
  says: the source describes an ENS resolver that directs queries to a CCIP read gateway
  for:
  - what
- id: resolve-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  lines:
  - 932
  - 943
  has: revert OffchainLookup(
  says: resolve always reverts with OffchainLookup using the stored url and resolveWithProof as callback
  for:
  - evidence-1
  - what
- id: url
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  fn: url()(string)
  is: https://ens-gateway.kola.app/
  says: the stored gateway URL is https://ens-gateway.kola.app/
  for:
  - what
- id: recover-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  line: 835
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway answer is recovered with OpenZeppelin ECDSA over a hash bound to this address, expiry, request
    and result
  for:
  - evidence-1
  - what
- id: require-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  lines:
  - 948
  - 954
  has: 'require( signers[signer], "SignatureVerifier: Invalid sigature"); return result;'
  says: resolveWithProof requires the recovered signer to be in the stored signers mapping before returning
  for:
  - evidence-1
  - what
- id: verify-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  lines:
  - 833
  - 840
  has: function verify(bytes calldata request, bytes calldata response) internal view returns(address, bytes memory)
  says: SignatureVerifier.verify is an internal library function that decodes the response and recovers the signer
  for:
  - notes
- id: hash-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  lines:
  - 821
  - 823
  has: function makeSignatureHash(address target, uint64 expires, bytes memory request, bytes memory result) internal
    pure returns(bytes32)
  says: the signed hash binds this address, the expiry, the request and the result
  for:
  - notes
- id: expiry-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  lines:
  - 836
  - 838
  has: 'expires >= block.timestamp, "SignatureVerifier: Signature expired"'
  says: an answer past its expiry is refused
  for:
  - notes
- id: ecrecover-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  lines:
  - 727
  - 730
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: recovery calls ecrecover and treats a zero result as an invalid signature
  for:
  - justification
  - what
- id: zero-revert
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  line: 615
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid or zero recovery reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: add-src
  source: '0x9d02913c7963ce018f07a4db605417a50775791a'
  file: OffchainResolver.sol
  lines:
  - 919
  - 924
  has: function addSigners(address [] memory _signers) public onlyOwner {
  says: addSigners marks addresses as signers and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-owner
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  data: '0xe8906a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3'
  is: 0x
  says: a simulated addSigners call from the owner passes, so the owner can add a signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  data: '0xe8906a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same addSigners call from another account reverts with the owner check
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  fn: owner()(address)
  is: '0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3'
  says: the owner that can call addSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3'
  is: 53
  says: the owner account has sent 53 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-listed
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  fn: getSigners(address)(bool)
  args:
  - '0x38ae07883f02ac40461396b82c71b8b56524c56b'
  is: true
  says: 0x38ae07883f02ac40461396b82c71b8b56524c56b is in the stored signer set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-slot
  storage: '0x9d02913c7963ce018f07a4db605417a50775791a'
  slot: '0xff02d70cd6f48f73615054d02ce53e0712052602e89904f76d0fee68819c5a14'
  is: 1
  says: the signers mapping entry for the signer holds 1
  for:
  - evidence-3
- id: signer-code
  code: '0x38ae07883f02ac40461396b82c71b8b56524c56b'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x38ae07883f02ac40461396b82c71b8b56524c56b'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-3
- id: signer-added
  logs: '0x9d02913c7963ce018f07a4db605417a50775791a'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 17387043
  to: 17387043
  has: 38ae07883f02ac40461396b82c71b8b56524c56b
  says: the NewSigners event at deployment block 17,387,043 names 0x38ae07883f02ac40461396b82c71b8b56524c56b
  for:
  - evidence-3
- id: probe-valid
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000026f6b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffd7b76ec34431344e26953652f17fe8aa7797751d1accfe589fe031bb6817347875dbefc8a686f83a3b1fcf9bc29b1a0155bc022ddc53f1453ca67ab7e0aecd1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000'
  override:
    '0x9d02913c7963ce018f07a4db605417a50775791a':
      stateDiff:
        '0xd5b6a1feec16a650fb2837bc896cdaa87f6c080c0014994e5fa28c9437d772b7': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000026f6b000000000000000000000000000000000000000000000000000000000000'
  says: with a test key marked as a signer by state override, a signature from that key over the hash returns the
    result
  for:
  - evidence-1
  - what
- id: probe-foreign
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000026f6b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffd7b76ec34431344e26953652f17fe8aa7797751d1accfe589fe031bb6817347875dbefc8a686f83a3b1fcf9bc29b1a0155bc022ddc53f1453ca67ab7e0aecd1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SignatureVerifier: Invalid sigature'
  says: the same signature reverts because the recovered address is not in the signer set
  for:
  - evidence-1
  - what
- id: probe-zero
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000026f6b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a signature that recovers the zero address reverts with ECDSA: invalid signature'
  for:
  - what
- id: probe-lookup
  call: '0x9d02913c7963ce018f07a4db605417a50775791a'
  data: '0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x556f1830'
  says: resolve reverts with OffchainLookup for a lookup at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x9d02913c7963ce018f07a4db605417a50775791a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x9d02913c7963ce018f07a4db605417a50775791a'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: sel-resolvewithproof
  selector: '0x9d02913c7963ce018f07a4db605417a50775791a'
  fn: resolveWithProof(bytes,bytes)
  says: the runtime code dispatches the resolveWithProof(bytes,bytes) selector
  for:
  - notes
- id: sel-addsigners
  selector: '0x9d02913c7963ce018f07a4db605417a50775791a'
  fn: addSigners(address[])
  says: the runtime code dispatches the addSigners(address[]) selector
  for:
  - notes
- id: code-here
  code: '0x9d02913c7963ce018f07a4db605417a50775791a'
  is: contract
  bytes: 8492
  says: this address holds 8,492 bytes of contract code at the block
  for:
  - notes
- id: impl-slot
  storage: '0x9d02913c7963ce018f07a4db605417a50775791a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so this is not a proxy
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d02913c7963ce018f07a4db605417a50775791a'
  is: 0
  says: the resolver holds 0 ETH at the block
  for:
  - notes
- id: tx-deploy
  tx: '0xce3cf354d93eae180097d4897f1054e98ff8820ccc8f8797eb30b9c1edcd2764'
  ok: true
  says: the transaction that created this contract succeeded at this address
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
- who: r-9d02913c-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OffchainResolver 0x9d02913c: resolve (OffchainResolver.sol 932-943) reverts OffchainLookup with stored
    url and resolveWithProof callback; resolveWithProof (948-954) calls SignatureVerifier.verify (833-840), which
    decodes (result, expires, sig), hashes 0x1900, address(this), expires and both keccak hashes (821-823), recovers
    with OpenZeppelin 4.9 ECDSA.recover (empty result reverts) and requires signers[signer] (950-952); probes accept
    a valid signer signature and reject a foreign one. addSigners is onlyOwner and succeeds from owner 0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3
    (no code, nonce 53); another caller reverts. Deployment-added signer 0x38ae07883f02ac40461396b82c71b8b56524c56b
    is listed at the block and holds no code. No ERC-1271 selectors; no fixed gas; 0 ETH held. PQ-17 migration notice
    INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: resolve (OffchainResolver.sol 932-943) reverts OffchainLookup with the stored url and resolveWithProof callback; resolveWithProof (948-954) calls SignatureVerifier.verify (833-840), which decodes (result, expires, sig), hashes 0x1900, address(this), expires and both keccak hashes (821-823), recovers with OpenZeppelin 4.9 ECDSA.recover (empty result reverts) and requires signers[signer] (950-952); probes accept a valid signer signature and reject a foreign one. addSigners is onlyOwner and succeeds from owner 0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3 (no code, nonce 53), while another caller reverts; the deployment-added signer 0x38ae07883f02ac40461396b82c71b8b56524c56b is still listed and holds no code. No ERC-1271 selectors; no fixed gas; 0 ETH held. PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "4027b0402246f3ddd79dbb3074becd2509fe6f3622c59903b37ac1d9afc462db"
related: []
---

## What happens

This ENS off-chain resolver sends lookups to its gateway and accepts an answer only if a stored signer signed it with ECDSA. If a signer's account takes real code, its signatures stop recovering and answers are refused until the owner adds another signer key; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code) recovers the gateway's signature with ECDSA and reverts unless the recovered address is a stored signer.
- [addSigners](https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code) lets the owner add a new signer key; the owner is a key-held account with no code that has sent 53 transactions.
- The signer added at deployment, [0x38ae…c56b](https://etherscan.io/address/0x38ae07883f02ac40461396b82c71b8b56524c56b), is still listed at the block and has no code.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol, lines 932-943) always reverts with OffchainLookup carrying the stored url and resolveWithProof as callback. resolveWithProof (lines 948-954) calls SignatureVerifier.verify (lines 833-840), which decodes response as (result, expires, sig), hashes 0x1900, this address, expires and both hashes (lines 821-823), recovers the signer with OpenZeppelin 4.9 ECDSA.recover (line 835, ecrecover at line 727) and requires expires >= block.timestamp. resolveWithProof then requires signers[signer] (lines 950-952) and returns result. tryRecover turns a zero recovery into InvalidSignature (lines 727-730); recover reverts "ECDSA: invalid signature" (line 615). Under EIP-8151 ecrecover returns nothing for an account with real code, so that signer's answers fail; an EIP-7702 delegation still recovers. addSigners (lines 919-924) is onlyOwner and sets signers[address] = true; owner() is 0x4f05…b2a3 (no code, nonce 53), and a simulated addSigners call from it passes while another account's reverts Ownable. The signer 0x38ae…c56b added at deployment is set (mapping entry 1), has no code and nonce 0. Probes: a test key's signature returns the result when the key is set in the signers slot by state override and reverts SignatureVerifier: Invalid sigature without it; a zero signature reverts ECDSA: invalid signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the runtime code; resolveWithProof compares the ECDSA recovery with the signers mapping (lines 949-952).
- Ruled out: No fixed gas amount: ecrecover (line 727) has no gas cap, resolveWithProof is a view call off chain, and the dossier has no replay or 90-day call.
- Ruled out: No signature re-checked later: verify runs in the call returning the result (lines 948-954) and answers expire (lines 836-838); nothing stores them.
- Ruled out: No direct path: resolve only reverts OffchainLookup (lines 932-943); resolveWithProof is the only function returning a result and needs a stored signer.
- Ruled out: Not an unused implementation or proxy: no proxy or upgrade path; the deployment set the url and signer here, and resolve returns OffchainLookup with that url.
- Ruled out: The owner is live: 0x4f05…b2a3 has no code, nonce 53; its addSigners call passes and another account's reverts Ownable.
- Ruled out: The full signer set: deployment names 0x38ae…c56b; signers added later need logs past that block and do not change the verdict.
- Ruled out: No value at stake: the resolver holds 0 ETH and no priced tokens; the source has no payable or token-transfer function.
- Ruled out: Nothing fails with nobody migrating: the signer has no code at the block, so recovery still returns it under EIP-8151; only gas cost changes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
