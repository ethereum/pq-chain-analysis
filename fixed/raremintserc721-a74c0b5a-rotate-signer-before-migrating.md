---
id: raremintserc721-a74c0b5a-rotate-signer-before-migrating
format: 2
title: Raremints presale signer, the owner, must act before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures and withdrawal stop if the owner account takes real code; it can hand over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa74c0b5adea01df5a43a6c6b5e012dc8ed5d2687'
  name: RaremintsERC721
  code: verified
  code_url: https://etherscan.io/address/0x3760415893f05e8009bf7d8f7817fdd94674a8f5#code
  proxy_of: '0x3760415893f05e8009bf7d8f7817fdd94674a8f5'
  copies: 143
  family: 1ebc9edeaedee4a781bf5692c1b3bf0f
value:
  usd: 18046
  whose: operator
  basis: held
activity:
  txs_90d: 36
impact: funds-locked
action: Withdraw the ETH and transfer ownership to a key that stays a plain account before moving the owner's account
  to real code.
evidence_level: source
checks:
- id: presale
  source: '0x3760415893f05e8009bf7d8f7817fdd94674a8f5'
  file: contracts/RaremintsERC721.sol
  lines:
  - 55
  - 58
  has: require(_verify(_hash(msg.sender), signature)
  says: presaleMint requires a valid signature
  for:
  - evidence-1
  - what
- id: verify
  source: '0x3760415893f05e8009bf7d8f7817fdd94674a8f5'
  file: contracts/RaremintsERC721.sol
  line: 70
  has: SignatureChecker.isValidSignatureNow(owner(), digest, signature)
  says: the signature is checked against the owner
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x3760415893f05e8009bf7d8f7817fdd94674a8f5'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 26
  - 34
  has: signer.staticcall(
  says: when ECDSA recovery is not the signer, the signer is asked through ERC-1271
  for:
  - what
- id: owner
  call: '0xa74c0b5adea01df5a43a6c6b5e012dc8ed5d2687'
  fn: owner()(address)
  is: '0xd12c6E1Ee11997d4f97f5F13F3060178A74Cd49E'
  says: the owner whose signature is accepted
  for:
  - justification
  - what
- id: ownercode
  code: '0xd12c6e1ee11997d4f97f5f13f3060178a74cd49e'
  is: empty
  says: the owner is a plain account at the block
  for:
  - what
- id: paused
  call: '0xa74c0b5adea01df5a43a6c6b5e012dc8ed5d2687'
  fn: _paused()(bool)
  is: 'false'
  says: the sale is not paused at the block
  for:
  - what
- id: transfer
  source: '0x3760415893f05e8009bf7d8f7817fdd94674a8f5'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 74
  - 76
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership, and so the signer role, to another account
  for:
  - action
  - justification
- id: withdraw
  source: '0x3760415893f05e8009bf7d8f7817fdd94674a8f5'
  file: contracts/RaremintsERC721.sol
  lines:
  - 152
  - 154
  has: require(payable(msg.sender).send(sent));
  says: the owner's withdraw sends the whole balance with a 2,300-gas send
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a74c0b5a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RaremintsERC721 presale signer is the owner (plain account) behind SignatureChecker: ERC-1271
    fallback asks the owner''s new code, which an EOA''s migration does not provide; withdraw is a 2,300-gas send
    (funds-locked if the new code refuses it); public mint stays open. The first author removed it on the fallback;
    I sent it back on the filed precedent (minter-66f7e3f2); now INFORMATIONAL PQ-17, second refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: presaleMint verifies against owner() via SignatureChecker (l.70), owner has no code, sale not paused, withdraw uses send (l.152-154)."
  claims: "420832e4e070dbd207ff5785311599768c1ddfb191b0b5f7e4f1c3421a4d89d7"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer is owner(), and the owner replaces itself by a direct transferOwnership, a plain onlyOwner call that recovers no signature (OwnableUpgradeable.sol 74-76, check transfer); withdraw is onlyOwner and sends with 2,300 gas to msg.sender (RaremintsERC721.sol 152-154, check withdraw), so the owner names its own payee, an account that takes the stipend."
related: []
---

## What happens

Presale minting accepts a signature from the owner, a plain account, and is open (not paused) now. If the owner's account takes real code, its signatures stop counting unless the new code answers ERC-1271. The owner's withdraw uses a 2,300-gas send, which the new code may refuse.

## Evidence

- [presaleMint](https://etherscan.io/address/0x3760415893f05e8009bf7d8f7817fdd94674a8f5#code) checks the signature against owner() with SignatureChecker.
- [withdraw](https://etherscan.io/address/0x3760415893f05e8009bf7d8f7817fdd94674a8f5#code) sends the whole balance to the owner with send.

## Reviewer notes

### Mechanism

presaleMint (lines 55-59) requires not paused and _verify, which calls SignatureChecker.isValidSignatureNow(owner(), ...). The helper recovers with ECDSA first; under EIP-8151 an owner account with real code is not recovered, so only an ERC-1271 answer from the new code counts. transferOwnership (OwnableUpgradeable 74-76) replaces the signer. withdraw (152-156) uses send to msg.sender, 2,300 gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 143 addresses run this code.
- Ruled out: ERC-1271 fallback exists (SignatureChecker 26-34) and keeps a prepared owner working, but the owner has no code today so it answers nothing.
- Ruled out: public mint() is also open (not paused, not presale), so buyers are not blocked; only presale mint is.
- Ruled out: an EIP-7702 delegation keeps recovering.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
