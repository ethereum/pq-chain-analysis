---
id: marvinautgamepass-a04cc02d-rotate-signer-before-migrating
format: 2
title: Game pass upgrades stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Upgrades need a stored signer's signature; if that account takes real code they revert until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  name: MarvinautGamePass
  code: verified
  code_url: https://etherscan.io/address/0xa04cc02d406d093937e1ce20a700007aba64ac51#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: stored
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: contracts/MarvinautGamePass.sol
  line: 19
  has: address public signer;
  says: the signer is a stored state variable
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: contracts/MarvinautGamePass.sol
  lines:
  - 170
  - 172
  has: require(_hashedMessage.toEthSignedMessageHash().recover(_signature) == signer, 'InvalidSigner');
  says: upgradeGamePass recovers the upgrade signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0)) {
  says: an empty ecrecover result is returned as InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 91
  has: _throwError(error);
  says: recover reverts through _throwError when tryRecover fails
  for:
  - what
- id: ecdsa-revert
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on InvalidSignature'
  for:
  - what
- id: no-1271
  bytecode: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - what
- id: setter
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: contracts/MarvinautGamePass.sol
  lines:
  - 222
  - 224
  has: function setSigner(address _signer) public onlyOwner {
  says: setSigner, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  fn: signer()(address)
  is: '0xa6a1eeb18cfd73a5e46661fadb4894e188abd1c5'
  says: the stored signer at the block is 0xa6a1eeb18cfd73a5e46661fadb4894e188abd1c5
  for:
  - action
  - what
- id: signer-code
  code: '0xa6a1eeb18cfd73a5e46661fadb4894e188abd1c5'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the signer account holds an EIP-7702 delegation, which keeps working under EIP-8151
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: the owner who can call setSigner and setEndMint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: 3667
  says: the owner has sent 3,667 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  fn: totalSupply()(uint256)
  is: '0'
  says: no game pass exists at the block
  for:
  - evidence-3
  - what
- id: mint-closed
  call: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  fn: mint(address,uint256)
  args:
  - '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: MintIsEnded
  says: mint reverts MintIsEnded because the end time has passed
  for:
  - evidence-3
  - what
- id: endmint
  call: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  fn: endMint()(uint256)
  is: '1710345600'
  says: the mint end time is 13 March 2024 (1710345600)
  for:
  - what
- id: set-endmint
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: contracts/MarvinautGamePass.sol
  lines:
  - 250
  - 252
  has: function setEndMint(uint256 _endMint) public onlyOwner {
  says: the owner can move the mint end time to reopen minting
  for:
  - what
- id: owned
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: contracts/MarvinautGamePass.sol
  lines:
  - 176
  - 179
  has: 'require(_isApprovedOrOwner(_msgSender(), _tokens[i]), ''ERC721: caller is not token owner or approved'');'
  says: upgrade requires the caller to own or be approved for each of the three passes
  for:
  - what
- id: upgrade-mint
  source: '0xa04cc02d406d093937e1ce20a700007aba64ac51'
  file: contracts/MarvinautGamePass.sol
  line: 189
  has: _mint(_msgSender(), upgradedTokenId);
  says: upgradeGamePass mints the upgraded pass after the signer check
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
- who: r-a04cc02d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): upgrades trust a stored signer whose account
    currently holds an EIP-7702 delegation, so they stop only if that account takes real code, until the live owner
    replaces it with setSigner. At block 26,438,999 the signer account''s delegation keeps it working, the owner
    is a live EOA (nonce 3,667), and the path is dormant (totalSupply 0, mint reverts MintIsEnded, setEndMint reopens).
    Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: upgradeGamePass checks a stored ECDSA signer replaceable by the owner; the signer holds a 7702 delegation and the path is dormant with setEndMint able to reopen."
  claims: "aa5a78a77e399851da0e56695ec0f9ea6a00704ce38642dd8f28e835c053f62c"
related: []
---

## What happens

The contract upgrades three game-pass NFTs into a higher-tier pass on a stored signer's signature. If the signer's account takes real code, upgrades revert until the owner replaces the signer; an EIP-7702 delegation keeps working. No passes exist and minting has ended; the owner can reopen minting.

## Evidence

- [upgradeGamePass](https://etherscan.io/address/0xa04cc02d406d093937e1ce20a700007aba64ac51#code) recovers the upgrade signature with ECDSA and requires the stored signer.
- [setSigner](https://etherscan.io/address/0xa04cc02d406d093937e1ce20a700007aba64ac51#code) lets the owner replace the signer; the owner is an account without code with 3,667 transactions.
- The [signer's account](https://etherscan.io/address/0xa6a1eeb18cfd73a5e46661fadb4894e188abd1c5) holds an EIP-7702 delegation, which keeps working; totalSupply is 0 and mint reverts MintIsEnded.

## Reviewer notes

### Mechanism

upgradeGamePass (contracts/MarvinautGamePass.sol lines 161-207) requires three tokens (line 167), hashes abi.encodePacked(_tokens, _tiers) and requires it equal _hashedMessage (lines 170-171), then requires _hashedMessage.toEthSignedMessageHash().recover(_signature) == signer (line 172). OpenZeppelin ECDSA.recover calls tryRecover, whose ecrecover result of address(0) returns InvalidSignature (ECDSA.sol lines 152-155), and _throwError reverts with 'ECDSA: invalid signature' (lines 26-27, 88-91). signer is a stored variable (line 19; slot 12, 0xa6a1eeb18cfd73a5e46661fadb4894e188abd1c5). setSigner (lines 222-224, onlyOwner) replaces it; owner() is 0x99834733c91aae2f5bb0725105c9e843cb297a27, an account without code with nonce 3,667. The signer account holds an EIP-7702 delegation at the block (0xef0100...b4836786), which EIP-8151 still recovers; only real code at that account breaks the check. upgradeGamePass also requires the caller to own or be approved for each token (line 177). At the block totalSupply is 0, endMint is 1710345600 (2024-03-13), mint reverts MintIsEnded, and setEndMint (lines 250-252, onlyOwner) can reopen minting: the signed path is dormant, not closed. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and line 172 compares only the ECDSA-recovered address.
- Ruled out: a closed path: totalSupply is 0 and mint reverts MintIsEnded, but the owner is an account without code with nonce 3,667 and setEndMint (onlyOwner) can reopen minting.
- Ruled out: a direct call for the same act: upgradeGamePass requires the signer's signature at line 172 before it mints upgradedTokenId at line 189; no other function mints an upgraded pass.
- Ruled out: a break with nobody migrating: the dossier lists no replays or recoveries for this address, so no sender gas-limit failure is claimed.
- Ruled out: other addresses running this code: copies_direct is 0 and the reader's tables name no runner for this address.
- Ruled out: the signer being unset: signer() is 0xa6a1eeb18cfd73a5e46661fadb4894e188abd1c5 at the block, not zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
