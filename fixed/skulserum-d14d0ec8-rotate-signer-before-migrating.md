---
id: skulserum-d14d0ec8-rotate-signer-before-migrating
format: 2
title: Skul NFT claims stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop counting a signing key whose account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  name: SkulSerum
  code: verified
  code_url: https://etherscan.io/address/0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa08e124535f242487d55dcb139c5d666efa24702'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner call setSigner with a new key before the current signing key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  file: SkulSerum.sol
  line: 967
  has: return hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  file: SkulSerum.sol
  line: 976
  has: return extracted == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  file: SkulSerum.sol
  lines:
  - 947
  - 949
  has: function setSigner(address signer) external onlyOwner {
  says: the owner replaces the stored signer with setSigner
  for:
  - action
  - justification
  - what
- id: claimv
  source: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  file: SkulSerum.sol
  line: 2259
  has: verifySignature(signatures[i], nftIds[i], serumIds[i]);
  says: claim checks the signature for each NFT
  for:
  - evidence-1
  - what
- id: claimret
  source: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  file: SkulSerum.sol
  line: 2260
  has: skulNFT.transferFrom(address(this), msg.sender, nftIds[i]);
  says: claim sends the staked NFT back to the staker after the check
  for:
  - what
- id: owner
  call: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  fn: owner()(address)
  is: '0xa08e124535f242487d55dcb139c5d666efa24702'
  says: the owner that can call setSigner
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xa08e124535f242487d55dcb139c5d666efa24702'
  is: empty
  says: the owner is an account with no code, so it can send transactions
  for:
  - action
  - what
- id: signer
  storage: '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  slot: '0x5'
  is: '0x0000000000000000000000004e7d56b0bd436c86623ec13b0b06b0defde10d25'
  says: the stored signer, slot 5, is 0x4e7d56b0bd436c86623ec13b0b06b0defde10d25
  for:
  - what
- id: signercode
  code: '0x4e7d56b0bd436c86623ec13b0b06b0defde10d25'
  is: empty
  says: the stored signer has no code at the block
  for:
  - what
- id: nft
  call: '0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e'
  is: 1145
  says: the contract holds 1,145 Skul NFTs
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d14d0ec8, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Skul NFT claims stop if the signing key''s account takes real code. SkulSerum''s claim returns a
    staked Skul NFT to its staker when the signing key stored in the contract has signed. A signing key whose account
    takes real code stops counting; an EIP-7702 delegation keeps working. The owner can set a new key with setSigner.
    Have the owner call setSigner with a new key before the current signing key''s account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

SkulSerum's claim returns a staked Skul NFT to its staker when the signing key stored in the contract has signed. A signing key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can set a new key with setSigner.

## Evidence

- [claim](https://etherscan.io/address/0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e#code) recovers the signature with ECDSA and requires the result to equal the stored signer.
- The contract holds 1,145 Skul NFTs ([Skulourful](https://etherscan.io/token/0x3a987f099e7f1d0ca6403570a9d5a69b819f86ee?a=0xd14d0ec899cf2dbf30907b33b434ed0c7dd9c43e)).

## Reviewer notes

### Mechanism

claim (SkulSerum.sol, lines 2234-2262) calls verifySignature for each NFT. It hashes the contract, the caller, the NFT id, the serum id and a stored secret, recovers the signer with OpenZeppelin ECDSA (line 967) and requires it to equal _signer (line 976). _signer sits in storage slot 5 and is an account with no code. When ecrecover returns nothing, ECDSA reverts and claim fails. setSigner (lines 947-949) is onlyOwner; the owner is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getSigner and isAuthorizedSigner have none (lines 962-977).
- Ruled out: a direct path: a staked NFT leaves the contract through claim; the only other function that moves staked NFTs is the owner's burnStakedSkul, which sends them to a dead address (line 2287).
- Ruled out: the signing key's holder is not shown on chain; it has never sent a transaction, so the action goes to the owner who can replace it.
- Ruled out: use: the two calls in the last 90 days are ERC-1155 transfers (selector 0xf242432a), not claims; the study's table shows claim recoveries of this one signer up to block 19,103,970. The contract is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
