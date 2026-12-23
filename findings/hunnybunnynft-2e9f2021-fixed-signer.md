---
id: hunnybunnynft-2e9f2021-fixed-signer
format: 2
title: HunnyBunny presale purchases fail if the fixed signer takes real code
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
  address: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  name: HunnyBunnyNFT
  code: verified
  code_url: https://etherscan.io/address/0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b73b363027bac21c9e233172b3312ac3610b09f'
value:
  usd: 0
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
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  line: 993
  has: address private signerAddress = 0xD6321754CdFDd74298F68e79E0c09b93E2dB15d0;
  says: the signer is written in the code
  for:
  - evidence-1
  - justification
  - what
- id: pre
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  lines:
  - 1227
  - 1262
  has: require(salesStage == 1 || salesStage == 2, "Presales is closed");
  says: the buyer sends the presale purchase with the signature, at stage 1 or 2
  for:
  - justification
  - what
- id: data
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  line: 1242
  has: require(isValidData(addressToString(msg.sender), _sig), addressToString(msg.sender));
  says: the signature must be over the caller
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  lines:
  - 1208
  - 1211
  has: return (recoverSigner(message, sig) == signerAddress);
  says: the recovered signer must be the fixed key; there is no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  line: 1205
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - notes
- id: public
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  lines:
  - 1265
  - 1293
  has: require(salesStage == 3 , "Public Sales Is Closed");
  says: the public sale runs at stage 3 and takes no signature
  for:
  - action
  - what
- id: setstage
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  lines:
  - 1295
  - 1299
  has: salesStage = stage;
  says: the owner can set the stage
  for:
  - action
  - what
- id: withdraw
  source: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  file: HunnyBunnyNFT.sol
  lines:
  - 1222
  - 1225
  has: companyWallet.transfer(balance);
  says: the sales' ETH goes to the company's wallet
  for:
  - whose
- id: stage
  call: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  fn: salesStage()(uint16)
  is: 3
  says: the contract is in its public stage
  for:
  - evidence-2
  - justification
  - what
- id: name
  call: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  fn: name()(string)
  is: HunnyBunny
  says: the collection is HunnyBunny
  for:
  - what
- id: signercode
  code: '0xd6321754cdfdd74298f68e79e0c09b93e2db15d0'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: owner
  call: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  fn: owner()(address)
  is: '0x9b73b363027bac21c9e233172b3312ac3610b09f'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x9b73b363027bac21c9e233172b3312ac3610b09f'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: setcall
  call: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  data: '0x40259dad0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x9b73b363027bac21c9e233172b3312ac3610b09f'
  is: 0x
  says: the owner's call that sets the stage back to a presale succeeds
  for:
  - what
- id: sold
  storage: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  slot: 9
  is: 13
  says: 13 tokens are counted as sold
  for:
  - notes
- id: used
  tx: '0x2eb788f774ab929ed2d5513a62bc130d00b236e2be793b2f6833a6bb448e61e1'
  to: '0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc'
  ok: true
  says: a presale purchase of October 2021 went through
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
- who: r-2e9f2021, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the owner can still reopen the presale (setSalesStage does not read the signer); what
    fails is each purchase. It should say, for example: HunnyBunny presale purchases fail if the fixed signer takes
    real code (the card was edited after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: HunnyBunny: presale purchases need a signature of a key fixed in the code, and buyers submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the contract is
    in its public stage and the owner can set it back. Refuter disagreed on the title; corrected.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: HunnyBunny: presale purchases need a signature of a key fixed in the code, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-par"
  claims: "0ef764f4dd8c5c278b74d4f15f858d46fe3d68ee0bf1a97553e9c2af1c95d9dd"
related: []
---

## What happens

HunnyBunny sold presale NFTs to listed buyers who sent a signature of one key fixed in the code. It is dormant: the contract is in its public stage, which needs no signature, but the owner can set it back. If the key's account has real code then, presales fail: buyers cannot make it vouch.

## Evidence

- [presales](https://etherscan.io/address/0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc#code) reverts unless a signature over the caller recovers to the signer written in the code.
- [A presale purchase](https://etherscan.io/tx/0x2eb788f774ab929ed2d5513a62bc130d00b236e2be793b2f6833a6bb448e61e1) went through in October 2021; the [stage](https://etherscan.io/address/0x2e9f20212756e4cf9d94c54f7c219b835bd7c5cc#readContract) is now 3, the public sale.

## Reviewer notes

### Mechanism

presales (lines 1227-1262) runs only at salesStage 1 or 2 and requires isValidData (1208-1211), which hashes the caller's address as text, recovers the signer with ecrecover (1205) and requires it to equal signerAddress. That variable is set where it is declared (993) and no function writes it; the address is not a proxy. The buyer is the caller, so the signer cannot send the purchase for it, and the buyer cannot make the signer's account vouch: third-party.

State: dormant. salesStage is 3, where only publicsales (1265-1293) runs, without a signature. The owner, an account without code, can set the stage back with setSalesStage (1295-1299); the call succeeds from it at the block. 13 tokens are counted as sold. The last presale purchase found is of 28 October 2021 (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 1210).
- Ruled out: a setter or upgrade for the key: signerAddress has no write after its declaration.
- Ruled out: closed for good: the stage is stored and the owner can change it.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that pays and mints.
- Ruled out: locked funds: withdraw needs no signature. Tokens held here were not read.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
