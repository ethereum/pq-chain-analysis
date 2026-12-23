---
id: thelittlesevolutioncontract-8d645286-rotate-signer-before-migrating
format: 2
title: Littles free mints and evolutions stop if the signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  name: TheLittlesEvolutionContract
  code: verified
  code_url: https://etherscan.io/address/0x8d64528676e437dc27a4ffe88a80141053c5e6f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4475f712004d52964644cdf54280d1d9e58ce378'
value:
  usd: 26
  whose: operator
  basis: held
activity:
  txs_90d: 131
impact: liveness
action: Replace the signing key with setAdmin before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  file: TheLittlesEvolutionContract.sol
  line: 2680
  has: return signedHash_.recover(signature_) == admin;
  says: a signature counts only when ECDSA recovers it to the stored admin
  for:
  - evidence-1
  - justification
  - what
- id: sigmint
  source: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  file: TheLittlesEvolutionContract.sol
  lines:
  - 2765
  - 2767
  has: _safeMint(msg.sender, amount_);
  says: freeMint mints only after the signature check
  for:
  - what
- id: sigevg
  source: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  file: TheLittlesEvolutionContract.sol
  line: 2793
  has: require(_isValidSignature(msgHash_, signature_), "Invalid signature");
  says: evolveGenesis requires the admin signature
  for:
  - what
- id: sigevl
  source: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  file: TheLittlesEvolutionContract.sol
  line: 2823
  has: require(_isValidSignature(msgHash_, signature_), "Invalid signature");
  says: evolveLittle requires the admin signature
  for:
  - what
- id: setadmin
  source: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  file: TheLittlesEvolutionContract.sol
  lines:
  - 2688
  - 2691
  has: admin = admin_;
  says: setAdmin, callable by the owner, replaces the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  fn: admin()(address)
  is: '0x464b01D24E1542FAbF96c22fB6ea4bC84bea96d3'
  says: the signing key at the block
  for:
  - notes
- id: admincode
  code: '0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  fn: owner()(address)
  is: '0x4475F712004D52964644cdF54280d1d9E58cE378'
  says: the owner that can call setAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4475f712004d52964644cdf54280d1d9e58ce378'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x4475f712004d52964644cdf54280d1d9e58ce378'
  is: 424
  says: the owner has sent 424 transactions
  for:
  - evidence-2
- id: paused
  call: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  fn: paused()(bool)
  is: false
  says: the signed functions are not paused
  for:
  - what
- id: supply
  call: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  fn: totalSupply()(uint256)
  is: 28542
  says: supply minted so far, below the cap
  for:
  - notes
- id: maxsupply
  call: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  fn: maxSupply()(uint256)
  is: 100000
  says: the supply cap
  for:
  - notes
- id: withdraw
  source: '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  file: TheLittlesEvolutionContract.sol
  line: 2740
  has: function withdraw() public nonReentrant onlyOwner {
  says: the ETH held is paid out by the owner to the team's partner addresses
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d64528676e437dc27a4ffe88a80141053c5e6f6'
  is: 14315800000000000
  says: the contract holds 0.0143158 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d645286, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheLittlesEvolutionContract: free mints, evolveGenesis and evolveLittle require OpenZeppelin
    ECDSA 4.7.3 recovery to the stored admin key, no ERC-1271; the owner, a plain account with 424 transactions,
    replaces it with setAdmin. LOW to INFORMATIONAL migration notice (PQ-17); not paused, path open. Refuter agrees;
    verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: free mints and evolutions require ECDSA recovery to the stored admin key (ecdsa, sigmint, sigevg, sigevl); the owner, a plain account, replaces it with setAdmin (setadmin, owner)"
  claims: "76a97038b69d81097eada217c15e3d8e428736982f0257f84683924e03650da9"
related: []
---

## What happens

Free mints and both evolve functions need a signature that ECDSA recovers to the stored admin key. If that key's account takes real code, every such call fails until the owner sets a new key; an EIP-7702 delegation keeps working. At the block the contract is not paused.

## Evidence

- The [verified source](https://etherscan.io/address/0x8d64528676e437dc27a4ffe88a80141053c5e6f6#code) accepts a signature only when it recovers to the stored admin key, which the owner can replace with setAdmin.
- The [owner](https://etherscan.io/address/0x4475f712004d52964644cdf54280d1d9e58ce378) is an account without code that has sent 424 transactions.

## Reviewer notes

### Mechanism

freeMint (lines 2757-2770), evolveGenesis (2779-2802) and evolveLittle (2811-2835) hash their arguments with the caller and call _isValidSignature (2678-2681), which applies the EIP-191 prefix and requires that OpenZeppelin 4.7.3 ECDSA.recover (ecrecover, all gas forwarded) returns the stored admin. setAdmin (2688-2693, onlyOwner) replaces admin. Guards read at the block: paused is false, totalSupply 28,542 below maxSupply 100,000, countFreeMintPerAddress 1,000, _minNonce (slot 20) is 0 and the nonce is chosen by the signer. The admin key 0x464b...96d3 has no code and nonce 0 (a key that never sent a transaction is presumed live). The owner 0x4475...e378 has no code and nonce 424. The source comments call the signature a server signature, so the key is the team's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path for the signer: _isValidSignature uses only OpenZeppelin 4.7.3 ECDSA.recover (line 2680); there is no SignatureChecker or isValidSignature call.
- Ruled out: a direct path for the same act: no owner or admin function mints or evolves for a user without a signature, so this is not a signed shortcut beside a direct call.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with all gas forwarded (line 667).
- Ruled out: a signature checked later by another party: each signature is checked in the same call that uses it.
- Ruled out: the msg.sender == tx.origin and no-code gate on the signed functions (line 2631) is not filed on its own.
- Ruled out: recent use: the latest traced transactions to this address are approval calls and a delegation redemption, not signed mints or evolutions; the dossier's table shows its last recoveries at block 21,481,742.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
