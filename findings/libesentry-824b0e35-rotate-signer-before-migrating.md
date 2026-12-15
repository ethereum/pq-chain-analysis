---
id: libesentry-824b0e35-rotate-signer-before-migrating
format: 2
title: Tournament entries stop if the owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  name: LibesEntry
  code: verified
  code_url: https://etherscan.io/address/0x824b0e35a89039d1d6ac83fe56529695c2f4388b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  file: contracts/LibesEntry.sol
  line: 78
  has: require(messageHash.recover(signature) == owner(), "INVALID SIGNATURE");
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: useentry
  source: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  file: contracts/LibesEntry.sol
  lines:
  - 105
  - 111
  has: verifySignature(nonce, _tournamentId, signature)
  says: libesEntry needs the owner's signature
  for:
  - what
- id: usecancel
  source: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  file: contracts/LibesEntry.sol
  lines:
  - 151
  - 152
  has: verifySignature(nonce, _entryId, signature)
  says: cancel needs the owner's signature
  for:
  - what
- id: ecrecover
  source: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  file: contracts/libraries/ECDSA.sol
  line: 42
  has: return ecrecover(hash, v, r, s);
  says: the library recovers with plain ecrecover, no ERC-1271
  for:
  - what
- id: rotate
  source: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  file: contracts/libraries/Ownable.sol
  lines:
  - 69
  - 72
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - evidence-1
  - justification
- id: rotatecall
  call: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: ''
  says: a transferOwnership call from the owner succeeds at the block
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  fn: owner()(address)
  is: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  says: the owner whose signature is checked
  for:
  - action
- id: ownercode
  code: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: 144
  says: the owner key has sent 144 transactions
  for:
  - notes
- id: nftaddr
  call: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  fn: NFTEntryAddress()(address)
  is: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  says: the NFT contract this one locks and unlocks tokens in
  for:
  - what
- id: nftname
  call: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  fn: name()(string)
  is: Libes Entry NFT
  says: the NFT contract's name
  for:
  - evidence-2
- id: nftentry
  call: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  fn: entryAddress()(address)
  is: '0x5a39b1c4b65cce386355af2307c1b7a018a5534c'
  says: the NFT contract trusts another entry contract
  for:
  - evidence-2
- id: lockrev
  call: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  fn: lockToken(uint256[])()
  args:
  - - 1
  from: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  reverts_with: YOU NOT ALLOWED TO LOCK TOKEN
  says: a lock call from this contract reverts, so libesEntry reverts
  for:
  - evidence-2
  - what
- id: unlockrev
  call: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  fn: unlockToken(uint256[])()
  args:
  - - 1
  from: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  reverts_with: YOU NOT ALLOWED TO LOCK TOKEN
  says: an unlock call from this contract reverts, so cancel reverts
  for:
  - evidence-2
  - what
- id: setnft
  call: '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  fn: setNFTEntryAddress(address)()
  args:
  - '0x69bcb93d13d1063335269e8602b009485abd3e87'
  from: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: ''
  says: the owner can still set the NFT contract
  for:
  - notes
- id: reopen
  call: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  fn: setEntryAddress(address)()
  args:
  - '0x824b0e35a89039d1d6ac83fe56529695c2f4388b'
  from: '0x1b660061a43c255c2f7397cca2af069967acf969'
  is: ''
  says: the NFT contract's owner can point it back at this contract
  for:
  - notes
- id: nftowner
  call: '0x69bcb93d13d1063335269e8602b009485abd3e87'
  fn: owner()(address)
  is: '0x1b660061a43c255c2f7397cca2af069967acf969'
  says: the NFT contract's owner
  for:
  - notes
- id: nftownercode
  code: '0x1b660061a43c255c2f7397cca2af069967acf969'
  is: empty
  says: the NFT contract's owner has no code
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
- who: r-824b0e35, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Libes Entry''s enter and cancel need a signature recovering
    to owner() (line 78), plain ecrecover, no ERC-1271; the owner (keyless, 144 txs) can transferOwnership (passes
    at the block). Dormant, not closed: the NFT trusts another entry contract, but either owner can point it back.
    endTournament unlocks entries without a signature. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "e71d7cc086a9b49a087d442a715973f6287960e8574cf7f1ad7ac9664b6fd382"
related: []
---

## What happens

Entering NFTs into a tournament and cancelling an entry each need an ECDSA signature from this contract's owner. If the owner's account takes real code, both stop; an EIP-7702 delegation keeps working. Both are dormant now: the NFT contract refuses this contract's lock calls.

## Evidence

- The [verified source](https://etherscan.io/address/0x824b0e35a89039d1d6ac83fe56529695c2f4388b#code) requires the recovered signer to equal owner(); transferOwnership hands that role over.
- [Libes Entry NFT](https://etherscan.io/address/0x69bcb93d13d1063335269e8602b009485abd3e87) trusts another entry contract and refuses lock and unlock calls from this one.

## Reviewer notes

### Mechanism

The modifier verifySignature (LibesEntry.sol lines 63-82) hashes msg.sender, a nonce and a tournament or entry id, applies the Ethereum signed-message prefix, recovers the signer with the bundled ECDSA library (plain ecrecover, line 42, all gas forwarded) and requires it to equal owner(). libesEntry (line 111) and cancel (line 152) use it; both then call the NFT contract set in NFTEntryAddress (lockToken line 127, unlockToken line 160). owner() is the Ownable slot, an account without code at the block (nonce 144); transferOwnership (Ownable.sol lines 69-72) replaces it, and an eth_call of it from the owner at the block succeeds. At the block NFTEntryAddress is the Libes Entry NFT contract, whose entryAddress is another contract, so lockToken and unlockToken revert when called from this address: the signed path is dormant. It can reopen: this owner can call setNFTEntryAddress (lines 85-88, eth_call succeeds), and the NFT contract's owner, an account without code, can call setEntryAddress back to this address (eth_call succeeds).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code check for the signer: the ECDSA library only calls ecrecover (line 42) and the modifier compares with owner() (line 78).
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas forwarded (ECDSA.sol line 42).
- Ruled out: a direct path for users: libesEntry and cancel both carry the modifier; only the owner's endTournament (lines 170-184) unlocks entries without a signature.
- Ruled out: closed for good: the owner of this contract and the NFT contract's owner are both accounts without code and their setters succeed in eth_call at the block, so the path can reopen.
- Ruled out: a rated issue: nothing here fails under the change unless the owner's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
