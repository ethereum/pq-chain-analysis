---
id: contract-853f06bf-rotate-signer-before-migrating
format: 2
title: The owner's signatures stop counting once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signature checks accept only the owner's ECDSA key; if that account takes real code they fail until
  ownership moves.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  code: bytecode
  code_url: https://etherscan.io/address/0x853f06bf22c7e337534c0ce347406eeabda897b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Hand ownership to a key whose account has not taken real code before the current owner migrates.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: isValidSignature(bytes32,bytes)
  says: the running code has the ERC-1271 signature check entry
  for:
  - evidence-1
  - what
- id: ecdsa-fail
  call: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x79c7bb1da2db69a0d5036e09f03e96dcab6cacd1ca6a25fd4ab5af949a874510'
  - '0x2e4bfac40be8551a16794d2bb1f10b34213c23dfdc584c38d157b1343aca047b04d6e6831e9e27cddac7b28dec9d00e80dad14ed32fc215a15d6658495633ae71b'
  is: '0xffffffff'
  says: a valid signature from another key is answered no
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-match
  call: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x79c7bb1da2db69a0d5036e09f03e96dcab6cacd1ca6a25fd4ab5af949a874510'
  - '0x2e4bfac40be8551a16794d2bb1f10b34213c23dfdc584c38d157b1343aca047b04d6e6831e9e27cddac7b28dec9d00e80dad14ed32fc215a15d6658495633ae71b'
  is: '0x1626ba7e'
  override:
    '0x853f06bf22c7e337534c0ce347406eeabda897b8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with the owner slot set to that key the same signature is answered yes
  for:
  - evidence-1
  - justification
  - what
- id: owner-slot
  storage: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000002c6abd397bb7400d0a25f951b69202ed47aaa18b'
  says: the owner key lives in storage slot 0
  for:
  - evidence-1
  - what
- id: owner-call
  call: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: owner()(address)
  is: '0x2c6aBD397bB7400d0A25f951b69202Ed47aAa18b'
  says: owner() is the current key
  for:
  - evidence-3
- id: owner-code
  code: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
  is: empty
  says: the owner account has no code, so its signatures recover today
  for:
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
  is: 76
  says: the owner is a live account that has sent transactions
  for:
  - evidence-3
- id: transfer-ok
  call: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: transferOwnership(address)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  from: '0x2c6aBD397bB7400d0A25f951b69202Ed47aAa18b'
  is: []
  says: the owner can start a handover with transferOwnership
  for:
  - action
  - what
- id: transfer-gate
  call: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: transferOwnership(address)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: '0x30cd7471'
  says: 'another account cannot start a handover: NotOwner'
  for:
  - notes
- id: accept-gate
  call: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: acceptOwnership()()
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: '0x1853971c'
  says: acceptOwnership is refused unless the caller is the pending owner
  for:
  - notes
- id: accept-ok
  call: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  fn: acceptOwnership()()
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: []
  override:
    '0x853f06bf22c7e337534c0ce347406eeabda897b8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with the pending owner set to that key, acceptOwnership runs
  for:
  - action
- id: tx-transfer
  tx: '0xbaccc3970f12d8fc225f6b26a18ebcb44e3bbc297e9334ff553de5809e950023'
  to: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  ok: true
  says: the first owner started the handover in a real transaction
  for:
  - evidence-2
- id: tx-accept
  tx: '0x71cedff6c91166197bc2e01990c7d25f4058b85866143fbb3b8a714c58fdb9be'
  to: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  ok: true
  says: the new key accepted ownership in a real transaction
  for:
  - action
  - evidence-2
  - justification
- id: pending-slot
  storage: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0
  says: no handover is in progress at the block
  for:
  - notes
- id: gas
  bytecode: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  has: 6020604051602081039080840390855afa
  says: the recovery is the precompile called with all gas, not a fixed amount
  for:
  - notes
- id: no-proxy
  storage: '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no upgrade replaces the code
  for:
  - notes
