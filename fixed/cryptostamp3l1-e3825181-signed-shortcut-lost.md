---
id: cryptostamp3l1-e3825181-signed-shortcut-lost
format: 2
title: Crypto stamp owners lose signed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost for owners who move to real code; direct transfers keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  name: Cryptostamp3L1
  code: verified
  code_url: https://etherscan.io/address/0xe38251813b08c2c048b0582a52501aca5df0baab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell stamp owners that signed transfers stop once their account has real code; direct transfers keep working.
evidence_level: source
checks:
- id: name
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  line: 1445
  has: ERC721NME("Crypto stamp Edition 3", "CS3")
  says: the collection is named Crypto stamp Edition 3 in the constructor
  for:
  - what
- id: entry
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  lines:
  - 1653
  - 1655
  has: function signedTransfer(uint256 _tokenId, address _to, bytes memory _signature)
  says: signedTransfer is public and anyone holding the signature can call it
  for:
  - evidence-1
  - what
- id: owner
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  line: 1657
  has: address currentOwner = ownerOf(_tokenId);
  says: the expected signer is the stamp's current owner
  for:
  - evidence-1
- id: recover
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  line: 1680
  has: address signer = ECDSA.recover(hash, _signature);
  says: the signed transfer recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  lines:
  - 168
  - 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover and reverts when it returns zero
  for:
  - what
- id: match
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  line: 1681
  has: require(signer == _currentOwner, "Signature needs to match parameters, nonce, and current owner.");
  says: the recovered address must be the stamp's current owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twin-transferfrom
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  lines:
  - 872
  - 876
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom lets the owner or an approved account move the stamp with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twin-safe
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  lines:
  - 889
  - 891
  has: _safeTransfer(from, to, tokenId, _data);
  says: safeTransferFrom does the same safe transfer the signed path does, for the owner or an approved caller
  for:
  - evidence-2
  - justification
- id: guard-signed
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  lines:
  - 1563
  - 1567
  has: requireTransferEnabled
  says: every transfer, signed or direct, passes the transfer-enabled guard
  for:
  - what
- id: guard-def
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  line: 1497
  has: return (tokenSunsetTimestamp == 0 || tokenSunsetTimestamp > block.timestamp);
  says: transfers are enabled while the sunset time is unset or in the future
  for:
  - evidence-3
  - what
- id: bridgedata
  call: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  fn: bridgeData()(address)
  args: []
  is: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  says: the guard reads the sunset time from this bridge data contract
  for:
  - evidence-3
  - what
- id: enabled
  call: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  fn: transferEnabled()(bool)
  args: []
  is: true
  says: transfers, signed and direct, are enabled at the block
  for:
  - evidence-3
  - what
- id: sunset
  call: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  fn: tokenSunsetTimestamp()(uint256)
  args: []
  is: 0
  says: no sunset time is set at the block
  for:
  - evidence-3
  - what
- id: bridgecontrol
  call: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  fn: getAddress(string)(address)
  args:
  - bridgeControl
  is: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  says: bridgeControl, who can set the sunset time and swap the bridge data contract
  for:
  - notes
- id: bridgehead
  call: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  fn: getAddress(string)(address)
  args:
  - bridgeHead
  is: '0x78608813de5852bbec6a07116026b369ebe18c47'
  says: bridgeHead, who can also set the sunset time
  for:
  - notes
- id: setbridgedata
  source: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  file: Cryptostamp3L1.sol
  lines:
  - 1480
  - 1486
  has: onlyBridgeControl
  says: bridgeControl can replace the bridge data contract the guard reads
  for:
  - notes
- id: setsunset
  source: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  file: BridgeData.sol
  lines:
  - 420
  - 427
  has: tokenSunsetTimestamp = _timestamp;
  says: bridgeControl or bridgeHead (onlyBridge) set the sunset time, and may set it back to 0
  for:
  - notes
- id: onlybridge
  source: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  file: BridgeData.sol
  line: 387
  has: require(msg.sender == getAddress("bridgeControl") || msg.sender == getAddress("bridgeHead"), "bridgeControl
    key or bridge head required for this function.");
  says: onlyBridge admits bridgeControl or bridgeHead
  for:
  - notes
- id: no-1271
  bytecode: '0xe38251813b08c2c048b0582a52501aca5df0baab'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3825181, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Crypto stamp owners lose signed transfers
    once their accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedTransfer needs ECDSA.recover == ownerOf (Cryptostamp3L1.sol:1653-1681), transferFrom/safeTransferFrom (872-891) stay direct; transferEnabled true, sunset 0 at block"
  claims: "cc7b3f05b7e977379d20c71cfc430b85b03f61b149839cec8a1a45321e8f1c62"
related: []
---

## What happens

Crypto stamp Edition 3 lets a stamp's owner sign a transfer anyone can submit, checked with ECDSA only. Owners can also transfer directly. An owner whose account takes real code loses the signed transfer, not the direct one; an EIP-7702 delegation keeps working. Transfers are open at the block.

## Evidence

- [signedTransfer](https://etherscan.io/address/0xe38251813b08c2c048b0582a52501aca5df0baab#code) recovers the signature with ECDSA and requires the stamp's current owner.
- [transferFrom](https://etherscan.io/address/0xe38251813b08c2c048b0582a52501aca5df0baab#code) lets the owner or an approved account move a stamp with no signature.
- [transferEnabled](https://etherscan.io/address/0xe38251813b08c2c048b0582a52501aca5df0baab#code) is true at the block: the bridge data's sunset time is unset.

## Reviewer notes

### Mechanism

signedTransfer (lines 1653-1661) and signedTransferWithOperator (1665-1673) take ownerOf(tokenId) as the signer, hash this contract, the selector, the owner, the target or the operator, the token and the owner's nonce, and call _signedTransferInternal (1676-1686): ECDSA.recover (library lines 115-172, ecrecover only, reverts on a zero result) must equal the owner; the nonce goes up and _safeTransfer moves the stamp. The direct twin is transferFrom and safeTransferFrom (872-892) for the owner or an approved account. Both paths pass _beforeTokenTransfer (1563-1568), and the signed entries also carry requireTransferEnabled: transferEnabled (1491-1498) is true while the bridge data contract's tokenSunsetTimestamp is 0 or in the future. bridgeControl can swap the bridge data contract (setBridgeData, 1480-1487); in BridgeData, bridgeControl or bridgeHead set the sunset time and can set it back to 0 (lines 420-429).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the signed path has none (lines 1676-1686) and the runtime code has no isValidSignature selector.
- Ruled out: a proxy or an unused implementation: the address runs its own constructor-set code (no initializer), so it is the address in use.
- Ruled out: PQ-17: the recovered address is compared with the stamp's current owner, not a stored key, and that owner keeps the direct transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
