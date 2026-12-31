---
id: safe-f95334a8-owner-ecdsa-keys
format: 2
title: This 4-of-7 Safe pays out on any four forged ECDSA owner signatures
status: candidate
severity: MEDIUM
justification: Four forged owner keys move everything; the owners can fix it by swapping in post-quantum signers.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf95334a86d09a6eec74d69da344efaca424b13a9'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 67996039
  basis: held
activity: {}
impact: funds-loss
action: Swap owner keys with swapOwner for post-quantum signer contracts answering the legacy isValidSignature(bytes,bytes).
evidence_level: source
checks:
- id: singleton
  storage: '0xf95334a86d09a6eec74d69da344efaca424b13a9'
  slot: '0x0'
  is: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  says: the proxy runs the Safe 1.4.1 singleton
  for:
  - what
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction runs any call once the signatures pass
  for:
  - justification
  - what
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: a signature with v 27 or 28 is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be in the owner list; the owner's account is not asked
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner signs through ERC-1271 (v = 0)
  for:
  - action
  - justification
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 99
  - 109
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces one owner by another address, callable by the Safe itself
  for:
  - action
  - justification
- id: self
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: authorized functions are reached only through the Safe's own execTransaction
  for:
  - action
  - justification
- id: legacy
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  lines:
  - 5
  - 19
  has: function isValidSignature(bytes memory _data, bytes memory _signature) public view virtual returns (bytes4);
  says: the interface asked is the legacy isValidSignature(bytes,bytes), magic value 0x20c13b0b
  for:
  - action
- id: sel-legacy
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: '0x20c13b0b'
  says: the singleton's code holds the legacy magic value 0x20c13b0b
  for:
  - action
- id: sel-final
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is absent from the singleton, so an owner contract that answers only
    that one does not count
  for:
  - action
- id: threshold
  call: '0xf95334a86d09a6eec74d69da344efaca424b13a9'
  fn: getThreshold()(uint256)
  is: 4
  says: four owner signatures are needed
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0xf95334a86d09a6eec74d69da344efaca424b13a9'
  fn: getOwners()(address[])
  is:
  - '0xc9180ff81675b86a73a02e61233e6145658f4488'
  - '0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c'
  - '0x84fd60540cab330011812cb5e342a6db45095fa1'
  - '0x859003b39a165bb775b04657826c397ad84fe208'
  - '0xec224d0dc9d80c1f6d5a486efe2667f040834130'
  - '0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa'
  - '0x27619cacedcd18a08a1cdcb206a6f14196210fce'
  says: the Safe has seven owners
  for:
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf95334a86d09a6eec74d69da344efaca424b13a9'
  is: 10000000001000000000000
  says: the Safe holds 10,000 ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf95334a86d09a6eec74d69da344efaca424b13a9'
  is: 50000004010000
  says: the Safe holds about 50,000,004 USDT
  for:
  - what
- id: eoa-1
  code: '0xc9180ff81675b86a73a02e61233e6145658f4488'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-2
  code: '0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-3
  code: '0x84fd60540cab330011812cb5e342a6db45095fa1'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-4
  code: '0x859003b39a165bb775b04657826c397ad84fe208'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-5
  code: '0xec224d0dc9d80c1f6d5a486efe2667f040834130'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-6
  code: '0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: eoa-7
  code: '0x27619cacedcd18a08a1cdcb206a6f14196210fce'
  is: empty
  says: this owner is a plain key with no code
  for:
  - what
- id: sent-1
  nonce: '0xc9180ff81675b86a73a02e61233e6145658f4488'
  min: 54
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: sent-2
  nonce: '0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c'
  min: 55
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: sent-3
  nonce: '0x84fd60540cab330011812cb5e342a6db45095fa1'
  min: 19
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: sent-4
  nonce: '0x27619cacedcd18a08a1cdcb206a6f14196210fce'
  min: 5
  says: this owner has sent transactions, so its public key is on-chain
  for:
  - evidence-2
  - what
