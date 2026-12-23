---
id: goingnuts-0e5674c9-rotate-signer-before-migrating
format: 2
title: GoingNuts presale signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the signer takes real code; the owner can replace the signer
  key at any time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  name: GoingNuts
  code: verified
  code_url: https://etherscan.io/address/0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff8ccc3de30bcba44b3665ded9553c31c486871b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the presale signer with setOwnerSigner, from the owner, before that signer's account takes real
  code.
evidence_level: source
checks:
- id: presale
  source: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  file: src/contracts/GoingNuts.sol
  line: 102
  has: isSenderAllowlisted(nutsNumber, _signature)
  says: presale mints are guarded by the allowlist signature check
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  file: src/contracts/Allowlist.sol
  lines:
  - 22
  - 26
  has: '"Signature not equal to ownerSigner"'
  says: the recovered address must equal the stored ownerSigner
  for:
  - evidence-1
  - what
- id: verify
  source: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  file: src/contracts/Allowlist.sol
  line: 52
  has: return ECDSA.recover(digest,_signature);
  says: the signature is recovered with ECDSA and nothing else is asked
  for:
  - evidence-1
  - justification
  - what
- id: recoverlib
  source: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - justification
  - what
- id: setter
  source: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  file: src/contracts/Allowlist.sol
  line: 39
  has: function setOwnerSigner(address _ownerSigner) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: reopen
  source: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  file: src/contracts/SalesActivation.sol
  line: 88
  has: function setPreSalesTime(uint256 _startTime, uint256 _endTime)
  says: the presale window is set by the owner
  for:
  - what
- id: publicmint
  source: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  file: src/contracts/GoingNuts.sol
  line: 121
  has: function mint(uint256 nutsNumber) public payable isPublicSalesActive {
  says: the public mint takes no signature
  for:
  - what
- id: signer
  call: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  fn: ownerSigner()(address)
  is: '0xD61Ef5E84a9e9dba626BF0369cabA4C5D8067c05'
  says: the stored presale signer
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xd61ef5e84a9e9dba626bf0369caba4c5d8067c05'
  is: empty
  says: the signer is an account with no code
  for:
  - evidence-1
- id: owner
  call: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  fn: owner()(address)
  is: '0xff8cCc3dE30bcBa44B3665DED9553C31C486871b'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xff8ccc3de30bcba44b3665ded9553c31c486871b'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xff8ccc3de30bcba44b3665ded9553c31c486871b'
  min: 101
  says: the owner account has sent at least 101 transactions
  for:
  - evidence-2
- id: presaleend
  call: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  fn: preSalesEndTime()(uint256)
  is: 1662991200
  says: the presale window ended at 1662991200 (12 September 2022)
  for:
  - what
- id: presaleoff
  call: '0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145'
  fn: isPreSalesActivated()(bool)
  is: false
  says: the presale is not active at the block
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
- who: r-0e5674c9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GoingNuts presale signer must be rotated before its account takes real code. GoingNuts sells NFTs
    at a presale price to buyers whose quantity one stored signer key signs with ECDSA. A signer whose account takes
    real code stops counting; an EIP-7702 delegation keeps working. The presale ended in 2022 and the owner can
    reopen it; the public mint needs no signature. Replace the presale signer with setOwnerSigner, from the owner,
    before that signer''s account takes real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

GoingNuts sells NFTs at a presale price to buyers whose quantity one stored signer key signs with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The presale ended in 2022 and the owner can reopen it; the public mint needs no signature.

## Evidence

- [Presale mints](https://etherscan.io/address/0x0e5674c9b0cd111fcdbb9a04caa30fb457da6145#code) need a signature that ECDSA recovers to the stored signer, which is an account with no code.
- The [owner](https://etherscan.io/address/0xff8ccc3de30bcba44b3665ded9553c31c486871b) replaces the signer with setOwnerSigner; its account has no code and has sent 101 transactions.

## Reviewer notes

### Mechanism

presale (GoingNuts.sol line 102) is guarded by isSenderAllowlisted, which calls check(quantity, msg.sender, signature) and requires the result to equal ownerSigner (Allowlist.sol lines 22-26). check recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (line 52), which calls ecrecover and reverts on a zero result; there is no ERC-1271 branch. setOwnerSigner (line 39) is onlyOwner. The presale window (preSalesEndTime) passed in September 2022; setPreSalesTime is onlyOwner and can reopen it. Public mint (line 121) needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: Allowlist.sol has none and the OpenZeppelin ECDSA library only calls ecrecover.
- Ruled out: a closed-for-good path: the presale window ended but setPreSalesTime is onlyOwner and the owner account is live (101 transactions), so it can be reopened.
- Ruled out: a direct path without a signature: the public mint needs none, but it costs 0.08 ether per NFT instead of the presale 0.05, so a buyer losing a presale signature pays more rather than being locked out.
- Ruled out: the contract holds no ETH or tokens at the block, so no funds are at risk here; who the allowlisted presale buyers are is not shown by a read I can make.
- Ruled out: who holds the key of the signer account is not shown by the chain; the card does not say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
