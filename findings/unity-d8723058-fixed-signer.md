---
id: unity-d8723058-fixed-signer
format: 2
title: 55Unity presale mints fail if reopened after the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The presale is over; if reopened, minters need a fixed key's signature and cannot make that key vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  name: Unity
  code: verified
  code_url: https://etherscan.io/address/0xd8723058f2b456484e3cde4ccfaea903116fa9e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26ac68037c202b8ac2d1cfcc487651dad41b68e0'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Run any new presale before the signer's account takes real code, or sell in the public window, which needs
  no signature.
evidence_level: source
checks:
- id: pre
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1322
  - 1332
  has: external payable onlyValidAccess(_v, _r, _s)
  says: the minter sends the presale mint with the signature
  for:
  - evidence-1
  - what
- id: modifier
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1316
  - 1319
  has: require(isValidAccessMessage(msg.sender, _v, _r, _s)
  says: the signature must name the caller
  for:
  - evidence-1
  - what
- id: compare
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1429
  - 1432
  has: return signerRole == ecrecover(
  says: the recovered signer must be signerRole
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1307
  - 1313
  has: signerRole = _signerRole;
  says: the constructor sets the key, the one write to it in the source
  for:
  - justification
  - what
- id: name
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  line: 1307
  has: ERC721A("55Unity", "55Unity")
  says: the collection is 55Unity
  for:
  - what
- id: win
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  line: 1323
  has: block.timestamp <= preSaleWindowCloses
  says: a presale mint must fall in the window
  for:
  - justification
- id: pay
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  line: 1345
  has: require(msg.value >= cost * quantity
  says: minters pay for the tokens
  for:
  - whose
- id: wd
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1445
  - 1454
  has: function withdrawMoney() external onlyOwner nonReentrant
  says: the owner takes the proceeds out
  for:
  - whose
- id: public
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1334
  - 1340
  has: function mintPublicSale(uint256 quantity) external payable
  says: the public mint takes no signature
  for:
  - action
- id: setmax
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1385
  - 1388
  has: maxSupply = _maxPublicSupply;
  says: the owner sets the cap
  for:
  - what
- id: unpause
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1390
  - 1392
  has: paused = _state;
  says: the owner sets the pause
  for:
  - what
- id: setwin
  source: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  file: Unity.sol
  lines:
  - 1394
  - 1399
  has: preSaleWindowCloses= _preSaleWindowCloses;
  says: the owner sets the windows
  for:
  - action
  - what
- id: sup
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  fn: totalSupply()(uint256)
  is: 3000
  says: 3,000 are minted
  for:
  - evidence-2
  - what
- id: capnow
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  fn: maxSupply()(uint256)
  is: 3000
  says: the cap is 3,000
  for:
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - what
- id: closes
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  fn: preSaleWindowCloses()(uint256)
  is: 1645974000
  says: the presale window closed in February 2022
  for:
  - notes
- id: c1
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  data: '0x37da577c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001387'
  from: '0x26ac68037c202b8ac2d1cfcc487651dad41b68e0'
  is: 0x
  says: the owner's call that raises the cap succeeds
  for:
  - what
- id: c2
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  data: '0x02329a290000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26ac68037c202b8ac2d1cfcc487651dad41b68e0'
  is: 0x
  says: the owner's call that lifts the pause succeeds
  for:
  - what
- id: c3
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  data: '0x27a81180000000000000000000000000000000000000000000000000000000006afc002000000000000000000000000000000000000000000000000000000000713070c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26ac68037c202b8ac2d1cfcc487651dad41b68e0'
  is: 0x
  says: the owner's call that sets a new window succeeds
  for:
  - what
- id: key
  call: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  fn: signerRole()(address)
  is: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  says: the signer at the block
  for:
  - notes
- id: keycode
  code: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: used
  tx: '0x983bf3f23d35db0d3bf13f31d962c5b8398cbe5e5be6550a4c2aad874b860309'
  to: '0xd8723058f2b456484e3cde4ccfaea903116fa9e4'
  ok: true
  says: a presale mint of February 2022 went through
  for:
  - evidence-2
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
- who: r-d8723058, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: Evidence 2 dates the mint to March 2022. Its block, 14,284,952, has timestamp 1645921352:
    27 February 2022, 00:22 UTC. The presale window read in that block closed on 27 February 15:00 UTC, so no presale
    mint under it could be from March. It should say February 2022; justification: ''nothing can ... make vouch''
    is too strong: under the amended text the key''s own account code can vouch; it is the minters who cannot make
    it do so, as What happens says. For example: ''The presale is over; (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on a date and on the justification''s wording; both corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on a date and on the justification's wording; both corrected"
  claims: "c42fa3854e826ca99b008aaf373498b7073ca8275f05238d11596b746c04e652"
related: []
---

## What happens

55Unity sells presale NFTs to callers who submit a signature of one key, set at deployment. The presale is dormant: 3,000 of 3,000 are minted and it is paused, but the owner can raise the cap and reopen it. If the key has real code then, presale mints fail: minters cannot make it vouch.

## Evidence

- [mintPreSale](https://etherscan.io/address/0xd8723058f2b456484e3cde4ccfaea903116fa9e4#code) reverts unless the signature over the caller recovers to signerRole.
- [A presale mint](https://etherscan.io/tx/0x983bf3f23d35db0d3bf13f31d962c5b8398cbe5e5be6550a4c2aad874b860309) went through in February 2022; the [cap](https://etherscan.io/address/0xd8723058f2b456484e3cde4ccfaea903116fa9e4#readContract) is reached.

## Reviewer notes

### Mechanism

mintPreSale (Unity.sol lines 1322-1332) carries the onlyValidAccess modifier (1316-1319), which calls isValidAccessMessage (1429-1432): ecrecover over this address and the caller must give signerRole. signerRole is written in the constructor (1309) and by no function. The minter is the caller, so the signer cannot send the mint for it, and the minter cannot make the signer vouch: third-party.

State: dormant. The presale window closed in February 2022, the contract is paused and totalSupply equals maxSupply, 3,000. The owner, an account without code that has sent 355 transactions, can undo each: setMaxSupply (1385-1388), pause (1390-1392) and setWindows (1394-1399) all succeed from it at the block. mintPublicSale (1334-1340) needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: signerRole has one write, in the constructor; not a proxy.
- Ruled out: closed for good: the cap, the pause and the dates are all the owner's to change.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: locked funds: withdrawMoney is the owner's and needs no signature; the balance is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
