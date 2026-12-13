---
id: bfparty-964099b0-rotate-signer-before-migrating
format: 2
title: BFParty mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: User mints stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  name: BFParty
  code: verified
  code_url: https://etherscan.io/address/0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ec9a9a67c80daddfbcbebc7a152496c25bd3a03'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  file: contracts/BFParty.sol
  lines:
  - 112
  - 116
  has: hashTransaction(msg.sender, "PM").recover(signature)
  says: publicMint requires the recovered address to equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: recoverwm
  source: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  file: contracts/BFParty.sol
  lines:
  - 127
  - 131
  has: hashTransaction(msg.sender, "WM").recover(signature)
  says: whitelistMint requires the recovered address to equal signerAddress
  for:
  - evidence-1
- id: recoverfm
  source: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  file: contracts/BFParty.sol
  lines:
  - 142
  - 146
  has: hashTransaction(msg.sender, "FM").recover(signature)
  says: freeMint requires the recovered address to equal signerAddress
  for:
  - evidence-1
- id: setter
  source: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  file: contracts/BFParty.sol
  lines:
  - 33
  - 35
  has: signerAddress = newAddress;
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: require(owner() == _msgSender()
  says: onlyOwner checks the caller, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: cap
  source: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  file: contracts/BFParty.sol
  line: 13
  has: uint16 constant MAX_SUPPLY = 8888;
  says: the supply cap is 8,888
  for:
  - what
- id: owner
  call: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  fn: owner()(address)
  is: '0x2ec9a9a67c80daddfbcbebc7a152496c25bd3a03'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  fn: signerAddress()(address)
  is: '0x2ec9a9a67c80daddfbcbebc7a152496c25bd3a03'
  says: the signer at the block is the owner's address
  for:
  - action
  - what
- id: signercode
  code: '0x2ec9a9a67c80daddfbcbebc7a152496c25bd3a03'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: supply
  call: '0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4'
  fn: totalSupply()(uint256)
  is: '975'
  says: 975 tokens are minted, below the cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-964099b0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''Minting is open'' omits that signed minting is dormant (all recorded recoveries by
    the old signer, last July 2022, none by the current signer); the card should state the dormancy and that the
    owner could restart it'
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept. The refuter asked to call signed minting dormant because the last recovery was in July 2022;
    no flag, window or cap closes the signed mints (975 of 8,888, no sale flag), and activity never decides a card,
    so ''open'' stands.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: publicMint, whitelistMint and freeMint each require the recovered address to equal signerAddress, the signer is the owner (a live account without code), setSignerAddress is onlyOwner, and totalSupply 975 is below the constant cap of 8,888 with no sale flag closing the path."
  claims: "958563aea45d7167b85d7ec73fed2f27a284b55554a657f8f1fe9448ed7d1711"
related: []
---

## What happens

BFParty is an NFT that users mint only with an ECDSA signature from one stored signer, which is also the owner. Minting is open: 975 of 8,888 tokens are minted. If the signer's account takes real code, user mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [publicMint, whitelistMint and freeMint](https://etherscan.io/address/0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4#code) require the recovered address to equal signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x964099b09212e732f1f73d0aa4a8162c4dfd0ca4#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

publicMint, whitelistMint and freeMint (BFParty.sol lines 108-153) hash the sender with a mint type, recover the signer with OpenZeppelin ECDSA (ecrecover) and require it to equal signerAddress, then enforce per-sender quotas, price and the 8,888 supply cap. There is no sale flag. setSignerAddress (lines 33-35) is onlyOwner; onlyOwner checks msg.sender, so the owner keeps that power even after its own account takes real code. At the block the signer and the owner are the same EOA 0x2ec9a9a6..., with no code and nonce 14. ownerMint (lines 90-92) lets the owner mint without a signature; users have no unsigned mint path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the three mint functions use only ECDSA recover (lines 112-116, 127-131, 142-146).
- Ruled out: a closed sale: there is no pause or sale flag, and totalSupply is 975 below the 8,888 cap.
- Ruled out: an unsigned path for users: only ownerMint mints without a signature, and only the owner can call it.
- Ruled out: a signature held and rechecked later by another party: a mint signature lets its own holder mint once; nothing is owed on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
