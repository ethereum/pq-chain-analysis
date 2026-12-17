---
id: solanft1155-1e4cfd79-rotate-signer-before-migrating
format: 2
title: Minting stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and the owner can hand ownership over
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  name: SolaNFT1155
  code: verified
  code_url: https://etherscan.io/address/0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4#code
  copies: 3
  family: e1393cc7e0322fb11749d7c7e8b81dae
  upgradeable: 'no'
  admin: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move ownership with transferOwnership to an ECDSA key before the owner's account takes real code, or minting
  stops.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  file: contracts/SolaNFT1155.sol
  line: 904
  has: require(owner == ecrecover(
  says: verifySign requires the address recovered with ecrecover to equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  file: contracts/SolaNFT1155.sol
  lines:
  - 907
  - 911
  has: verifySign(uri, sign);
  says: mint checks the owner's signature of the URI before it mints
  for:
  - evidence-1
  - what
- id: whitelist
  source: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  file: contracts/SolaNFT1155.sol
  line: 880
  has: require(solarrWhitelist.isAccountWhitelisted(_accountAddress)
  says: the caller of mint must be on the whitelist
  for:
  - what
- id: rotate
  source: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  file: contracts/SolaNFT1155.sol
  lines:
  - 887
  - 889
  has: owner = newOwner;
  says: transferOwnership replaces the owner with a new non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  file: contracts/SolaNFT1155.sol
  line: 875
  has: require(owner == msg.sender
  says: transferOwnership is callable by the current owner
  for:
  - evidence-2
- id: owner
  call: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  fn: owner()(address)
  is: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  says: the owner whose signature mint asks for
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  is: delegation
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  says: the owner's account holds an EIP-7702 delegation, which still recovers
  for:
  - what
- id: ownernonce
  nonce: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  min: 97
  says: the owner account has sent transactions, so its key is live
  for:
  - justification
- id: wlowner
  call: '0x044febda75f2a87c735bfdbe22eef5ea14a49711'
  fn: isAccountWhitelisted(address)(bool)
  args:
  - '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  is: true
  says: the whitelist answers true for the owner, so the mint path is open
  for:
  - notes
- id: wlslot
  storage: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  slot: 11
  is: '0x000000000000000000000000044febda75f2a87c735bfdbe22eef5ea14a49711'
  says: the whitelist contract this token asks
  for:
  - notes
- id: nextid
  storage: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  slot: 12
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the next token id is 2
  for:
  - notes
- id: token1
  call: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  fn: getCreator(uint256)(address)
  args:
  - 1
  is: '0xf3dfb17fcaa59629df8bc08fbb992449fd45fa5c'
  says: token 1 exists, minted by 0xf3dfb17f
  for:
  - notes
- id: unsigned-mint
  call: '0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4'
  data: '0xc3c7945500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  reverts_with: Owner sign verification failed
  says: a mint by the whitelisted owner with a signature that is not the owner's reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1e4cfd79, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SolaNFT1155: mint needs the owner''s ECDSA signature of the token URI from a whitelisted caller,
    no ERC-1271; the owner (an EIP-7702 delegation, 97 transactions) can hand ownership on with transferOwnership.
    In use (token 1 minted). Migration notice, PQ-17, INFORMATIONAL. Refuter agreed. Correction by the reader after
    verify_card rejected it as unproven: added a check that a mint by the whitelisted owner with a signature that
    is not the owner''s reverts.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs ecrecover == stored owner (SolaNFT1155.sol:904, 907-911, no ERC-1271); transferOwnership (887-889) rotates it; owner whitelisted and a 7702 delegation at the block, path live"
  claims: "81341032ca26987582a04706eeafe28e233c4d51c2ae7ceefeabf61c10c00c34"
related: []
---

## What happens

SolaNFT1155 mints a new token when a whitelisted caller brings the owner's ECDSA signature of the token's URI. If the owner's account takes real code, that signature fails and minting stops; the EIP-7702 delegation the owner holds today keeps working.

## Evidence

- [verifySign](https://etherscan.io/address/0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4#code) requires the address recovered from the URI signature to equal the stored owner; mint calls it.
- [transferOwnership](https://etherscan.io/address/0x1e4cfd7967d9ea7b5f728bbeb4a469d8796355f4#code) lets the owner, 0x044e4f41…33c8, hand ownership to a new address.

## Reviewer notes

### Mechanism

mint (lines 907-915) is guarded by isAccountWhitelisted (line 880), which asks the whitelist contract 0x044febda…9711 about msg.sender, then calls verifySign (lines 902-905): it hashes this contract's address with the URI, adds a message prefix and requires ecrecover of (v, r, s) to equal the stored owner. Then _mint creates the next token id. transferOwnership (lines 887-892, onlyOwner at line 875) replaces owner with any non-zero address. The owner 0x044e4f41…33c8 holds an EIP-7702 delegation to 0x8332a5c2…77f0 and has sent 97 transactions, so its key is live and still recovers under EIP-8151. At the block the next token id is 2 (slot 12) and token 1 exists (creator 0xf3dfb17f…fa5c), so one token has been minted. The owner is whitelisted at the block, so the signed path is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: verifySign has none (line 904).
- Ruled out: a mint without the owner's signature: mint is the one external function that calls _mint, and _mintBatch is never called (lines 694-732, 850-927).
- Ruled out: a closed path: the whitelist contract has code and answers true for the owner at the block.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity and gets all remaining gas (line 904).
- Ruled out: unused code: this address has its own owner, whitelist and one minted token; two other copies of the code exist and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
