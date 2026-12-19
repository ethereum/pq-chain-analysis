---
id: richshibaguild-99ba1353-rotate-signer-before-migrating
format: 2
title: Free mint stops if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the owner can replace the key with setFreemint
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  name: RichShibaGuild
  code: verified
  code_url: https://etherscan.io/address/0x99ba1353aaef023f1f24d0d32ed586fd69548982#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2fbee863474becbe958f7ee66f8cc377db515247'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setFreemint to replace the signer key before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  file: contracts/Test.sol
  line: 59
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with a reference address
  for:
  - evidence-1
  - justification
  - what
- id: freemint
  source: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  file: contracts/Test.sol
  line: 79
  has: freeMintAddress,
  says: freeMint compares the recovered address with freeMintAddress
  for:
  - evidence-1
  - what
- id: setter
  source: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  file: contracts/Test.sol
  line: 174
  has: function setFreemint(address newFreemint) public onlyOwner {
  says: only the owner replaces the stored free-mint key
  for:
  - action
  - evidence-2
  - justification
- id: pause-in-mint
  source: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  file: contracts/Test.sol
  line: 75
  has: 'require(paused == false, "RichShibaGuild: Contract Paused");'
  says: freeMint requires the contract not to be paused
  for:
  - what
- id: unpause
  source: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  file: contracts/Test.sol
  line: 146
  has: function unpauseSale() external onlyOwner {
  says: the owner can lift the pause
  for:
  - what
- id: signer-slot
  storage: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  slot: '0x12'
  is: '0xf0105d5c34ce8a84df3551474a022ddc7fd19e28'
  says: storage slot 18 holds the free-mint key, 0xf0105d5c34ce8a84df3551474a022ddc7fd19e28
  for:
  - evidence-1
  - what
- id: signer-nocode
  code: '0xf0105d5c34ce8a84df3551474a022ddc7fd19e28'
  is: empty
  says: the free-mint key is an account without code at the block
  for:
  - what
- id: owner
  call: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  fn: owner()(address)
  is: '0x2fbee863474becbe958f7ee66f8cc377db515247'
  says: the owner who can replace the key and unpause
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x2fbee863474becbe958f7ee66f8cc377db515247'
  is: empty
  says: the owner is an account without code, so it can call the owner functions
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0x99ba1353aaef023f1f24d0d32ed586fd69548982'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - what
- id: owner-live
  nonce: '0x2fbee863474becbe958f7ee66f8cc377db515247'
  is: 15
  says: the owner account has sent 15 transactions at the block
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-99ba1353, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Free mint stops if its signer key''s account moves to real code. RichShibaGuild''s free mint needs
    a signature from one stored key, which the contract recovers with ECDSA. If that key''s account moves to real
    code, its signature stops counting; an EIP-7702 delegation keeps working. Minting is paused now; the owner can
    unpause. Have the owner call setFreemint to replace the signer key before that key''s account takes real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

RichShibaGuild's free mint needs a signature from one stored key, which the contract recovers with ECDSA. If that key's account moves to real code, its signature stops counting; an EIP-7702 delegation keeps working. Minting is paused now; the owner can unpause.

## Evidence

- [freeMint](https://etherscan.io/address/0x99ba1353aaef023f1f24d0d32ed586fd69548982#code) requires a signature that recovers to the stored free-mint key.
- [setFreemint](https://etherscan.io/address/0x99ba1353aaef023f1f24d0d32ed586fd69548982#code) lets the owner, a live account, replace that key.

## Reviewer notes

### Mechanism

freeMint (Test.sol lines 74-94) requires verifyAddressSigner(freeMintAddress, hashMessage(max, msg.sender), signature), which compares the stored freeMintAddress (storage slot 18) with the ECDSA recovery of the signature (lines 52-60). There is no ERC-1271 branch. setFreemint (line 174, onlyOwner) replaces freeMintAddress; the owner is an EOA with nonce 15. The signer key is an EOA with no code and nonce 0. Both freeMint and publicSaleMint require paused == false; paused is true at the block and unpauseSale (onlyOwner) can lift it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifyAddressSigner only compares the recovered address (lines 52-60).
- Ruled out: a path closed for good: the owner is an account without code and can call unpauseSale and setFreemint (lines 146, 174).
- Ruled out: a direct mint that skips the signature: reserveTokens (canReserveToken addresses) and airdrop (owner) mint without it, so only the signed free mint depends on the key (lines 113, 124).
- Ruled out: a proxy or an upgrade path: the facts read upgradeable no and no proxy; copies: none.
- Ruled out: no recovery by this address in the dossier's traces (scan.window and scan.recovered empty); its only call in 90 days is a setApprovalForAll, so the signed path was not used in that period.
- Ruled out: the contract holds no ETH at the block (Multicall3 getEthBalance is 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
