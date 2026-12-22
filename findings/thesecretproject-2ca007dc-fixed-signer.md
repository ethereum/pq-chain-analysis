---
id: thesecretproject-2ca007dc-fixed-signer
format: 2
title: The Secret Project presale mints fail if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The presale is over; if reopened, buyers submit a fixed key's signature and cannot make that key
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  name: TheSecretProject
  code: verified
  code_url: https://etherscan.io/address/0x2ca007dcff2044abdf94904813c61766efdfd8f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8691ecd2507baf1a3b0d93141b4408584e478e0d'
value:
  usd: 90
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Once the signer's account takes real code, sell through the public sale, which needs no signature, not a
  new presale.
evidence_level: source
checks:
- id: key
  source: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  file: contracts/TheSecretProject.sol
  line: 34
  has: address public constant signer = 0xBe83B7a2EB9217a571189831a5a832804C1485DE;
  says: the signer is a constant
  for:
  - evidence-1
  - justification
  - what
- id: pre
  source: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  file: contracts/TheSecretProject.sol
  lines:
  - 84
  - 108
  has: require(presaleActive, 'Presale has not been started or is over');
  says: the buyer sends the presale mint with the signature, while the presale is on
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  file: contracts/TheSecretProject.sol
  line: 55
  has: require(hashBytes == calculateSenderHash(), 'Invalid hash');
  says: the signed message is the caller's address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  file: contracts/TheSecretProject.sol
  lines:
  - 58
  - 59
  has: require(recovered == signer, 'Not signed by signer');
  says: the recovered signer must be the fixed key; there is no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: public
  source: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  file: contracts/TheSecretProject.sol
  lines:
  - 69
  - 82
  has: require(publicSaleActive, 'Sale is not active');
  says: the public sale takes no signature
  for:
  - action
  - what
- id: toggle
  source: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  file: contracts/TheSecretProject.sol
  lines:
  - 131
  - 134
  has: presaleActive = !presaleActive;
  says: the owner can switch the presale on
  for:
  - action
  - what
- id: withdraw
  source: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  file: contracts/TheSecretProject.sol
  lines:
  - 137
  - 155
  has: require(payable(msg.sender).send(balance), 'withdraw failed');
  says: the sales' ETH goes to the team's addresses or the owner
  for:
  - whose
- id: prestate
  call: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off
  for:
  - evidence-2
  - justification
  - what
- id: pubstate
  call: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  fn: publicSaleActive()(bool)
  is: true
  says: the public sale is on
  for:
  - what
- id: supply
  call: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  fn: totalSupply()(uint256)
  is: 129
  says: 129 tokens exist
  for:
  - notes
- id: name
  call: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  fn: name()(string)
  is: The Secret Project
  says: the collection is The Secret Project
  for:
  - what
- id: signercode
  code: '0xbe83b7a2eb9217a571189831a5a832804c1485de'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: owner
  call: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  fn: owner()(address)
  is: '0x8691ecd2507baf1a3b0d93141b4408584e478e0d'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x8691ecd2507baf1a3b0d93141b4408584e478e0d'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: togglecall
  call: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  data: '0x34393743'
  from: '0x8691ecd2507baf1a3b0d93141b4408584e478e0d'
  is: 0x
  says: the owner's call that switches the presale on succeeds
  for:
  - what
- id: used
  tx: '0xbad3b5edb08fc13dc86a7fbb1bdcc0d46318575042c337887df2e61056a9626e'
  to: '0x2ca007dcff2044abdf94904813c61766efdfd8f6'
  ok: true
  says: a presale mint of October 2021 went through
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ca007dc, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: The Secret Project: presale mints need a signature of a constant key, and buyers submit it.
    PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the presale is off
    and the owner can switch it on. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: The Secret Project: presale mints need a signature of a constant key, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (o"
  claims: "198b9ca19dc97a1a53389728a350e2625cebf20f6d3e17bb82cefd80d07c4b93"
related: []
---

## What happens

The Secret Project minted presale NFTs to listed buyers who sent a signature of one constant key. The presale is off and the public sale, with no signature, is on; the owner can turn the presale on again. If the key's account has real code then, presale mints fail: buyers cannot make it vouch.

## Evidence

- [presaleMint](https://etherscan.io/address/0x2ca007dcff2044abdf94904813c61766efdfd8f6#code) reverts unless a signature over the caller recovers to the constant signer.
- [A presale mint](https://etherscan.io/tx/0xbad3b5edb08fc13dc86a7fbb1bdcc0d46318575042c337887df2e61056a9626e) went through in October 2021; [presaleActive](https://etherscan.io/address/0x2ca007dcff2044abdf94904813c61766efdfd8f6#readContract) is now false.

## Reviewer notes

### Mechanism

presaleMint (lines 84-108) runs behind onlyValidAccess (49-61), which hashes the caller's address, recovers the signer with ecrecover (58) and requires it to equal signer, a constant (34). There is no setter and the address is not a proxy. The buyer is the caller, so the signer cannot send the mint for it, and the buyer cannot make the signer's account vouch: third-party.

State: dormant. presaleActive is false and publicSaleActive is true. The owner, an account without code, can turn the presale on with togglePresale (131-134); the call succeeds from it at the block. 129 of 8,888 tokens exist, so there is room to mint. mintForSale (69-82) needs no signature and costs the same 0.05 ETH. The last presale mint found is of 28 October 2021 (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 59).
- Ruled out: a setter or upgrade for the key: signer is a constant.
- Ruled out: closed for good: the switch is stored, the owner can flip it and the cap is far off.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that pays and mints.
- Ruled out: locked funds: the owner withdraws the ETH without a signature. Tokens held here were not read.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
