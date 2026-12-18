---
id: jillbymolly-28de2fc5-rotate-signer-before-migrating
format: 2
title: Jill By Molly presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale minting works until its signer key's account takes real code; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  name: JillByMolly
  code: verified
  code_url: https://etherscan.io/address/0x28de2fc55ab7d2ab4448a740d6c879325ec10274#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17ed15ea125055e0234a0022f05a1d942d489877'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Set a new presale signer with setPresaleAddress before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: validate
  source: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  file: contracts/Jill/Jill.sol
  lines:
  - 82
  - 93
  has: address signer = messageHash.toEthSignedMessageHash().recover(_s);
  says: validateSignature recovers the signer with ECDSA and compares it with the expected key
  for:
  - evidence-1
  - justification
  - what
- id: presale-gate
  source: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  file: contracts/Jill/Jill.sol
  lines:
  - 158
  - 161
  has: workflow == WorkflowStatus.Presale,
  says: presaleMint runs only in the presale phase
  for:
  - evidence-1
  - what
- id: presale-sig
  source: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  file: contracts/Jill/Jill.sol
  lines:
  - 163
  - 169
  has: presaleAddress,
  says: presaleMint requires a signature from the stored presaleAddress
  for:
  - evidence-1
  - what
- id: setter
  source: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  file: contracts/Jill/Jill.sol
  lines:
  - 287
  - 290
  has: function setPresaleAddress(address _newAddress) public onlyOwner {
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  file: contracts/Jill/Jill.sol
  lines:
  - 59
  - 63
  has: payable( wallet ).transfer( _balance );
  says: the ETH held leaves only by the owner's withdraw to the team wallet
  for:
  - whose
- id: workflow
  call: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  fn: workflow()(uint8)
  is: '1'
  says: the sale is in the presale phase at the block
  for:
  - what
- id: presale-key
  storage: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  slot: '0xd'
  is: '0x000000000000000000000000b09356a4c137bb462120b362a4837c9f7c9fbb90'
  says: the stored presale signer is 0xb09356a4c137bb462120b362a4837c9f7c9fbb90
  for:
  - what
- id: wallet
  storage: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  slot: '0xf'
  is: '0x00000000000000000000000017ed15ea125055e0234a0022f05a1d942d489877'
  says: withdrawals go to the owner's address
  for:
  - whose
- id: owner
  call: '0x28de2fc55ab7d2ab4448a740d6c879325ec10274'
  fn: owner()(address)
  is: '0x17Ed15ea125055E0234a0022F05a1d942D489877'
  says: the owner is 0x17ed15ea125055e0234a0022f05a1d942d489877
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  code: '0x17ed15ea125055e0234a0022f05a1d942d489877'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x17ed15ea125055e0234a0022f05a1d942d489877'
  min: 477
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28de2fc5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: JillByMolly (verified): presaleMint needs an ECDSA signature of the stored presale signer (no code,
    nonce 0), no ERC-1271; open (workflow 1, no supply cap on presale). The live owner (477 txs) can replace it
    with setPresaleAddress. 0.08 ETH leaves only to the owner''s wallet (operator). freeMint''s second signer cannot
    be replaced: a second issue, added as its own row. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the
    reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: JillByMolly (verified): presaleMint needs an ECDSA signature of the stored presale signer (no code, nonce 0), no ERC-1271; open (workflow 1, no supply cap on presale). The live owner (477 txs) can ..."
  claims: "318b5b446e0261bdee1dec6311a880b329c54c0f50a3e6087c334ff7a6b373d2"
related: []
---

## What happens

The presale of this NFT is open, and each presale mint needs an ECDSA signature from one stored presale signer key. If that key's account takes real code, presale mints stop; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [presaleMint](https://etherscan.io/address/0x28de2fc55ab7d2ab4448a740d6c879325ec10274#code) requires the presale phase and a signature recovered to the stored presale signer.
- [setPresaleAddress](https://etherscan.io/address/0x28de2fc55ab7d2ab4448a740d6c879325ec10274#code) lets the owner, an account with no code, replace the presale signer.

## Reviewer notes

### Mechanism

presaleMint (Jill.sol 153-184) requires workflow == Presale and validateSignature(presaleAddress, signature). validateSignature (82-94) hashes address(this) and msg.sender, applies the eth-signed prefix, recovers with OpenZeppelin ECDSA and compares with the stored presaleAddress; there is no ERC-1271 branch. At block 26,438,999 workflow is 1 (Presale), so the path is open, and presaleAddress (slot 13) is 0xb09356a4c137bb462120b362a4837c9f7c9fbb90, an account with no code and nonce 0 (a signing-only key). setPresaleAddress (287-290) is onlyOwner and rejects only the zero address; the owner 0x17ed15ea125055e0234a0022f05a1d942d489877 is an account with no code and 477 transactions, so it can rotate the key. The owner can also close the presale (setUpBefore, pauseSale, setUpSale). ETH from sales leaves only by withdraw (59-63), onlyOwner, to wallet (slot 15), which is the owner's address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature (lines 82-94) only compares the ECDSA-recovered address with the stored key.
- Ruled out: a closed path: workflow() is 1 (Presale) at the block, and presaleMint checks no supply cap (lines 153-184), so currentSupply 889 above maxSupply 888 does not stop it.
- Ruled out: a direct path for presale buyers: none; the owner can instead mint with forceMint or airdrop, or open the public sale (setUpSale), which needs no signature.
- Ruled out: the free mint path: freeMint (lines 112-150) checks a second key, freeAddress 0x5b051517516fc9b3e647678ad346a1a122a52ed4 (slot 14), that no function can replace; it is closed at the block (freeMintOpened false) but the owner can reopen it with openFreeMint. That fixed-key issue is not part of this card.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
