---
id: signaturecontroller-82ef9429-signed-shortcut-lost
format: 2
title: Signed name actions stop for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'No funds lock: an owner whose account takes real code loses the relayed path but can still call
  the Registry directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  name: SignatureController
  code: verified
  code_url: https://etherscan.io/address/0x82ef94294c95ad0930055f31e53a34509227c5f7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell token owners whose accounts take real code to call the Registry directly for transfers, burns, mints
  and resolver changes.
evidence_level: source
checks:
- id: ecdsa
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  line: 1328
  has: address signer = keccak256(abi.encodePacked(hash, address(this), nonce)).toEthSignedMessageHash().recover(signature);
  says: every entry point recovers the signer from an ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  line: 126
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approved
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  lines:
  - 1329
  - 1335
  has: signer != address(0) && _registry.isApprovedOrOwner( signer, tokenId )
  says: the recovered signer must be nonzero and approved or owner in the Registry
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  lines:
  - 845
  - 849
  has: return (spender == owner || getApproved(tokenId) == spender || isApprovedForAll(owner, spender));
  says: the Registry counts the token owner, approved address or operator
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  lines:
  - 789
  - 794
  has: 'require(_isApprovedOrOwner(msg.sender, tokenId), "ERC721: transfer caller is not owner nor approved"); _transferFrom(from,
    to, tokenId);'
  says: the owner or operator can transfer a token by calling the Registry directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-burn
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  lines:
  - 962
  - 966
  has: 'require(_isApprovedOrOwner(msg.sender, tokenId), "ERC721Burnable: caller is not owner nor approved"); _burn(tokenId);'
  says: the owner or operator can burn a token by calling the Registry directly
  for:
  - action
  - evidence-2
  - what
- id: direct-mint
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  lines:
  - 1141
  - 1143
  has: function mintChild(address to, uint256 tokenId, string calldata label) external onlyApprovedOrOwner(tokenId)
  says: mintChild is callable directly by the token owner or approved operator
  for:
  - action
  - evidence-2
  - what
- id: direct-resolve
  source: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  file: SignatureController.sol
  lines:
  - 1226
  - 1228
  has: function resolveTo(address to, uint256 tokenId) external onlyApprovedOrOwner(tokenId)
  says: resolveTo is callable directly by the token owner or approved operator
  for:
  - action
  - evidence-2
  - what
- id: registry
  call: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  fn: registry()(address)
  is: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  says: the Registry this contract acts on
  for:
  - evidence-3
  - what
- id: controller
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: isController(address)(bool)
  args:
  - '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  is: true
  says: the Registry lists this contract as a controller
  for:
  - evidence-3
  - what
- id: registry-name
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: name()(string)
  is: .crypto
  says: the registry calls itself .crypto
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
- id: no-1271-legacy
  selector: '0x82ef94294c95ad0930055f31e53a34509227c5f7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy ERC-1271 signature check
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code; a 7702 delegation still recovers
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
- who: r-82ef9429, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SignatureController 0x82ef9429: moved from rotate-signer-before-migrating to signed-shortcut-lost
    (PQ-19, INFORMATIONAL, candidate, source). It stores no signer to rotate: _validate (SignatureController.sol
    lines 1325-1338) recovers the signer with ECDSA and requires Registry.isApprovedOrOwner (lines 1329-1335, 845-849),
    and the Registry 0xd1e5b0ff (.crypto) lists this contract as a controller. Every relayed action has a direct
    Registry counterpart (transferFrom 789-794, burn 962-966, mintChild 1141-1143, resolveTo 1226-1228), so nothing
    locks; a signer account taking real code loses only the relay. No ERC-1271 selectors. Refuter agreed; card check
    accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: _validate recovers the signer with ECDSA and requires Registry.isApprovedOrOwner; the Registry accepts this contract as a controller and lets the owner or operator call transferFrom, burn, mintChild and resolveTo directly; no ERC-1271 selectors exist; checks all re-ran green at block 26,438,999, so the signed shortcut is PQ-19 INFORMATIONAL with the direct path remaining."
  claims: "ee648463f223592a7379ca5a25229b569074b2657ba30a51c7facbbc4ae4a747"
related: []
---

## What happens

This contract relays .crypto name actions with an ECDSA signature from the token's owner or approved operator. If the signer's account takes real code, recovery returns no address and the call reverts; an EIP-7702 delegation still works. The owner or operator can still act directly on the Registry.

## Evidence

- The [verified source](https://etherscan.io/address/0x82ef94294c95ad0930055f31e53a34509227c5f7#code) recovers the signer with ECDSA and requires the Registry to list it as the token's owner or an approved address or operator.
- The same [Registry](https://etherscan.io/address/0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe#code) lets the owner or operator transfer, burn, mint or resolve a name by calling it directly.
- The [.crypto Registry](https://etherscan.io/address/0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe#code) accepts this contract as a controller, so the relay can act on names.

## Reviewer notes

### Mechanism

SignatureUtil._validate (SignatureController.sol lines 1325-1338) reads the token's nonce, recovers the signer from keccak256(abi.encodePacked(hash, address(this), nonce)) with ECDSA.recover (line 1328; ECDSA.recover calls ecrecover at line 126), and requires signer != address(0) and _registry.isApprovedOrOwner(signer, tokenId) (lines 1329-1335). _isApprovedOrOwner (lines 845-849) accepts the token's owner, approved address or operator. All twelve *For entry points (lines 1364-1536) call _validate and then the Registry's controlled* function. The Registry's own transferFrom (lines 789-794), burn (lines 962-966), mintChild (lines 1141-1143) and resolveTo (lines 1226-1228) reach the same effects directly for msg.sender when _isApprovedOrOwner(msg.sender, tokenId) holds. At block 26,438,999 registry() is 0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe, a contract named .crypto, and isController(this) is true; no ERC-1271 selector is in this contract's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a stored signer to rotate (the row's root issue): _validate compares the recovered address with the Registry's live owner/approved list (lines 1329-1335, 845-849), so no key is stored here; the direct path decides, signed shortcut PQ-19.
- Ruled out: Direct path checked for every kind of relayed action: transferFrom (789-794), burn (962-966), mintChild (1141-1143), resolveTo (1226-1228); the child and safe variants (1173-1212) mirror the same functions.
- Ruled out: No ERC-1271 fallback: the isValidSignature(bytes32,bytes) and isValidSignature(bytes,bytes) selectors are absent from the 8,162-byte runtime code.
- Ruled out: Not a fixed-gas failure: the source forwards all gas to ecrecover with no gas operand, and the dossier has no scan leads or replays.
- Ruled out: Not an implementation behind proxies or clones: the dossier reads no proxy slots, no DELEGATECALL and no upgrade selector, copies 1; this address is the deployed controller of the Registry.
- Ruled out: The address holds 0 ETH and 0 priced tokens at the block (tool's facts); the names are held by the Registry, and the card claims no lock of them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
