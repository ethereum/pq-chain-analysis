---
id: contract-8a9b2d53-rotate-signer-before-migrating
format: 2
title: Bag signing keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A bag's key that moves to real code stops counting; until then its current key can still replace
  itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  code: bytecode
  code_url: https://etherscan.io/address/0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Bag owner: change the bag''s key with the key-change call, which its current key must sign, before that
  key''s account takes real code.'
evidence_level: bytecode
checks:
- id: key0
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  is: '0x973002f47904514f1F4062577bE8eca053d082bc'
  says: bag 0 has a stored key, shown only to the bag's owner
  for:
  - what
- id: key1
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 1
  from: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  is: '0xb7f63baa9Bd9d54D4E67cF4DD7289b6800E38100'
  says: the key stored for bag 1 is 0xb7f6...8100
  for:
  - evidence-1
  - what
- id: ownerof8
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  fn: ownerOf(uint256)(address)
  args:
  - 8
  is: '0x05cBF27998ECb86C5A88C87eD514749b07c6Ec7E'
  says: bag 8 belongs to an address other than the contract owner
  for:
  - what
- id: bag8
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  data: '0x34b250290000000000000000000000000000000000000000000000000000000000000008'
  from: '0x05cBF27998ECb86C5A88C87eD514749b07c6Ec7E'
  is: '0x0000000000000000000000000000000000000000000000000000e2175ea50c00000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: bag 8 holds about 0.00025 ETH of its owner's deposit and lists a USDC entry
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  is: 262160000000000
  says: the contract holds 0.00026216 ETH
  for:
  - notes
- id: keyeoa
  code: '0x973002f47904514f1f4062577be8eca053d082bc'
  is: empty
  says: bag 0's key is an account without code at the block
  for:
  - action
  - justification
  - what
- id: nosig1271
  selector: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer's code through ERC-1271
  for:
  - justification
  - what
- id: nolegacy1271
  selector: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy form
  for:
  - justification
  - what
- id: nonowner
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  data: '0xd679d8840000000000000000000000000000000000000000000000000000000000000000372e63548c7ee8cd667348990ed7314b6e296efee5c362d99c44accc97260bef00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e8ae00268beb1a939b1d17b954709167d6aa20a6fccf5a7f26c0229c5e3ab0d948767e4a6df6c669e1baa7271eaae866b2c2bd36619a9d11e78fa0c9e404d2751b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x30cd7471'
  says: a withdrawal call from an address that does not own the bag is refused
  for:
  - what
- id: wdshort
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  data: '0xd679d8840000000000000000000000000000000000000000000000000000000000000000372e63548c7ee8cd667348990ed7314b6e296efee5c362d99c44accc97260bef00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040e8ae00268beb1a939b1d17b954709167d6aa20a6fccf5a7f26c0229c5e3ab0d948767e4a6df6c669e1baa7271eaae866b2c2bd36619a9d11e78fa0c9e404d275'
  from: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  reverts_with: 'ECDSA: invalid signature length'
  says: for the owner with the right digest, a malformed signature is rejected by the ECDSA check
  for:
  - what
- id: wdsig
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  data: '0xd679d8840000000000000000000000000000000000000000000000000000000000000000372e63548c7ee8cd667348990ed7314b6e296efee5c362d99c44accc97260bef00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e8ae00268beb1a939b1d17b954709167d6aa20a6fccf5a7f26c0229c5e3ab0d948767e4a6df6c669e1baa7271eaae866b2c2bd36619a9d11e78fa0c9e404d2751b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  reverts_with: '0x8baa579f'
  says: for the owner with the right digest, a well-formed signature from another key is rejected at the signer
    check
  for:
  - evidence-2
  - what
- id: rotate
  call: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  data: '0xde037a130000000000000000000000000000000000000000000000000000000000000000b569a23d00448598bc796c66b66a35f2efac75f57780a1ee2870b1f8e40fa4320000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411f25de56ca8db485b4a049725e46bff9c65b3cae234d5abfef1bac51658b002750984aa9c021db8deb6b61eec88c0ec5b524e1549f3f70235f5e6dc992bc8e5c1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  reverts_with: '0x8baa579f'
  says: 'the key-change call applies the same signer check: another key''s signature is rejected'
  for:
  - action
  - justification
