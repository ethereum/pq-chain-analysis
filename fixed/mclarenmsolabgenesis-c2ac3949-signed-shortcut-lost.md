---
id: mclarenmsolabgenesis-c2ac3949-signed-shortcut-lost
format: 2
title: McLaren NFT owners lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost when an account takes real code; direct calls do the same acts, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  name: McLarenMSOLABGenesis
  code: verified
  code_url: https://etherscan.io/address/0xc2ac394984f3850027dac95fe8a62e446c5fb786#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22fcaab1026852dff1138d0d787422725cb1a55f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 58
impact: liveness
action: Warn owners who rely on relayed calls to call directly, or keep an EIP-7702 delegation, before their account
  takes real code.
evidence_level: source
checks:
- id: relay
  source: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  file: McLarenMSOLABGenesis.sol
  lines:
  - 400
  - 403
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: a relayed call is accepted only when the named user's signature verifies
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  file: McLarenMSOLABGenesis.sol
  lines:
  - 451
  - 458
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
  says: the recovered address is compared with the named user, using ecrecover alone
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: no-erc1271
  selector: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code has no ERC-1271 signature check
  for:
  - evidence-3
- id: no-erc1271-legacy
  selector: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the deployed code has no legacy ERC-1271 signature check either
  for:
  - evidence-3
- id: relay-code
  selector: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed entry point is in the deployed code, not only in the source
  for:
  - what
- id: self-call
  source: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  file: McLarenMSOLABGenesis.sol
  lines:
  - 414
  - 417
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) )
  says: the relayed call is made by the contract to itself with the user's address appended
  for:
  - what
- id: sender
  source: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  file: McLarenMSOLABGenesis.sol
  lines:
  - 107
  - 116
  has: sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )
  says: on a self-call the acting address is read from the end of the call data
  for:
  - what
- id: direct-transfer
  source: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  file: McLarenMSOLABGenesis.sol
  lines:
  - 1306
  - 1315
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises the caller itself, so a direct call moves the token
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  file: McLarenMSOLABGenesis.sol
  lines:
  - 1268
  - 1278
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve authorises the caller itself, so a direct call needs no signature
  for:
  - action
  - what
- id: direct-approve-all
  source: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  file: McLarenMSOLABGenesis.sol
  line: 1293
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the caller itself, so it needs no signature
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0xc2ac394984f3850027dac95fe8a62e446c5fb786'
  fn: totalSupply()(uint256)
  is: 1975
  says: the collection has a non-zero total supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2ac3949, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: McLarenMSOLABGenesis: a PQ-19 migration notice, kept. executeMetaTransaction runs a call for the
    named user only when verify''s ecrecover matches that user (lines 451-458), with neither ERC-1271 selector in
    the deployed code; transferFrom, approve and setApprovalForAll authorise _msgSender(), so the same acts stay
    open by a direct call. Supply 1,975, nothing locked. The refuter agreed; no replay exists for this family, so
    the delegation half rests on the study''s rule.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts a relayed call only when ecrecover matches the named user (lines 451-458) and the code has neither ERC-1271 selector, while transferFrom, approve and setApprovalForAll act for _msgSender() directly; the collection has 1,975 tokens."
  claims: "045a3c0ed49c263af4ac184b4cd659a42cf99f3b1416e72789eacc46a47bf2b3"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: executeMetaTransaction runs the call only when the signature recovers with ecrecover to the named user (no ERC-1271 selector in the code), and transferFrom, approve and setApprovalForAll authorise the caller itself, so a direct call keeps every act the relay did; the source has no pause."
  claims: "045a3c0ed49c263af4ac184b4cd659a42cf99f3b1416e72789eacc46a47bf2b3"
related: []
---

## What happens

This NFT contract lets a token's owner move or approve it with a relayed ECDSA signature; the same functions also take a direct call from the owner's own account. An owner whose account takes real code loses only the relayed path; an EIP-7702 delegation keeps working, and nothing is locked.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc2ac394984f3850027dac95fe8a62e446c5fb786#code) runs a call for the user named in it only when the signature recovers to that user with ecrecover.
- [transferFrom](https://etherscan.io/address/0xc2ac394984f3850027dac95fe8a62e446c5fb786#code) authorises the caller itself, so a token's owner moves it by a direct call without a signature.
- [verify](https://etherscan.io/address/0xc2ac394984f3850027dac95fe8a62e446c5fb786#code) compares the recovered address with ecrecover alone; the code has no ERC-1271 check to fall back on.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 387-418) builds a MetaTransaction from the user's current nonce and the function signature, requires verify (lines 443-459), which compares the named user with ecrecover over the EIP-712 hash (lines 451-458: the Solidity builtin, no ERC-1271), then calls address(this) with functionSignature and userAddress appended (lines 415-417). _msgSender (lines 1856-1863) returns ContextMixin.msgSender (lines 101-121), which on a self-call reads the last 20 bytes of calldata, so the inner call runs as userAddress. transferFrom (1306-1315), approve (1268-1278) and setApprovalForAll (1292-1294) authorise _msgSender(), so each act also works as a direct call from that account. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails and only the relayed path stops; a 7702 delegation still recovers. Nothing can change this instead: no proxy, no pause, and the owner's functions (mintTo, transferOwnership, renounceOwnership) do not touch the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an account with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the deployed code, and verify compares ecrecover only (lines 443-459).
- Ruled out: a fixed gas amount for the recovery: ecrecover is the Solidity builtin, which forwards all gas, so nothing here fails for everyone on activation.
- Ruled out: a locked act: transferFrom (line 1312), approve (line 1273) and setApprovalForAll (line 1293) authorise the caller itself, so the same acts stay open by a direct call.
- Ruled out: a proxy, an upgrade or a setter that could change the check: the header read finds no implementation and upgradeable no, and the owner (0x22FCaAb1026852DFf1138d0d787422725cb1A55f at the block) has only mintTo, transferOwnership and renounceOwnership.
- Ruled out: a real transaction of this code that the change breaks: the dossier holds no replay for this code family, so no replay is cited and the evidence is source only.
- Ruled out: a second address running this code: the study's family table lists this address alone (one copy).
- Ruled out: a dormant or empty collection: totalSupply() reads 1,975 tokens at the block, and the dossier counts 58 calls in the 90 days before it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
