---
id: grailernft-d8923918-signed-shortcut-lost
format: 2
title: GrailerNFT holders lose the gasless relay once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The gasless relayed call stops for an account that takes real code; the same transfer works from
  the account itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  name: GrailerNFT
  code: verified
  code_url: https://etherscan.io/address/0xd89239186180617cfe17e8b73b2b8bd9c96d0a15#code
  copies: 1
  upgradeable: 'no'
  admin: '0x874570e87027b37e626c54f1585f27b5ba62d949'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 60
impact: liveness
action: Tell holders to make their calls from their own account, or keep an EIP-7702 delegation, before that account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS )
  says: the relay compares the user named in the call with the address ecrecover returns
  for:
  - evidence-1
  - what
- id: typehash
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 10
  - 14
  has: MetaTransaction(uint256 nonce,address from,bytes functionSignature)
  says: the signed message names the user, so a relayer cannot substitute another address
  for:
  - evidence-1
  - what
- id: require-match
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: require( verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match" )
  says: a meta-transaction whose signature does not recover to the named user is refused
  for:
  - evidence-1
  - what
- id: append
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) )
  says: the relay calls the contract itself with the user's address appended to the call
  for:
  - evidence-2
  - what
- id: msgsender
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )
  says: in that self-call the contract takes the caller from the last 20 bytes of calldata
  for:
  - evidence-2
  - what
- id: wired
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: contracts/ERC721Tradable.sol
  lines:
  - 49
  - 56
  has: return ContextMixin.msgSender();
  says: the token reads its caller through that branch, so its functions act for the address in the call
  for:
  - evidence-2
  - what
- id: transfer
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, which is the signer in a relayed call
  for:
  - evidence-3
  - what
- id: claim
  source: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  file: contracts/GrailerNFT.sol
  lines:
  - 46
  - 53
  has: _safeMint(_msgSender(), _tokenId);
  says: claim checks the collection owner and mints for _msgSender, so a relayed claim runs for the signer
  for:
  - notes
- id: relay-ok
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  data: '0x0c53c51c0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee00000000000000000000000000000000000000000000000000000000000000a03825cf2335c8334738163a57666200b76ce10fe130749da65847ad5fd1f33e96360fec80ff0dab4cce9fecdb1ad2249888f42a80da3bc97edd414df45a128cec000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000006423b872dd0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15':
      stateDiff:
        '0x679795a0195a1b76cdebb7c51d74e058aee92919b8c3389af86ef24535e8a28c': '0x0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee'
        '0x48eeff7019ca727a13aa96127b774cfd5b5c64c2aacf3c277f001ac9b0e6d5dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a transferFrom relayed with a fresh account's signature moves the token that account owns
  for:
  - action
  - evidence-3
  - justification
  - what
- id: relay-other
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  data: '0x0c53c51c0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee00000000000000000000000000000000000000000000000000000000000000a03825cf2335c8334738163a57666200b76ce10fe130749da65847ad5fd1f33e96360fec80ff0dab4cce9fecdb1ad2249888f42a80da3bc97edd414df45a128cec000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000006423b872dd0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Function call not successful
  says: the same relayed call fails when the signer owns no token, so the transfer is the signer's own
  for:
  - evidence-3
- id: direct
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  data: '0x23b872dd0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0CA3Fe392252aA649220d9bA0b7C2180086268Ee'
  override:
    '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15':
      stateDiff:
        '0x679795a0195a1b76cdebb7c51d74e058aee92919b8c3389af86ef24535e8a28c': '0x0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee'
        '0x48eeff7019ca727a13aa96127b774cfd5b5c64c2aacf3c277f001ac9b0e6d5dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: called by the account itself, the same transferFrom moves the token with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bad-sig
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  data: '0x0c53c51c0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee00000000000000000000000000000000000000000000000000000000000000a03825cf2335c8334738163a57666200b76ce10fe130749da65847ad5fd1f33e97360fec80ff0dab4cce9fecdb1ad2249888f42a80da3bc97edd414df45a128cec000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000006423b872dd0000000000000000000000000ca3fe392252aa649220d9ba0b7c2180086268ee000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Signer and signature do not match
  says: a signature that does not recover to the named user is refused
  for:
  - notes
- id: no-1271
  selector: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check stands beside the recovery
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 interface is absent too
  for:
  - justification
  - what
- id: sale-off
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  fn: salePublicIsActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
- id: claim-on
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  fn: claimIsActive()(bool)
  is: true
  says: the claim flag is on at the block
  for:
  - notes
