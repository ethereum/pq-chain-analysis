---
id: mekadragons-8dd429c8-rotate-signer-before-migrating
format: 2
title: MekaDragons mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the owner can replace either signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  name: MekaDragons
  code: verified
  code_url: https://etherscan.io/address/0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbaabda55a4c7af05e10cf51e61ff14c723fc3530'
value:
  usd: 89
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the gift or presale signer with setGiftAddress or setPresaleAddress before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  file: contracts/MekaDragons.sol
  lines:
  - 91
  - 93
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signer is recovered with ECDSA and compared with a reference address
  for:
  - evidence-1
  - justification
  - what
- id: premint
  source: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  file: contracts/MekaDragons.sol
  lines:
  - 107
  - 131
  has: verifyAddressSigner(giftAddress, messageHash, signature)
  says: preMint checks the gift signer and has no workflow or window guard
  for:
  - evidence-1
  - what
- id: presale
  source: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  file: contracts/MekaDragons.sol
  lines:
  - 155
  - 163
  has: require(block.timestamp < saleStart, "Presale has ended.");
  says: presaleMint checks the presale signer and needs the presale phase before saleStart
  for:
  - evidence-1
  - what
- id: giftaddr
  storage: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  slot: '0x15'
  is: '0x000000000000000000000000ddba858ba06bbca4df4fcfd430d3813e36fe64a0'
  says: the stored gift signer is set
  for:
  - what
- id: workflow
  call: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  fn: workflow()(uint8)
  is: 1
  says: the workflow is Presale
  for:
  - what
- id: salestart
  call: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  fn: saleStart()(uint256)
  is: 1639090586
  says: the presale window ended on 2021-12-09
  for:
  - what
- id: reopen
  source: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  file: contracts/MekaDragons.sol
  lines:
  - 236
  - 239
  has: saleStart = block.timestamp + 24 hours;
  says: the owner's setUpPresale reopens the presale window for 24 hours
  for:
  - what
- id: setters
  source: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  file: contracts/MekaDragons.sol
  lines:
  - 265
  - 273
  has: function setGiftAddress(address _newAddress) public onlyOwner {
  says: the owner replaces the presale and gift signers
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  fn: owner()(address)
  is: '0xbaabda55a4c7af05e10cf51e61ff14c723fc3530'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xbaabda55a4c7af05e10cf51e61ff14c723fc3530'
  is: 84
  says: the owner is a key that has sent 84 transactions
  for:
  - evidence-2
  - justification
- id: split
  source: '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  file: '@openzeppelin/contracts/finance/PaymentSplitter.sol'
  lines:
  - 127
  - 138
  has: Address.sendValue(account, payment);
  says: the ETH held is paid out to the team's payees by release, without a signature
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd'
  is: 49500000000000000
  says: the contract holds 0.0495 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8dd429c8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MekaDragons 0x8dd429c8: preMint (gift signer) and the presale (presale signer) check two stored ECDSA
    signers, without code, with no ERC-1271 path; the live owner 0xbaab can replace either with setGiftAddress or
    setPresaleAddress. INFORMATIONAL PQ-17 migration notice, re-rated from LOW by its author. preMint is live (no
    phase, window, pause or supply guard; one claim per sender); the presale ended 2021-12-09 but setUpPresale reopens
    it; the public sale needs no signature at 0.05 ETH. Holds 0.0495 ETH for the team''s payees. Refuter agreed;
    no corrections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preMint (lines 107-131) and presaleMint (155-163) compare ECDSA recover with stored giftAddress/presaleAddress, owner-replaceable (265-273); state read: preMint live, presale closed"
  claims: "810ccd6fbd5e296558602df18ba5601456f456ad2dc4b39fc7b8cfbb00143f1a"
related: []
---

## What happens

Free mints (preMint) need an ECDSA signature from a stored gift signer; no phase guard closes this path, so it is live. The presale signer's path closed in December 2021 until the owner reopens it. A signer whose account takes real code stops working; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x8dd429c89ea42dcd59183a382b53ba5e5d3d2cdd#code) recovers the signer with ECDSA and compares it with the stored gift or presale address.
- The [owner](https://etherscan.io/address/0xbaabda55a4c7af05e10cf51e61ff14c723fc3530), a key that has sent 84 transactions, can replace either signer address.

## Reviewer notes

### Mechanism

verifyAddressSigner (lines 86-94) compares messageHash.toEthSignedMessageHash().recover(signature) with a reference address; no ERC-1271 branch. preMint (107-131) checks it against giftAddress (slot 21, 0xddba…64a0), with one claim per sender and no workflow, window or supply guard, so the path is live at the block. presaleMint (145-184) checks presaleAddress (slot 20, 0xdfc1…6a87) and needs workflow == Presale and block.timestamp < saleStart; workflow is 1 (Presale) but saleStart is 1,639,090,586 (2021-12-09), so it is closed; setUpPresale (onlyOwner) sets saleStart to now + 24 hours and reopens it. setGiftAddress and setPresaleAddress (onlyOwner, lines 265-273) replace the signers. The owner 0xbaab…3530 is an account with no code and nonce 84.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifyAddressSigner uses OpenZeppelin ECDSA recover only (lines 91-93).
- Ruled out: unset or contract signers: both stored signer addresses have no code and nonce 0 at the block; who holds them is not shown on chain.
- Ruled out: a direct path for the same act: public sale (publicSaleMint) is open without a signature at 0.05 ETH, as workflow is neither SoldOut nor Paused and saleStart has passed; free mints have none except the owner's forceMint to itself.
- Ruled out: funds locked by the signers: the 0.0495 ETH held is the payees' and leaves through PaymentSplitter release, which needs no signature.
- Ruled out: a rated issue: the change breaks nothing here unless a signer moves its account to real code; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
