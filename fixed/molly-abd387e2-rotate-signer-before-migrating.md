---
id: molly-abd387e2-rotate-signer-before-migrating
format: 2
title: Molly presale stops if its signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the presale key's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  name: Molly
  code: verified
  code_url: https://etherscan.io/address/0xabd387e20ab59fe2f966c2a01019510da40cb9ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17ed15ea125055e0234a0022f05a1d942d489877'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Replace the presale key with setPresaleAddress before its account moves to real code, if the presale is
  ever reopened.
evidence_level: source
checks:
- id: name
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  line: 1382
  has: contract Molly is ERC721, Ownable {
  says: the verified contract is named Molly
  for:
  - name
- id: phase
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  line: 1510
  has: workflow == WorkflowStatus.Presale,
  says: presaleMint requires the presale phase
  for:
  - evidence-1
  - what
- id: keyarg
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  line: 1516
  has: presaleAddress,
  says: presaleMint validates the signature against the stored presale key
  for:
  - evidence-1
  - what
- id: recover
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  line: 1456
  has: address signer = messageHash.toEthSignedMessageHash().recover(_s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  line: 1458
  has: if( _addr == signer ) {
  says: the recovered address must equal the presale key
  for:
  - evidence-1
  - justification
  - what
- id: setkey
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  lines:
  - 1647
  - 1649
  has: function setPresaleAddress(address _newAddress) public onlyOwner {
  says: the owner can replace the presale key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setpresale
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  lines:
  - 1613
  - 1615
  has: function setUpPresale() external onlyOwner {
  says: the owner can reopen the presale phase
  for:
  - evidence-2
  - what
- id: setcap
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  lines:
  - 1629
  - 1631
  has: function setMaxPresale( uint256 _amount ) external onlyOwner {
  says: the owner can raise the presale cap
  for:
  - evidence-2
  - what
- id: cap
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  line: 1530
  has: presaleCount + amount <= MAX_PRESALE,
  says: presale mints are capped by MAX_PRESALE
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  file: Molly.sol
  lines:
  - 1428
  - 1431
  has: payable( wallet ).transfer( _balance );
  says: only the owner withdraws the contract's ETH, to the team's wallet
  for:
  - whose
- id: workflow
  call: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  fn: workflow()(uint8)
  is: 2
  says: the contract is in its public sale phase, not the presale
  for:
  - evidence-2
  - what
- id: count
  call: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  fn: presaleCount()(uint256)
  is: 1111
  says: 1,111 presale mints were made
  for:
  - evidence-2
  - what
- id: maxpre
  call: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  fn: MAX_PRESALE()(uint256)
  is: 1111
  says: the presale cap is 1,111
  for:
  - evidence-2
  - what
- id: owner
  call: '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  fn: owner()(address)
  is: '0x17ed15ea125055e0234a0022f05a1d942d489877'
  says: the owner who can reopen the presale and replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x17ed15ea125055e0234a0022f05a1d942d489877'
  min: 477
  says: the owner account has sent transactions and is live
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xabd387e20ab59fe2f966c2a01019510da40cb9ea'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abd387e2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Molly: presale needs a stored ECDSA key the owner can replace; dormant (public phase, presale
    cap used), the owner can reopen. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Molly: presale needs the stored ECDSA key; dormant (public phase, presale cap used), the owner can reopen and replace the key. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "ecb17266791583505e792a6f8a2b9fdaa60cff26a3fadd79c80eda3a7ebef421"
related: []
---

## What happens

Molly's presale mints NFTs only with an ECDSA signature from a presale key the owner sets. The path is dormant: the sale is public and all 1,111 presale mints are used, but the owner can reopen both and replace the key. A key moved to real code stops signing; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0xabd387e20ab59fe2f966c2a01019510da40cb9ea#code) needs the presale phase, then recovers the signature with ECDSA and compares it with the stored presale key.
- The [contract](https://etherscan.io/address/0xabd387e20ab59fe2f966c2a01019510da40cb9ea#readContract) is in its public phase with 1,111 of 1,111 presale mints used; its owner sets the phase, the cap and the key.

## Reviewer notes

### Mechanism

presaleMint (lines 1504-1540) requires workflow == Presale, then validateSignature (lines 1451-1463) hashes (this contract, msg.sender), recovers the signature with OpenZeppelin ECDSA.recover and compares the result with presaleAddress (slot 14, 0x3b0c...5946, an account with no code and nonce 0). It then checks a per-sender cap (maxPerWallet, 1) and the presale cap (presaleCount + amount <= MAX_PRESALE). At block 26,438,999 workflow is 2 (Sale), presaleCount equals MAX_PRESALE (1,111) and currentSupply equals maxSupply (4,444). The owner (an account with no code, nonce 477) can call setUpPresale, setMaxPresale, setMaxPerWallet and setPresaleAddress (lines 1613-1650), so the path can be reopened and its key replaced. presaleMint takes no payment and does not check maxSupply. Under EIP-8151 a presale key whose account has real code recovers nothing and ECDSA.recover reverts, so presale mints fail until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature only calls ECDSA.recover (lines 1451-1463).
- Ruled out: a mint path without a signature that replaces the presale: publicSaleMint, freeMint, forceMint, ownerMint and airdrop all require currentSupply + amount <= maxSupply, which is full (4,444 of 4,444) and has no setter.
- Ruled out: a rated issue: recovery goes through ecrecover with all gas, no fixed gas amount; the signature binds the minter's address and the presale is the team's own sale, which the owner can already close without migrating.
- Ruled out: funds at stake: the contract holds 0 ETH at the block; withdraw is owner-only and pays the stored wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
