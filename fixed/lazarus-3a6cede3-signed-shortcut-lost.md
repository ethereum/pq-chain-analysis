---
id: lazarus-3a6cede3-signed-shortcut-lost
format: 2
title: Lazarus NFT holders whose accounts take real code lose signed meta-transactions
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops for a holder with real code; the direct calls stay open and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  name: Lazarus
  code: verified
  code_url: https://etherscan.io/address/0x3a6cede37bf59081e3acad0c23fa3648b86ebb35#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15ca1e726fad1975abaeaea58654f841040b3ca6'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve and transfer by direct call; signed meta-transactions
  stop for them.
evidence_level: source
checks:
- id: entry
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the contract has a relayed entry point for signed calls
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() accepts the call only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs with the signer's address appended
  for:
  - evidence-1
  - what
- id: msgsender-relay
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: on the relayed self-call the sender is the appended signer
  for:
  - what
- id: msgsender-direct
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on a direct call the sender is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder as _msgSender, by relay or by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the approval for _msgSender, by relay or by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder as _msgSender, by relay or by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  fn: name()(string)
  is: Lazarus DAO
  says: the collection's on-chain name is Lazarus DAO
  for:
  - what
- id: mint-price
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: contracts/Lazarus.sol
  line: 49
  has: require(fixedPrice * numberOfTokens <= msg.value
  says: the ETH held comes from buyers paying the mint price
  for:
  - whose
- id: withdraw
  source: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  file: contracts/Lazarus.sol
  lines:
  - 103
  - 106
  has: _withdraw(daoAddress, address(this).balance);
  says: the owner withdraws the whole balance to daoAddress
  for:
  - whose
- id: dao
  call: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  fn: daoAddress()(address)
  is: '0x15cA1e726FAd1975aBAeaEa58654F841040b3Ca6'
  says: the withdrawal goes to the owner's own address
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  is: '100000000000000000'
  says: the contract holds 0.1 ETH of mint proceeds
  for:
  - whose
- id: owner
  call: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  fn: owner()(address)
  is: '0x15cA1e726FAd1975aBAeaEa58654F841040b3Ca6'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x15ca1e726fad1975abaeaea58654f841040b3ca6'
  is: contract
  says: the owner already has real code, so it does not use the signed path
  for:
  - notes
- id: sale
  call: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  fn: salePublicIsActive()(bool)
  is: 'true'
  says: the public sale is open at the block
  for:
  - notes
- id: nonce-1
  call: '0x3a6cede37bf59081e3acad0c23fa3648b86ebb35'
  fn: getNonce(address)(uint256)
  args:
  - '0x5A36E17745Aa8391f8F3F0590EcF5b744575CB25'
  is: '0'
  says: the largest holder has never used a meta-transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a6cede3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Lazarus DAO NFT (verified): executeMetaTransaction runs a holder''s approval or transfer only when
    ecrecover returns that holder (no ERC-1271); approve, setApprovalForAll and transferFrom stay open by direct
    call (_msgSender falls back to msg.sender). Open path, nothing locked. PQ-19, INFORMATIONAL. Refuter agreed;
    no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lazarus DAO NFT (verified): executeMetaTransaction runs a holder's approval or transfer only when ecrecover returns that holder (no ERC-1271); approve, setApprovalForAll and transferFrom stay open ..."
  claims: "f57916215bf9790a2e1e7b5b5001a4da2eafe339bc7be1a0002f7271abd695b6"
related: []
---

## What happens

Lazarus DAO, an NFT collection, runs a holder's transfer or approval for a relayer when the holder signs it with ECDSA. A holder whose account takes real code can no longer sign it; the same calls stay open directly, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3a6cede37bf59081e3acad0c23fa3648b86ebb35#code) accepts a call only if `ecrecover` returns the user it names, then runs it as that user.
- In the same [source](https://etherscan.io/address/0x3a6cede37bf59081e3acad0c23fa3648b86ebb35#code), `approve`, `setApprovalForAll` and `transferFrom` also take the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, requires verify(), which compares the named user with ecrecover of the EIP-712 hash (lines 96-104), increments the nonce and calls the contract itself with the user's address appended. _msgSender (ERC721Tradable.sol, line 55) returns ContextMixin.msgSender, which reads that appended address when the caller is the contract itself and msg.sender otherwise (ContentMixin.sol, lines 11-22). So approve, setApprovalForAll and transferFrom (ERC721.sol, lines 116, 136-139, 158) act for the signer through the relay, or for the caller when called directly. Guards on the signed path at the block: only the signature and the per-user nonce; no flag, pause or window, so the path is open. No ERC-1271 path. The public sale is active (salePublicIsActive true, 24 of 100 public tokens minted at 0.1 ETH); mintPublic mints to msg.sender and needs msg.value, which the relayed self-call does not carry, so minting is not a signed act.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify() (NativeMetaTransaction.sol, lines 96-104) uses ecrecover only.
- Ruled out: the owner losing a signed path: owner() is 0x15ca1e726fad1975abaeaea58654f841040b3ca6, which already has code (a proxy), so it cannot sign meta-transactions today and calls its onlyOwner functions directly.
- Ruled out: a breakage with nobody migrating: the recovery forwards all gas (Solidity ecrecover), and the dossier lists no replays.
- Ruled out: use of the signed path by current holders: the three holders of the 24 tokens (0x9238b82d…0f4f, 0x01b81d68…4c87, 0x5a36e177…cb25) all have getNonce 0 at the block and no code.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