- id: holds
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x853f06bf22c7e337534c0ce347406eeabda897b8'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-853f06bf, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0x853f06bf (unverified 13,030 bytes, an ERC-1271 wallet): its only recovery is isValidSignature,
    which calls the precompile with all gas and compares the recovered address with storage slot 0, the owner (0x2c6a...,
    a code-less account with nonce 76); transferOwnership is owner-only and acceptOwnership pending-owner-only,
    and the key was already handed over for real in 2026, so the setter is live. Kept PQ-17, INFORMATIONAL, impact
    liveness, bytecode: if the owner''s account takes real code, every signature check answers no until ownership
    moves, and there is no direct call that does what the owner''s signature does. Fix: transferOwnership to a replacement
    key before the owner''s account takes real code. Open question: which flow asks this contract for a signature
    check; the card stays a candidate. The refuter agreed and showed the handover transactions.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the single ERC-1271 entry, a signature by another key answered 0xffffffff and the same signature answered with the magic value once slot 0 holds its key, the owner and pending-owner reads, the setter accepted for the owner and refused for strangers, the two real handover transactions and their logs, the all-gas precompile call and the empty EIP-1967 slot. PQ-17 INFORMATIONAL follows: a stored owner key with a live setter whose migration stops signature checks."
  claims: "de2ac4c4db0f60a92c26d507e655f200cbe995d8596dd33d6a8779851a0df76d"
related: []
---

## What happens

The contract confirms a message only on its owner's ECDSA signature: it recovers the signer and accepts only the owner. If that account takes real code, every such check turns to no until ownership moves to another key; an EIP-7702 delegation still works. The owner can still call the contract.

## Evidence

- [The contract](https://etherscan.io/address/0x853f06bf22c7e337534c0ce347406eeabda897b8#code) recovers the signer with ECDSA and answers yes only when it is the owner in storage.
- [acceptOwnership](https://etherscan.io/tx/0x71cedff6c91166197bc2e01990c7d25f4058b85866143fbb3b8a714c58fdb9be) moved ownership to the current key, so the key can be replaced.
- [The owner](https://etherscan.io/address/0x2c6aBD397bB7400d0A25f951b69202Ed47aAa18b) has no code at the block and has sent 76 transactions, so its signatures count today.

## Reviewer notes

### Mechanism

isValidSignature (selector 0x1626ba7e) enters at 0x02c1 and jumps to 0x0ae5: it requires a 65-byte signature, moves v into 27 or 28, requires s in the lower half, calls ecrecover with all gas, and compares the recovered address with storage slot 0; it returns the ERC-1271 magic value 0x1626ba7e on a match and 0xffffffff otherwise. Slot 0 is owner(); slot 1 is pendingOwner(). transferOwnership(address) is owner-only (error 0x30cd7471) and writes pendingOwner; acceptOwnership() is pendingOwner-only (error 0x1853971c) and writes owner. At the block owner() is 0x2c6aBD...a18b with no code and nonce 76, pendingOwner() is zero, and the handover was used once: the deployer 0x63fD...4ef2, the first owner, started it in block 25,739,460 and 0x2c6aBD...a18b accepted it in block 25,739,627. The code makes one call to the precompile and no delegate-call; the oracle, caller and swap-router whitelists are set by the owner and read by getters; no other path compares a recovered address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback for an owner whose account has real code: the contract recovers the owner's signature itself and never asks the owner, so this one recovery, compared with slot 0, is the whole check.
- Ruled out: the owner unset or already an account with real code: owner() is 0x2c6aBD...a18b, its code is empty and its nonce is 76 at the block.
- Ruled out: the key closed for good: transferOwnership and acceptOwnership are live and were used in blocks 25,739,460 and 25,739,627, and the current owner can start another handover (transferOwnership from it does not revert).
- Ruled out: PQ-19 instead of PQ-17: the contract has no direct call that does what the owner's signature does; its owner-only calls move funds and set whitelists, and none of them answers a signature check for a third party.
- Ruled out: a fixed gas amount on the recovery: the precompile is called with GAS (6020604051602081039080840390855afa), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: another party's signature checked later on chain: the contract's own functions never verify a signature; the check is a view function that others ask, so no voucher is re-checked here (not PQ-15).
- Ruled out: an upgrade that could replace the code: the EIP-1967 implementation slot is empty and the address runs its own code.
- Ruled out: a replay: the dossier's record lists none for this code, so none is cited.
- Ruled out: funds at stake: the address holds no ETH at the block (getEthBalance is 0) and the tool prices nothing it holds, so the notice is about the signature check, not about money in it.

### Questions

- Which contract or flow asks this contract for a signature check, and what does the owner's signature authorise there?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