- id: shared-1
  call: "0xee136c0389733849dd710ac7104e92c6bf497574"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xee136c03 has the same seven owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xee136c0389733849dd710ac7104e92c6bf497574"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xee136c0389733849dd710ac7104e92c6bf497574"]
  is: 85000420000000
  at: 26738500
  says: "it holds 85,000,420 USDT"
  for: [what, notes]
- id: shared-2
  call: "0xd67f25ef2399a0c769b1a35634c5ce77166714db"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xd67f25ef has the same seven owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xd67f25ef2399a0c769b1a35634c5ce77166714db"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-2-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd67f25ef2399a0c769b1a35634c5ce77166714db"]
  is: 70000009020800
  at: 26738500
  says: "it holds 70,000,009 USDT"
  for: [what, notes]
- id: shared-3
  call: "0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xf016e1d4 has the same seven owners"
  for: [what, notes]
- id: shared-3-need
  call: "0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-3-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"]
  is: 153099600514039
  at: 26738500
  says: "it holds 153,099,601 USDT"
  for: [what, notes]
- id: shared-4
  call: "0x1f7370792a057227024e7a8cc15b40e3ed171ffc"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0x1f737079 has the same seven owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x1f7370792a057227024e7a8cc15b40e3ed171ffc"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-4-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1f7370792a057227024e7a8cc15b40e3ed171ffc"]
  is: 250000020020000
  at: 26738500
  says: "it holds 250,000,020 USDT"
  for: [what, notes]
- id: shared-5
  call: "0x76bf215ade956642b056b9043e014988941bbddd"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0x76bf215a has the same seven owners"
  for: [what, notes]
- id: shared-5-need
  call: "0x76bf215ade956642b056b9043e014988941bbddd"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-5-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x76bf215ade956642b056b9043e014988941bbddd"]
  is: 250000003020000
  at: 26738500
  says: "it holds 250,000,003 USDT"
  for: [what, notes]
- id: shared-6
  call: "0xc411ab12837f63935b71b6c6643d0f7000e55e4b"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xc411ab12 has the same seven owners"
  for: [what, notes]
- id: shared-6-need
  call: "0xc411ab12837f63935b71b6c6643d0f7000e55e4b"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-6-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc411ab12837f63935b71b6c6643d0f7000e55e4b"]
  is: 200000017599980
  at: 26738500
  says: "it holds 200,000,018 USDT"
  for: [what, notes]
- id: shared-7
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xe4e3eca6 has the same seven owners"
  for: [what, notes]
- id: shared-7-need
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-7-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe4e3eca65460c14a5245b09fee15a92ba09458b6"]
  is: 103147613989479
  at: 26738500
  says: "it holds 103,147,614 USDT"
  for: [what, notes]
- id: shared-8
  call: "0x469afe803c54a36674c55231489cf4b61da8c1bc"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0x469afe80 has the same seven owners"
  for: [what, notes]
- id: shared-8-need
  call: "0x469afe803c54a36674c55231489cf4b61da8c1bc"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-8-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x469afe803c54a36674c55231489cf4b61da8c1bc"]
  is: 101589302085471
  at: 26738500
  says: "it holds 101,589,302 USDT"
  for: [what, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-f95334a8, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-12): a 4-of-7 Safe 1.4.1 (10,000 ETH and about 50.0M USDT)
    whose seven owners are plain ECDSA keys, four exposed; no module or guard; checkNSignatures never asks the owner''s
    account; fix: swapOwner to post-quantum signer contracts answering the legacy isValidSignature(bytes,bytes).
    Two refuters agree; Claude read the sheet.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "aedc494f3e9c40dc4b7a87ca6fb74f5f45321837a14791868f537977f196e480"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate stays candidate (whose open); nine Safes share the same 7 owners and threshold 4; the others' USDT balances checked; group totals about $1.36B; all 49 checks ok (header lookup 403)."
  claims: "d88cfabe9f1df92897f87c5f3ec7b73f495263b3fb32ac8655fa4509e2a5bd7c"
