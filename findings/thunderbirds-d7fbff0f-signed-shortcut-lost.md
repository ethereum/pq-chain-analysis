---
id: thunderbirds-d7fbff0f-signed-shortcut-lost
format: 2
title: Thunderbirds holders lose signed transfers when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut breaks for a holder whose account takes real code; direct transfers keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  name: Thunderbirds
  code: verified
  code_url: https://etherscan.io/address/0xd7fbff0fd48de02901e19b192cc59b1c31198526#code
  copies: 1
  upgradeable: 'no'
  admin: '0x462bc211026bfc7d6c12e706d5a4454abcc56510'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Tell holders to use pending preAuthTransfer signatures before their accounts take real code, then transfer
  with transferFrom.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  file: Thunderbirds.sol
  line: 211
  has: address signer = ecrecover(prefixedHash, sig.v, sig.r, sig.s);
  says: getSigner recovers the signer with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: signer-from
  source: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  file: Thunderbirds.sol
  lines:
  - 174
  - 177
  has: require(signer == _from, "Owner and signer don't match");
  says: preAuthTransfer requires the recovered signer to be the sender and then moves the token on its behalf
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-only
  source: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  file: BaseERC721.sol
  lines:
  - 363
  - 366
  has: ownerOf(_tokenId) == _owner,
  says: a transfer requires the sender named to be the token's owner
  for:
  - what
- id: direct
  source: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  file: Thunderbirds.sol
  lines:
  - 126
  - 132
  has: super._transferFrom(_from, _to, _tokenId);
  says: transferFrom moves the token by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cantransfer
  source: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  file: BaseERC721.sol
  line: 66
  has: require(isApprovedOrOwner(msg.sender, _tokenId), "Can not transfer");
  says: a direct transfer is open to the owner, an approved address or an operator as caller
  for:
  - evidence-2
- id: notpaused
  source: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  file: Thunderbirds.sol
  line: 157
  has: ) public notPaused {
  says: preAuthTransfer runs only while the contract is not paused
  for:
  - what
- id: paused
  call: '0xd7fbff0fd48de02901e19b192cc59b1c31198526'
  fn: isPaused()(bool)
  args: []
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7fbff0f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Thunderbirds preAuthTransfer is ECDSA-only, direct transferFrom open;
    the refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d1acde0a53b4430bedc8076250ff1d588a3ffdd98ce6e64ec757f6df60eaf4a3"
related: []
---

## What happens

This NFT lets a token's owner sign a transfer with ECDSA that anyone can submit, beside the direct transferFrom. The contract is not paused, so the signed path is live. An owner whose account takes real code loses the signed transfer; an EIP-7702 delegation keeps working.

## Evidence

- [preAuthTransfer](https://etherscan.io/address/0xd7fbff0fd48de02901e19b192cc59b1c31198526#code) recovers the signer with ecrecover and requires it to be the sender of the token.
- [transferFrom](https://etherscan.io/address/0xd7fbff0fd48de02901e19b192cc59b1c31198526#code) lets the owner, an approved address or an operator move the token by a direct call.

## Reviewer notes

### Mechanism

preAuthTransfer (Thunderbirds.sol, lines 155-178) hashes the transfer with a per-holder nonce, recovers the signer through getSigner (line 211, plain ecrecover over an eth_sign prefix) and requires signer == _from. _transferOnBehalf then needs _from to be owner or approved, and _transfer calls clearApproval, which requires ownerOf(tokenId) == _from (BaseERC721.sol, lines 363-366), so only the token owner's signature moves a token. transferFrom and safeTransferFrom (lines 126-149) take the same act by a direct call, gated by canTransfer on msg.sender (BaseERC721.sol, line 66). Both paths share the notPaused guard; isPaused is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: getSigner only calls ecrecover (lines 204-213), and preAuthTransfer has no other check.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, and no gas amount is fixed for the recovery (Solidity ecrecover forwards all gas).
- Ruled out: dormancy: isPaused() is false at block 26,438,999; the owner 0x462bc211026bfc7d6c12e706d5a4454abcc56510 can pause both paths alike with pauseContract (lines 184-187).
- Ruled out: code mismatch: the code hash read at the block equals the dossier's 0x3c1730c96c5f443988c5da71850d0bbfc6da6ddcd3b2f6bde58c5937a4d90a53.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
