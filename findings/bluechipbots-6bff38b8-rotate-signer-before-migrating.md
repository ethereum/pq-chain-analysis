---
id: bluechipbots-6bff38b8-rotate-signer-before-migrating
format: 2
title: BlueChipBots presale signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the presale signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  name: BlueChipBots
  code: verified
  code_url: https://etherscan.io/address/0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623#code
  copies: 2
  family: 7df2a9b6a3df977926f736887cb71944
  upgradeable: 'no'
  admin: '0xb8c4b842c122be6dae95d25bee048d94812855aa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before that signer's account takes real code; an
  EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: presale-check
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: BlueChipBots.sol
  lines:
  - 296
  - 304
  has: presaleSignerAddress == messageHash.toEthSignedMessageHash().recover(signature)
  says: the presale check compares the ECDSA-recovered signer with the stored presale signer
  for:
  - evidence-1
  - what
- id: presale-call
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: BlueChipBots.sol
  lines:
  - 340
  - 343
  has: verifySignerAddress(messageHash, signature)
  says: presaleMint requires verifySignerAddress to pass before minting
  for:
  - evidence-1
  - what
- id: mint
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: BlueChipBots.sol
  line: 345
  has: _safeMint(msg.sender, numTokens);
  says: presaleMint mints the requested tokens to the caller
  for:
  - what
- id: setter
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: BlueChipBots.sol
  lines:
  - 285
  - 291
  has: function setPresaleSignerAddress(address _presaleSignerAddress) external onlyOwner
  says: setPresaleSignerAddress is onlyOwner and writes the stored presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  call: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  fn: setPresaleSignerAddress(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to setPresaleSignerAddress reverts as not the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state-toggle
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: BlueChipBots.sol
  lines:
  - 247
  - 253
  has: function setPresaleState(bool _saleActiveState) external onlyOwner
  says: only the owner can change isPresaleActive through setPresaleState
  for:
  - evidence-3
  - what
- id: signer-slot
  storage: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  slot: '0x0d'
  is: '0x000000000000000000000000e3eade2a47b37a202764de6301c920904c35144b'
  says: storage slot 13 holds the presale signer 0xe3eade2a47b37a202764de6301c920904c35144b at the block
  for:
  - what
- id: signer-code
  code: '0xe3eade2a47b37a202764de6301c920904c35144b'
  is: empty
  says: the presale signer account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xe3eade2a47b37a202764de6301c920904c35144b'
  is: 0
  says: the presale signer account has sent no transaction at the block
  for:
  - what
- id: owner-call
  call: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  fn: owner()(address)
  is: '0xb8c4b842c122be6dae95d25bee048d94812855aa'
  says: the owner is 0xb8c4b842c122be6dae95d25bee048d94812855aa at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xb8c4b842c122be6dae95d25bee048d94812855aa'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0xb8c4b842c122be6dae95d25bee048d94812855aa'
  is: 14
  says: the owner account has sent 14 transactions
  for:
  - evidence-2
  - evidence-3
  - what
- id: presale-off
  call: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is not active at the block
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply is 0 at the block
  for:
  - evidence-3
  - justification
  - what
- id: start-id
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: BlueChipBots.sol
  lines:
  - 84
  - 86
  has: function _startTokenId() internal view virtual override returns (uint256) { return 1; }
  says: token ids start at 1
  for:
  - evidence-3
  - what
- id: index-slot
  storage: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  slot: '0x00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the token id counter is 1 at the block, its value before any mint
  for:
  - evidence-3
  - what
- id: ecdsa-op
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recover calls the ecrecover precompile for the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0))
  says: a recovery that returns no address is an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA recover reverts with invalid signature on that error
  for:
  - justification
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
- who: r-6bff38b8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: BlueChipBots.presaleMint (lines 309-350) requires verifySignerAddress (296-304),
    which compares the ECDSA recovery with presaleSignerAddress stored at slot 13 (0xe3eade2a47b37a202764de6301c920904c35144b
    at the block); setPresaleSignerAddress (285-291) is onlyOwner and the owner 0xb8c4b842c122be6dae95d25bee048d94812855aa
    is a live EOA with no code. The presale is not active at the block and no token is minted; the owner can enable
    it with setPresaleState. Nothing breaks unless the signer''s account takes real code; an EIP-7702 delegation
    keeps working. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: presaleMint requires verifySignerAddress (BlueChipBots.sol:340-343) comparing ecrecover to stored presaleSignerAddress (slot 13, 0xe3ea...144b); setPresaleSignerAddress is onlyOwner (285-291); owner 0xb8c4...55aa is a live EOA (nonce 14, no code); presale off, totalSupply 0 \u2014 path dormant, not closed."
  claims: "7931e3651e3c6a60b756434ec6d239eb82040925dfe69639e654a841d2b4cde5"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: presaleMint requires verifySignerAddress (BlueChipBots.sol:340-343) comparing ecrecover to stored presaleSignerAddress (slot 13, 0xe3ea...144b); setPresaleSignerAddress is onlyOwner (285-291); owner 0xb8c4...55aa is a live EOA (nonce 14, no code); presale off, totalSupply 0 \u2014 path dormant, not closed."
  claims: "7931e3651e3c6a60b756434ec6d239eb82040925dfe69639e654a841d2b4cde5"
