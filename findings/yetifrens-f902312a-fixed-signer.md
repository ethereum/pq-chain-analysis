---
id: yetifrens-f902312a-fixed-signer
format: 2
title: NFT sale's signed mints stop if a fixed signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  name: YetiFrens
  code: verified
  code_url: https://etherscan.io/address/0xf902312a2c54b6c3d3a5e13f31404b6026343d8b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12d8f2dfc00e95e446b5f07d48ebf5750711295a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: vip
  source: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  file: YetiFrens.sol
  lines:
  - 2403
  - 2408
  has: if(signerAddressVIP != keccak256(
  says: VIPMint compares the stored VIP key with the address recovered from the caller's signature
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  file: YetiFrens.sol
  lines:
  - 2430
  - 2435
  has: if(signerAddressWL != keccak256(
  says: WLMint compares the stored whitelist key with the address recovered from the caller's signature
  for:
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  file: YetiFrens.sol
  lines:
  - 2384
  - 2390
  has: signerAddressVIP = _signerAddressVIP;
  says: the constructor sets both keys from its arguments
  for:
  - justification
  - what
- id: ecdsa
  source: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  file: YetiFrens.sol
  lines:
  - 1015
  - 1030
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover; the library has no ERC-1271 branch
  for:
  - evidence-1
  - evidence-2
  - what
- id: set-step
  source: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  file: YetiFrens.sol
  lines:
  - 2446
  - 2472
  has: function setStep(uint _step) external onlyOwner {
  says: the owner functions change prices, base URI, sale step and limits; none changes a signer key
  for:
  - what
- id: pub
  source: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  file: YetiFrens.sol
  lines:
  - 2414
  - 2422
  has: function publicSaleMint(uint _quantity) external payable {
  says: the public mint needs no signature
  for:
  - evidence-3
  - justification
  - what
- id: step
  call: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  fn: sellingStep()(uint8)
  is: 3
  says: the sale is on step 3, the public sale
  for:
  - evidence-3
  - what
- id: owner
  call: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  fn: owner()(address)
  is: '0x12d8f2dfc00e95e446b5f07d48ebf5750711295a'
  says: the owner who can set the step
  for:
  - what
- id: key-vip
  storage: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  slot: '0x10'
  is: '0xd88306b19a660836379dab1845624b3a87998917'
  says: storage slot 16 holds an account address
  for:
  - what
- id: key-wl
  storage: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  slot: '0x11'
  is: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: storage slot 17 holds an account address
  for:
  - what
- id: keys-eoa
  code: '0xd88306b19a660836379dab1845624b3a87998917'
  is: empty
  says: the account in slot 16 has no code at the block
  for:
  - what
- id: keys-eoa2
  code: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: empty
  says: the account in slot 17 has no code at the block
  for:
  - what
- id: who-sends
  source: '0xf902312a2c54b6c3d3a5e13f31404b6026343d8b'
  file: 'YetiFrens.sol'
  line: 2406
  has: 'bytes32(uint256(uint160(msg.sender)))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f902312a, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: empty is acceptable (no key setter exists), but the card cannot tell its team that keys
    can be rotated'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFT sale''s signed mints stop if a fixed signer key moves to real code. YetiFrens, an NFT sale,
    checks VIP and whitelist mint signatures against two keys fixed at deployment. If a key''s account takes real
    code, that mint refuses everyone; an EIP-7702 delegation keeps working. The sale is at its public step, which
    needs no signature; the owner can reopen signed steps. INFORMATIONAL PQ-17 (candidate), moved from the old entry.
    Refuter agree.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "7c3b61626805e09ff84792f3deb041ef0d605b8fd1d0faaf2befa5f725d068b1"
related: []
---

## What happens

YetiFrens, an NFT sale, checks VIP and whitelist mint signatures against two keys fixed at deployment. If a key's account takes real code, that mint refuses everyone. The sale is at its public step, which needs no signature; the owner can reopen signed steps. Minters can't make the key vouch.

## Evidence

- [VIPMint](https://etherscan.io/address/0xf902312a2c54b6c3d3a5e13f31404b6026343d8b#code) compares the stored VIP key with the address recovered from the signature.
- [WLMint](https://etherscan.io/address/0xf902312a2c54b6c3d3a5e13f31404b6026343d8b#code) does the same with the whitelist key.
- [publicSaleMint](https://etherscan.io/address/0xf902312a2c54b6c3d3a5e13f31404b6026343d8b#code) needs no signature, and the sale is on that step.

## Reviewer notes

### Mechanism

VIPMint (YetiFrens.sol 2397-2412) and WLMint (2424-2440) recover the signer of the caller's address with ECDSA.recover (ecrecover, line 1023) and compare it with the private variables signerAddressVIP and signerAddressWL. Both are written only in the constructor (2386-2387); base contracts cannot reach a derived contract's private variables, and the owner functions (2446-2472) change prices, base URI, step and limits, not the keys. So the keys cannot be replaced. Storage slots 16 and 17 hold two accounts without code at the block. They are the two keys by declaration order: they come right before baseURI (slot 18, a long string) and sellingStep (slot 19, value 3), and slot 20 holds wlSalePrice (0.02 ether). The same two accounts are the ones recovered in the 2022 mint transactions in the dossier. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the only recovery is ECDSA.recover (line 956 onward, ecrecover at 1023), no isValidSignature call exists.
- Ruled out: a setter for the keys: none; the constructor is the only writer (2386-2387).
- Ruled out: a direct path without signature: publicSaleMint (2414-2422) mints for anyone while sellingStep is 3 (public sale); the VIP and whitelist discounts have no unsigned route.
- Ruled out: closed for good: the owner is an account without code (nonce 362) and setStep can open the VIP or whitelist step again.
- Ruled out: a break with nobody migrating: no fixed gas, nothing fails under the change alone; the one call in the last 90 days is a token transfer (selector 0x42842e0e) with no recovery.
- Ruled out: copies: no other address runs this code (dossier copies is empty).

### Questions

- Who holds the VIP and whitelist signing keys? Not shown on chain or in source, so no action is proposed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