related: [gnosissafe-ee136c03-owner-ecdsa-keys, safe-d67f25ef-safe-owner-keys, safe-f016e1d4-owner-ecdsa-keys, safe-1f737079-owner-ecdsa-keys, safe-76bf215a-owner-ecdsa-keys, safe-c411ab12-owner-ecdsa-keys, safe-e4e3eca6-owner-ecdsa-keys, safe-469afe80-owner-ecdsa-keys]
---

## What happens

This Safe holds about 10,000 ETH and 50 million USDT and runs any transaction that four of its seven owners sign with ECDSA. All are plain keys. Four forged keys move everything. The same four also open eight more Safes; together the nine hold about $1.36 billion.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) accepts an owner's ECDSA signature and never asks the owner's account.
- [The Safe](https://etherscan.io/address/0xf95334a86d09a6eec74d69da344efaca424b13a9) needs 4 of its 7 owners; four owners have sent transactions, so their public keys are on-chain.

## Reviewer notes

### Mechanism

The SafeProxy delegates to the Safe 1.4.1 singleton (slot 0). execTransaction hashes the Safe transaction, increments the nonce and calls checkSignatures, which needs threshold (4) signatures in checkNSignatures. For v = 27/28 (and v > 30, eth_sign) the signer is ecrecover's result; it only has to be in the owners list and in ascending order (line 331). v = 0 asks a contract owner through the legacy isValidSignature(bytes,bytes) (magic 0x20c13b0b; 0x1626ba7e is absent from the singleton); v = 1 accepts an approved hash or msg.sender == owner, both from the owner's own key. Nothing asks an EOA owner's account, so an owner that moves its account to post-quantum authorisation at the same address stays forgeable here. All seven owners have no code at the block; four have nonce >= 1 (54, 55, 19, 5), equal to the threshold. The fix is swapOwner (authorized: a self-call through execTransaction) to contract owners that check a post-quantum signature; changeMasterCopy alone leaves the ECDSA owners in place.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the Safe has a contract-owner path (v = 0), but none of the seven owners has code at the block, so all sign with ECDSA.
- Ruled out: key-state: all seven owners are EOAs with empty code; four have sent transactions (nonces 54, 55, 19, 5), enough for the threshold of 4 even ignoring signatures posted in Safe calldata; the other three (nonce 0) are presumed live.
- Ruled out: direct-path: no module is enabled (getModulesPaginated from the sentinel returns an empty list) and no guard is set (guard slot 0x4a20...34c8 is zero).
- Ruled out: unused-implementation / wrong-code: the address is an initialized proxy (threshold 4, seven owners, nonce 5) whose slot 0 holds the 1.4.1 singleton whose source is read here.
- Ruled out: EIP-8151: if an owner's address took real code its ECDSA signature would stop counting (an EIP-7702 delegation still recovers); the quantum-exposure rubric does not assume that change.
- Ruled out: whose: the Safe's ETH and USDT could be the owners' own or held for others; nothing on chain shows which.
- Shared keys: the same seven owners, four signatures each, run eight more Safes. By our price list at block 26,738,500: 0xee136c03 $104.8M, 0xd67f25ef $85.3M, 0xf016e1d4 $204.5M, 0x1f737079 $249.8M, 0x76bf215a $249.8M, 0xc411ab12 $199.8M, 0xe4e3eca6 $103.0M, 0x469afe80 $101.5M. With this one's $65.3M, $1,363.7M in all.

### History

- 2026-12-13: back to candidate: value.whose could not be established (task #2283).
- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: eight more Safes with the same owners named; one forgery takes all nine (#6610).

### Questions

- Whose money does this Safe hold? Its ETH and USDT could be its owners' own or held for others; no read shows which.
