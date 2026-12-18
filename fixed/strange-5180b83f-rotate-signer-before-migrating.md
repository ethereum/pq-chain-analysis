---
id: strange-5180b83f-rotate-signer-before-migrating
format: 2
title: Strange Hands presale signer must rotate its key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signing stops if the signer's account takes real code; the owner can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  name: Strange
  code: verified
  code_url: https://etherscan.io/address/0x5180b83f2ff1ed7a78250edbe36864df630e0756#code
  copies: 1
  admin: '0x74ddf28e6cbd75757890487e4fab33eb249956e0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigner with another key before the owner moves its account to real code.
evidence_level: source
checks:
- id: presale
  source: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  file: contracts/Strange.sol
  lines:
  - 144
  - 147
  has: checkHash(_hash, _signature, _SIGNER)
  says: a presale mint requires checkHash against the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  file: contracts/Strange.sol
  line: 221
  has: return _hash.recover(signature) == _account;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  file: contracts/Strange.sol
  lines:
  - 228
  - 230
  has: function setSigner(address _address) external override onlyOwner
  says: only the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  slot: '0x18'
  is: '0x00000000000000000000000074ddf28e6cbd75757890487e4fab33eb249956e0'
  says: the stored signer slot holds the owner's address
  for:
  - justification
  - what
- id: owner
  call: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  fn: owner()(address)
  is: '0x74dDf28E6Cbd75757890487e4faB33Eb249956E0'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x74ddf28e6cbd75757890487e4fab33eb249956e0'
  min: 124
  says: the owner account has sent at least 124 transactions
  for:
  - action
  - what
- id: paused
  call: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  fn: paused()(bool)
  is: true
  says: the sale is paused
  for:
  - what
- id: ispresale
  call: '0x5180b83f2ff1ed7a78250edbe36864df630e0756'
  fn: isPresale()(bool)
  is: true
  says: the sale is in presale mode
  for:
  - what
- id: ownercode
  code: '0x74ddf28e6cbd75757890487e4fab33eb249956e0'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5180b83f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Strange Hands presale signer must rotate its key before taking real code. Presale mints need a signature
    from the stored signer key, which is the owner''s address. If that account takes real code, its signatures stop
    counting; an EIP-7702 delegation keeps working. The sale is paused and in presale mode; the owner can replace
    the key with setSigner. Call setSigner with another key before the owner moves its account to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

Presale mints need a signature from the stored signer key, which is the owner's address. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale is paused and in presale mode; the owner can replace the key with setSigner.

## Evidence

- [checkHash](https://etherscan.io/address/0x5180b83f2ff1ed7a78250edbe36864df630e0756#code) recovers the presale signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x5180b83f2ff1ed7a78250edbe36864df630e0756#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

presalePurchase (Strange.sol 139-147) calls checkHash(_hash, _signature, _SIGNER). checkHash (212-222) requires the hash to equal the keccak of this contract and msg.sender, then recovers the signature with ECDSA and compares it with _SIGNER (no ERC-1271 branch). _SIGNER is the last state variable (line 82); its slot 24 holds the owner's address, and the slots before it match the declared order (slot 18 PRICE, slot 23 payees length 4). setSigner (228-230) writes it, onlyOwner. The owner is an account with no code and a live nonce. At the block the contract is paused and isPresale is true; setPaused and setPresale (246-252) are onlyOwner, so the sale is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: checkHash has no code-size or ERC-1271 branch (lines 212-222).
- Ruled out: key-state: _SIGNER is set, and is an account with no code (nonce 124), not unset.
- Ruled out: setter: setSigner is onlyOwner and the owner is the live account above, not zero or dead.
- Ruled out: path-closed: paused and presale are both on, but the owner's setPaused and setPresale can change them; the card states the dormancy.
- Ruled out: direct-path: purchase (lines 117-137) mints without a signature once isPresale is false; the owner sets that. It does not replace the presale signature path while isPresale is true.
- Ruled out: breaks-by-itself: the recovery goes through the ECDSA library with no gas amount of its own; the dossier lists no fixed gas for this code.
- Ruled out: other path: executeMetaTransaction (NativeMetaTransaction.sol 34-68) recovers the user named in the call. It is a separate relay path of its own; I did not judge what a relayed call can do, and the card does not cover it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