- id: supply
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  fn: totalSupply()(uint256)
  is: '40'
  says: 40 tokens are minted, so the collection is in use
  for:
  - notes
- id: owner
  call: '0xd89239186180617cfe17e8b73b2b8bd9c96d0a15'
  fn: owner()(address)
  is: '0x874570e87027b37e626c54f1585f27b5ba62d949'
  says: the contract has an owner, so it was initialized and used on its own
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8923918, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GrailerNFT 0xd8923918, verified source read at the block: a holder acts through a relayed (signed)
    call or by calling the contract itself. The signed route recovers the signer with ecrecover and refuses a signature
    that recovers anyone else (''Signer and signature do not match''); there is no ERC-1271 check, so a holder whose
    account takes real code loses the signed route only, while the same call still works from the account. Both
    sale flags are off at the block (minting can be turned back on by the owner), so the card speaks of transfers,
    not of a running mint. INFORMATIONAL, PQ-19, impact liveness: the relayed call stops, nothing is locked. One
    fresh refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source shows the ecrecover relay checked against the named user, the appended-address caller, no ERC-1271 path, and a relayed and a direct transferFrom both succeeding at the block."
  claims: "f27d238fba47ddba0f284a15ab259898a532e61775f052c681addea8d133e2d6"
related: []
---

## What happens

GrailerNFT relays a holder's call: the holder signs, anyone submits, and the call runs as that holder. The public sale is off. A transfer from the holder's account needs no signature. An account that takes real code loses only the signed route; an EIP-7702 delegation keeps it, and nothing is locked.

## Evidence

- [NativeMetaTransaction](https://etherscan.io/address/0xd89239186180617cfe17e8b73b2b8bd9c96d0a15#code) recovers the signer with ecrecover and requires it to be the user named in the call.
- [The relay](https://etherscan.io/address/0xd89239186180617cfe17e8b73b2b8bd9c96d0a15#code) appends the user's address to the call and reads it as the caller, so the call runs as that user.
- [transferFrom](https://etherscan.io/address/0xd89239186180617cfe17e8b73b2b8bd9c96d0a15#code) acts for the caller: relayed, it moves the signer's token; called by the account, it does the same.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, 33-67) builds MetaTransaction(nonces[userAddress], userAddress, functionSignature), requires verify(...) (46-49), bumps the nonce (52) and calls the contract itself with abi.encodePacked(functionSignature, userAddress) (61-63). verify (89-105) compares the user with ecrecover of the EIP-712 hash of the nonce, the user and the call; the type hash covers `from` (10-14), so a relayer cannot name another user. In that self-call msg.sender is the contract, so _msgSender (ContentMixin.sol, 11-23, wired at ERC721Tradable.sol, 49-56) returns the last 20 bytes of calldata, the user; a direct call returns msg.sender (ContentMixin.sol, 22). transferFrom requires _isApprovedOrOwner(_msgSender(), tokenId) (ERC721.sol, 158) and claim checks GrailerOG.ownerOf(id) == _msgSender() and mints to it (GrailerNFT.sol, 46-53). Under EIP-8151 ecrecover returns nothing for an account with real code, so the comparison fails and the relay reverts 'Signer and signature do not match'; an EIP-7702 delegation still recovers. The public sale is off (salePublicIsActive false); claimIsActive is true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the deployed code, and the relay has no branch that asks the signer's account.
- Ruled out: a second signed function: ecrecover appears once in the source (line 99); there is no permit and no other recovery.
- Ruled out: a fixed recovery gas amount: the recovery is a plain ecrecover with the call's own gas, so nothing fails for everyone under the change.
- Ruled out: an unused address: 40 tokens are minted, owner() is set and a relayed call succeeds in the read, so it is in use; the study lists one address on this code.
- Ruled out: a closed path: executeMetaTransaction has no pause, flag or cap; a relayed transferFrom with a fresh signature succeeds in the read, and a tampered one reverts 'Signer and signature do not match'.
- Ruled out: a signature another party holds and the contract re-checks later: the recovery, the nonce and the call happen in one transaction (46-63), so nothing is re-checked on chain.
- Ruled out: a replay or trace lead: the dossier lists no replay, no recovered signer and no traced transaction for this row.
- Ruled out: a running sale or a gas finding: both sale flags are off at the block, so the card speaks of transfers, and the dossier holds no replay that fails under the change.
- Ruled out: the relayed reads are hypothetical only in the state they give the signer (token 2 and a balance of 1, by state override); the other reads are the chain's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