- id: wdtx
  tx: '0x7fedeb97536405b2f72d0a8ada1c8821c1756e737e1b995ad54ee4a1a9841291'
  to: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  ok: true
  says: a withdrawal from bag 1 by its owner, carrying a 65-byte signature, succeeded
  for:
  - evidence-1
  - what
- id: wd
  bytecode: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  has: 63d679d884
  says: the withdraw-ETH function (selector 0xd679d884) is in the code
  for:
  - what
- id: rotsel
  bytecode: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  has: 63de037a13
  says: the key-change function (selector 0xde037a13) is in the code
  for:
  - action
  - justification
- id: payout
  bytecode: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  has: 516001600160a01b0386169187156108fc02918891818181858888f1
  says: 'the ETH withdrawal pays the recipient the caller names by the 2,300-gas transfer pattern'
  for:
  - what
- id: keyslot
  storage: '0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7'
  slot: '0xb705463cf5f7356780ee6e96132d37412c1b5816a4d207b8dcd42c349767458'
  is: '0x00000000000000000000000013708aff4bb89273dcca1ac3b8723e1c96e0dc70'
  says: 'bag 8''s signing key is 0x1370…dc70; across the three owners'' bags no key is shared between owners'
  for:
  - what
- id: mint-key
  tx: '0x3bc541179b8fbd68a3bacb6004a210ad146e6aea85bc42f1b999b52810f0bdb9'
  ok: true
  says: 'bag 8''s mint was sent by its owner 0x05cb…ec7e, whose calldata names 0x1370…dc70, the key the bag
    still stores'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8a9b2d53, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: 10 of 12 bags, with all the token holdings, belong to the contract owner (0xA7a4...);
    users'' bags 8 and 9 hold the ETH; should be mixed, not users; action: empty; a migration notice must say what
    to do first: the bag owner replaces the key (needs the owner''s call and a signature from the current key) before
    its account takes real code; what-1: bags 3 and 7 share one key, so ''its own signing key'' is not true of every
    bag; facts: name() on chain is ''bvgs.io''; the card says unnamed; dormancy (the card was edited after this
    answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: bvgs.io bag-NFT escrow (unverified, 16,882 bytes; 12 bags, each an ERC-721 with a stored key; holds
    about 0.00026 ETH in bags 8 and 9 and some tokens): withdrawing a bag''s ETH (0xd679d884) needs the bag owner''s
    call and an ECDSA signature recovering to the bag''s key; the key-change call (0xde037a13) applies the same
    check, so a key whose account takes real code can neither withdraw nor be replaced: INFORMATIONAL PQ-17 notice,
    impact funds-locked, candidate (unverified). Same code family as df011f5c, removed in this batch for holding
    nothing. Refuter disagreed on five points, corrected by the reader: (1) whose ''users'' was backed only by bag
    8''s owner: the contract owner holds 10 of 12 bags and the ETH sits in bags owned by others, so I set whose
    to null rather than mixed (no check shows more); (2) action was empty: now addressed to the bag owner (change
    the key with the key-change call, which the current key must sign, before its account takes real code), backed
    by the selector, the same-signer-check call and the key-has-no-code check; (3) ''each with its own signing key''
    was false (bags 3 and 7 share one key): now ''a stored signing key''; (4) on-chain name() ''bvgs.io'' is the
    collection name, not a contract name, so the card stays unnamed; (5) dormancy not stated: header shows 0 transactions
    in 90 days; the last signed withdrawal is January 2025 (cited in the evidence).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bag''s holder submits the withdrawal or key change after calling the bag key''s account first, whose code vouches for the signature it made; the key is replaceable before or after the migration by the signed rotation, and the payout goes to a recipient the holder names, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the new keyslot check and the Mechanism read against the whose-key question. The structural settlement holds: across the twelve minted bags' three owners no key is shared between owners (keyslot pins bag 8's key; bags 3 and 7 share one key within the single holder 0xa7a4...), so the keys are the owners' own and the owner arranges the vouch. Who submits: the bag owner (a non-owner's withdrawal reverts 0x30cd7471; the owner-submitted withdrawal wdtx succeeded). The withdrawal and key change run one signed check that rejects another key's signature (wdsig, rotate), so the key is replaceable by the owner-called, current-key-signed rotation. Nothing else locks: the ETH payout goes to a recipient the caller names (payout)."
  claims: "3f02721360b204aff181c41e9e88814cf1cae4effe7e2c9fc8bf9cbf09733a12"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint-key check verifies exactly: tx 0x3bc54117\u2026 was sent by bag 8's owner 0x05cb\u2026ec7e and its calldata names 0x1370\u2026dc70, the key bag 8 still stores (keyslot ok), and the receipt mints tokenId 8 on this contract \u2014 the keys are the owners' own, so each loser can vouch or rotate, and the fixed/ move stands on top of the passing signed-path checks (wdsig, rotate, wdtx)."
  claims: "65d24cf5f1ac46c7d0c74e8c528a2f14c5167c165472f47dae70f34026a7e5c8"