related: []
---

## What happens

The collection's presale checks ECDSA signatures against a stored signer the owner can replace. The presale is not active at the block and no token is minted; the owner can enable it. If the signer's account takes real code, presale mints fail until the owner replaces it; EIP-7702 delegations work.

## Evidence

- [BlueChipBots](https://etherscan.io/address/0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623#code) checks every presale mint by recovering the signer with ECDSA and comparing it with the stored presale signer.
- The [setter](https://etherscan.io/address/0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623#code) lets only the owner replace the presale signer, and the [owner](https://etherscan.io/address/0xb8c4b842c122be6dae95d25bee048d94812855aa) is a live account with no code.
- The [collection](https://etherscan.io/address/0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623#code) has minted no token and the presale is not active at the block; the owner can call setPresaleState to switch it on.

## Reviewer notes

### Mechanism

presaleMint (BlueChipBots.sol 309-350) requires verifySignerAddress(messageHash, signature) (lines 296-304), which compares presaleSignerAddress, stored at slot 13 (0xe3eade2a47b37a202764de6301c920904c35144b at the block), with messageHash.toEthSignedMessageHash().recover(signature). OpenZeppelin ECDSA.recover calls tryRecover, which calls the ecrecover precompile (ECDSA.sol line 157); when ecrecover returns address(0), tryRecover returns InvalidSignature (lines 158-160) and recover calls _throwError, which reverts (line 27). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so every presale signature fails and presaleMint reverts until the owner calls setPresaleSignerAddress (lines 285-291, onlyOwner) with a new signer; an EIP-7702 delegation still recovers. The owner (0xb8c4b842c122be6dae95d25bee048d94812855aa, an EOA with nonce 14) can also call setPresaleState (lines 247-253); at the block the presale is not active and totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The presale is not active at the block (isPresaleActive is false) and totalSupply is 0, but the owner is a live EOA (nonce 14, no code) and can call setPresaleState and setPresaleSignerAddress, so the signed path is dormant, not closed.
- Ruled out: No ERC-1271 path for a signer with code: verifySignerAddress only compares the ECDSA recovery (BlueChipBots.sol 296-304); a signer contract is not asked another way.
- Ruled out: Not a signature checked after another party relied on it: presaleMint checks the signature in the same call that mints, so this is a migration notice.
- Ruled out: No fixed gas on the recovery and no failing transaction: verifySignerAddress calls ECDSA.recover directly with all gas; the dossier has no scan, use or replay data for this address and totalSupply is 0.
- Ruled out: The originalUser gate (tx.origin == msg.sender) is unrelated to the signer check and is not a separate finding.
- Ruled out: The row records 2 addresses running this code (this one and one other) but the dossier names none; this card covers 0x6bff38b80f03f6e9a43e7d07d5ffbf63349b9623 only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
