---
id: metamiss-74743e67-rotate-signer-before-migrating
format: 2
title: MetaMiss presale stops if its signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  name: MetaMiss
  code: verified
  code_url: https://etherscan.io/address/0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x799cd72d86a6aa46876c2689a13637cbe6ae89da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new signer with setOwnerSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  file: src/contracts/Allowlist.sol
  line: 52
  has: return ECDSA.recover(digest,_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  file: src/contracts/Allowlist.sol
  lines:
  - 22
  - 25
  has: check(_quantity, msg.sender, _signature) ==
  says: the recovered address must equal the stored ownerSigner
  for:
  - evidence-1
  - what
- id: presale
  source: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  file: src/contracts/MetaMiss.sol
  line: 123
  has: isPreSalesActive isSenderAllowlisted(missNumber, _signature)
  says: presale runs only inside the presale window and with that signature check
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  file: src/contracts/Allowlist.sol
  line: 39
  has: function setOwnerSigner(address _ownerSigner) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - justification
- id: signeris
  call: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  fn: ownerSigner()(address)
  is: '0xD61Ef5E84a9e9dba626BF0369cabA4C5D8067c05'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xd61ef5e84a9e9dba626bf0369caba4c5d8067c05'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  fn: owner()(address)
  is: '0x799CD72D86A6AA46876C2689A13637Cbe6ae89da'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x799cd72d86a6aa46876c2689a13637cbe6ae89da'
  is: empty
  says: the owner is an ordinary account, not a contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presaleend
  call: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  fn: preSalesEndTime()(uint256)
  is: '1648749599'
  says: the presale window ended on 31 March 2022
  for:
  - what
- id: presaleoff
  call: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  fn: isPreSalesActivated()(bool)
  is: 'false'
  says: the presale is closed at the block
  for:
  - what
- id: reopen
  source: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  file: src/contracts/SalesActivation.sol
  lines:
  - 74
  - 77
  has: function setPreSalesTime(uint256 _startTime, uint256 _endTime)
  says: the owner can set a new presale window
  for:
  - evidence-2
  - what
- id: publicon
  call: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  fn: isPublicSalesActivated()(bool)
  is: 'true'
  says: public minting is open at the block
  for:
  - what
- id: mint
  source: '0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4'
  file: src/contracts/MetaMiss.sol
  line: 140
  has: function mint(uint256 missNumber) public payable isPublicSalesActive {
  says: mint needs no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-74743e67, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MetaMiss presale stops if its signer moves its account to real code. MetaMiss''s presale mints need
    a signature from a stored signer key, checked with ECDSA. If that account takes real code, its signatures stop
    counting; an EIP-7702 delegation keeps working. The presale closed in 2022; the owner can reopen it, and public
    minting is open. Set a new signer with setOwnerSigner before the current signer''s account takes real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

MetaMiss's presale mints need a signature from a stored signer key, checked with ECDSA. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale closed in 2022; the owner can reopen it, and public minting is open.

## Evidence

- [presale](https://etherscan.io/address/0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4#code) accepts a buyer only if the ECDSA-recovered address equals the stored signer.
- [setPreSalesTime](https://etherscan.io/address/0x74743e67c55a8ef5bcb4db7d81f57eb2c7feaad4#code) lets the owner, an ordinary account, reopen the presale.

## Reviewer notes

### Mechanism

presale (MetaMiss.sol line 123) is gated by isPreSalesActive and isSenderAllowlisted, which requires check(quantity, msg.sender, signature) == ownerSigner (Allowlist.sol lines 22-25). check recovers with OpenZeppelin ECDSA.recover (line 52), which calls ecrecover and has no ERC-1271 branch. setOwnerSigner (line 39) lets the owner replace ownerSigner. The owner is an account with no code and 860 transactions at the block; the signer has no code and has sent none. The presale window ended at 1648749599; setPreSalesTime (SalesActivation.sol line 74, onlyOwner) can open a new window. mint (line 140) is open to anyone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: check and ECDSA.recover have none.
- Ruled out: path closed for good: the presale window is over, but the owner can set a new one with setPreSalesTime, so the path is dormant, not closed.
- Ruled out: direct path: public mint is open at the same price, so buyers do not need the presale; the signed path stays the only one that checks the signer, and is dormant.
- Ruled out: breaks with nobody migrating: nothing here fails under the change alone; the only transaction in the 90 days (selector 0xa22cb465, setApprovalForAll) does not use the signature.
- Ruled out: a signature held and acted on by another party and rechecked later: the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