related: []
---

## What happens

The contract keeps ETH and tokens in numbered bags, each with an owner and a stored signing key. Withdrawing a bag's ETH takes the owner's call and an ECDSA signature from that key. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [A withdrawal from bag 1](https://etherscan.io/tx/0x7fedeb97536405b2f72d0a8ada1c8821c1756e737e1b995ad54ee4a1a9841291) succeeded in January 2025; the key stored for bag 1 is 0xb7f6...8100.
- [The bytecode](https://etherscan.io/address/0x8a9b2d5343b714cfec8ae024b2c261fd81f1b4f7#code) rejects a withdrawal whose digest is right but whose signer is another key.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly and a decompiler. Each bag (ERC-721 id) has a struct: a counter (slot 0) and a key address (slot 1). Withdraw-ETH (0xd679d884) and the key change (0xde037a13) call the same check: caller must own the bag; the digest must equal the EIP-191 hash of keccak(key, this contract, id, counter, operation, extra data); ECDSA recovers the signer; it must equal the stored key (else 0x8baa579f); the counter then rises. Operation 0 writes a new key into slot 1. Other writes to slot 1 only happen at mint. The ETH withdrawal pays the recipient the caller names by the 2,300-gas transfer pattern. The twelve minted bags have three owners; every bag's key is distinct or shared only within one owner's bags (the holder 0xa7a4…ed64 reuses one key on its own bags 3 and 7), and no key is shared across owners, so the keys are the owners' own. No owner function touches a bag; the contract owner can only hand over or renounce ownership and set metadata URIs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for keys with code: the selectors 0x1626ba7e and 0x20c13b0b are absent, so a key with real code cannot sign.
- Ruled out: A direct-call alternative: the bag owner's call is also required, and no function lets the owner act without the key's signature; burning or moving the NFT does not release the bag's ETH. Read from disassembly: the only value-carrying CALL sits after the signature check.
- Ruled out: An administrator override: the contract owner (a delegated EIP-7702 account) has only ownership and metadata functions; the code is not upgradeable.
- Ruled out: A fault that fails with nobody migrating (fixed gas): the only call to the ecrecover precompile forwards all gas (the GAS opcode before the STATICCALL).
- Ruled out: Whether the key is a service's or the owner's own: each bag's mint transaction was sent by the bag's owner with the key in its calldata (bag 8's tx is a check), so the keys are the owners' own; the mint-key check and the Mechanism read carry it.

### Questions

- The key change (operation 0) is read from the bytecode; no on-chain key change was found, so a success of the rotation path is not shown by a real transaction.
- Who holds each bag's key: settled by the mint transactions — each bag's owner sent its mint with the key in the calldata.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: reworked for the second reader's question: bag 8's mint transaction (its owner's, with the key in the calldata) settles whose the keys are; the open question is answered and the move stands.
