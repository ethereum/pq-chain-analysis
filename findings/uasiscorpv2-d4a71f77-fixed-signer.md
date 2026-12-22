---
id: uasiscorpv2-d4a71f77-fixed-signer
format: 2
title: UASIS CORP signed mints and swaps stop if the fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; holders submit its voucher and cannot make it vouch; the
  key is fixed.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  name: UASISCorpV2
  code: verified
  code_url: https://etherscan.io/address/0xd4a71f77ddd12d69e5af51595a75f6709e360811#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a8277e2018ade937e1b4e57fa5fd186c48bdde8'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, deploy a new contract with another signer; until then the owner
  can still mint directly.
evidence_level: source
checks:
- id: ctor
  source: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  file: contracts/UASISCorpV2.sol
  line: 29
  has: signAddress = _signAddress;
  says: the constructor sets the signer, the one write to it in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  file: contracts/UASISCorpV2.sol
  lines:
  - 49
  - 52
  has: checkMintSignature(msg.sender, price, tokenId, amount, signatureId, signature) == signAddress
  says: a mint needs a voucher of the signer for the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swap
  source: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  file: contracts/UASISCorpV2.sol
  lines:
  - 82
  - 85
  has: checkSwapSignature(msg.sender, tokenId, newTokenId, amount, newAmount, swapSignatureId, signature) == signAddress
  says: a swap needs one too
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  file: contracts/UASISCorpV2.sol
  lines:
  - 54
  - 57
  has: msg.value == price * amount
  says: the caller pays the price in the voucher
  for:
  - whose
- id: batch
  source: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  file: contracts/UASISCorpV2.sol
  lines:
  - 94
  - 111
  has: _mint(to[i], tokenId, amounts[i], "");
  says: the owner mints without a voucher
  for:
  - action
  - what
- id: wd
  source: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  file: contracts/UASISCorpV2.sol
  lines:
  - 117
  - 119
  has: function withdraw() public onlyOwner
  says: the owner takes the proceeds out
  for:
  - whose
- id: name
  source: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  file: contracts/UASISCorpV2.sol
  line: 11
  has: string public constant name = "UASIS CORP";
  says: the collection is UASIS CORP
  for:
  - what
- id: count
  call: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  fn: mintIndex()(uint256)
  is: 386
  says: 386 signed mints
  for:
  - what
- id: swaps
  call: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  fn: swapIndex()(uint256)
  is: 0
  says: no swap
  for:
  - notes
- id: ids
  call: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  fn: totalTokensSupply()(uint256)
  is: 14
  says: 14 token ids are used
  for:
  - notes
- id: open
  call: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  fn: mint(uint256,uint256,uint256,uint256,bytes)
  args:
  - 0
  - 1
  - 1
  - 999999999
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x5a8277e2018ade937e1b4e57fa5fd186c48bdde8'
  reverts_with: 'ECDSA: invalid signature'
  says: a mint with a bad signature stops at the signature check, not at a pause or cap
  for:
  - what
- id: key
  call: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  fn: signAddress()(address)
  is: '0x6e041105a890e406c5e76cde81ad83231f7661f9'
  says: the signer at the block
  for:
  - notes
- id: keycode
  code: '0x6e041105a890e406c5e76cde81ad83231f7661f9'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: used
  tx: '0x887a7787337b966a91bf94142b569358792e23efbe017c58bef3957b11b7c265'
  to: '0xd4a71f77ddd12d69e5af51595a75f6709e360811'
  ok: true
  says: a signed mint of July 2022 went through
  for:
  - evidence-3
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
- who: r-d4a71f77, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: it says mints stop, but the owner''s mintBatch still mints without a voucher, as the card
    itself says; it should say the signed mints and swaps stop, e.g. ''UASIS CORP signed mints and swaps stop if
    the fixed signer key takes real code'' (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on the title (signed mints only); corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on the title (signed mints only); corrected"
  claims: "e8fbfe4f7e175985ab19c9489a588cb354d3069430df49a76e79f51abf88f5b0"
related: []
---

## What happens

UASIS CORP mints and swaps tokens for callers whose voucher one key signed; the key was set at deployment. If that key's account takes real code, both calls revert: callers cannot make it vouch. Minting is open, with 386 signed mints so far. The owner can still mint to anyone without a voucher.

## Evidence

- [mint and swapToken](https://etherscan.io/address/0xd4a71f77ddd12d69e5af51595a75f6709e360811#code) revert unless the voucher recovers to the stored signer.
- [The constructor](https://etherscan.io/address/0xd4a71f77ddd12d69e5af51595a75f6709e360811#code) sets the signer, and no function changes it.
- [The last signed mint seen](https://etherscan.io/tx/0x887a7787337b966a91bf94142b569358792e23efbe017c58bef3957b11b7c265) is from July 2022.

## Reviewer notes

### Mechanism

mint (UASISCorpV2.sol lines 32-67) and swapToken (69-92) recover the voucher's signer with OpenZeppelin's ECDSA and require signAddress (50 and 83), written in the constructor (29) and by no function. An empty recovery reverts in the library. The voucher names the caller, so the signer cannot send the call for it and the caller cannot make the signer vouch: third-party.

State: open. There is no pause or date; the cap counts token ids, and 14 of 8,888 are used. A mint with a bad signature stops at the signature check. swapToken burns one token of the caller for another and has not been used: swapIndex is 0. mintBatch (94-111) lets the owner mint without a voucher or payment, so what fails is what holders do themselves. The earlier UASISCorp contract 0x22d8d30d uses the same signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: signAddress has one write, in the constructor; not a proxy.
- Ruled out: a closed path: no pause, no date, and the cap is far off.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: locked funds: withdraw is the owner's and needs no signature; the balance is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
