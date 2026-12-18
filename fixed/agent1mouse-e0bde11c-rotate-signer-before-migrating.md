---
id: agent1mouse-e0bde11c-rotate-signer-before-migrating
format: 2
title: AGENT1 Mouse refuses mark signatures once its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  name: AGENT1Mouse
  project: creebank
  code: verified
  code_url: https://etherscan.io/address/0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa4d122232adaeaf0372572917d07714de08ffeff'
value:
  usd: 463
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signing key with setSigningAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  file: Agent1Mouse.sol
  line: 361
  has: return signingAddress == ECDSA.recover(messageHash, signature);
  says: the signature counts only when ECDSA recovers the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: markcheck
  source: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  file: Agent1Mouse.sol
  line: 247
  has: require(verifySignature(_timestamp, data, signature), "Mark unverified or expired");
  says: mark requires the signature check to pass
  for:
  - evidence-1
  - what
- id: markmove
  source: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  file: Agent1Mouse.sol
  line: 252
  has: _update(owner(), tokenID, address(0));
  says: mark then moves the token to the owner
  for:
  - what
- id: setter
  source: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  file: Agent1Mouse.sol
  lines:
  - 90
  - 92
  has: function setSigningAddress(address newSigningAddress) external onlyOwner
  says: the owner can replace the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  fn: owner()(address)
  is: '0xa4d122232adaeaf0372572917d07714de08ffeff'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  nonce: '0xa4d122232adaeaf0372572917d07714de08ffeff'
  min: 23
  says: the owner account has sent transactions and is live
  for:
  - evidence-2
  - justification
- id: signer
  call: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  fn: getSigningAddress()(address)
  from: '0xa4d122232adaeaf0372572917d07714de08ffeff'
  is: '0x8a36df0d23511b45bfce80f3a08d0fe285ea07c7'
  says: the stored signing address at the block
  for:
  - evidence-1
- id: signercode
  code: '0x8a36df0d23511b45bfce80f3a08d0fe285ea07c7'
  is: empty
  says: the signing address has no code at the block
  for:
  - evidence-1
- id: systemtransfer
  source: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  file: Agent1Mouse.sol
  lines:
  - 256
  - 259
  has: function systemTransfer(uint256 tokenID) external onlyOwner
  says: the owner can move any token to itself without a signature
  for:
  - evidence-2
- id: withdraw
  source: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  file: Agent1Mouse.sol
  lines:
  - 330
  - 333
  has: function withdraw() external onlyOwner
  says: the ETH it holds (mint and mark payments) goes only to the owner
  for:
  - whose
- id: team
  source: '0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100'
  file: Agent1Mouse.sol
  line: 22
  has: https://creebank.org
  says: the verified source names creebank.org as its site
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0bde11c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Agent1Mouse mark() trusts one stored signing key replaceable by the live owner with setSigningAddress;
    mark moves the token to the owner (not a burn) and the owner can do the same with systemTransfer. PQ-17, INFORMATIONAL
    (re-rated from LOW). Team from the creebank.org source comment. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mark requires verifySignature (Agent1Mouse.sol:247), which compares ECDSA.recover with stored signingAddress (line 361); setSigningAddress (90-92, onlyOwner) rotates it; node reads match"
  claims: "a5b573e526aead7d939ada8f8cac2bd23c4ccb45aaf39c41b658abce9e479ff6"
related: []
---

## What happens

Its mark function needs an ECDSA signature from one stored signing key, and then moves the named mouse NFT to the contract owner. If that key's account moves to real code, mark fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mark](https://etherscan.io/address/0xe0bde11cfe2fde4dc66fdbd8e047125f404ee100#code) accepts a signature only when ECDSA recovers the stored signing address, which has no code at this block.
- The [owner](https://etherscan.io/address/0xa4d122232adaeaf0372572917d07714de08ffeff) can replace that key with setSigningAddress, and can move any mouse to itself with systemTransfer, no signature needed.

## Reviewer notes

### Mechanism

mark (Agent1Mouse.sol lines 235-253) takes a signature over the nonce, an expiry block, the token id, the price and the caller, checks it in verifySignature (lines 340-362), which hashes the data as an Ethereum signed message and compares ECDSA.recover with the stored signingAddress (line 361), then requires the contract nonce and increments it, and calls _update(owner(), tokenID, address(0)), which moves the token to the owner. setSigningAddress (lines 90-92, onlyOwner) replaces the key. At block 26,438,999 the owner is the EOA 0xa4d1...ffeff (no code, nonce 23), the signing address is 0x8a36...07c7 (no code, nonce 0, presumed live), 49 tokens are minted, and nonce() is 10,001, its value at deployment (line 44). systemTransfer (lines 256-259, onlyOwner) does the same move without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifySignature calls only OpenZeppelin ECDSA.recover (line 361).
- Ruled out: a closed path: mark has no pause flag; its guards are the paid price, an existing token, an expiry block the signer chooses and the nonce, which the owner can also set (setNonce); 49 tokens exist.
- Ruled out: a rated issue: no fixed gas is given to the precompile (a library call), and no signature held by another party is checked later; the dossier lists no replays.
- Ruled out: the one transaction in the 90 days before the block (0xa2ac5b24...) is a Multicall3 tryAggregate call, not a call to mark, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
