---
id: shortcircuit-edc92695-signed-shortcut-lost
format: 2
title: ShortCircuit holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A relayed call checks the holder's ECDSA signature; holders can still call every function directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  name: ShortCircuit
  code: verified
  code_url: https://etherscan.io/address/0xedc926958da04fcccc4c9373f3453776cea1145b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2605e601458a993348a61aa938715f2e30e90ffb'
value:
  usd: 695
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  file: contracts/dragginator/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: ecrecover(
  says: the relayed call is accepted only when ECDSA recovers the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  file: contracts/dragginator/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract then calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  file: contracts/dragginator/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: a direct call uses the caller as the sender; a relayed call uses the appended user
  for:
  - justification
  - what
- id: max
  call: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  fn: getClaimMax()(uint256)
  is: '250'
  says: the mint stops at token 250
  for:
  - what
- id: supply
  call: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  fn: totalSupply()(uint256)
  is: '105'
  says: 105 tokens exist at the block
  for:
  - what
- id: price
  call: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  fn: getClaimAmount()(uint256)
  is: '77000000000000000'
  says: the mint price is 0.077 ETH
  for:
  - what
- id: withdraw
  source: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  file: contracts/dragginator/shortcircuits.sol
  lines:
  - 81
  - 82
  has: function withdraw(address payable _to, uint _amount) public onlyOwner
  says: the ETH the contract holds is mint income that only the owner withdraws
  for:
  - whose
- id: owner
  call: '0xedc926958da04fcccc4c9373f3453776cea1145b'
  fn: owner()(address)
  is: '0x2605e601458A993348A61aa938715F2E30e90ffB'
  says: the owner is set
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-edc92695, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShortCircuit (verified NFT): executeMetaTransaction runs any of its functions for a holder whose
    ECDSA signature recovers the named user (no ERC-1271), and every function reads the caller through msgSender,
    so holders can call each directly. A holder whose account takes real code loses only the relayed path: a migration
    notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The paid mint is open (105 of 250 at 0.077 ETH,
    no pause); the 0.385 ETH is mint income only the owner withdraws (operator). The action stays empty: nothing
    for the team to do. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts only ecrecover == userAddress (NativeMetaTransaction.sol 89-105), no ERC-1271; every relayed function stays directly callable; node: 105/250, 0.077 ETH"
  claims: "2729df3e30152aaf90c35efb04688e88a7be80734f3440f05cfec9a32226dcb6"
related: []
---

## What happens

This NFT contract lets a relayer run any of its functions for a holder who signs the call with ECDSA. A holder whose account takes real code can no longer sign it, but still calls the same functions directly; an EIP-7702 delegation keeps working. The paid mint is open: 105 of 250 minted.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xedc926958da04fcccc4c9373f3453776cea1145b#code) requires the recovered signer to equal the named user, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 32-67) builds an EIP-712 hash over the user's nonce and calldata, and verify (89-105) requires ecrecover to return userAddress; no ERC-1271 path. It then calls address(this) with userAddress appended (61-63); ContextMixin.msgSender (ContentMixin.sol 6-25) reads that appended address as the sender, which ERC721Tradable._msgSender (shortcircuits.sol 151-158) uses. Every such call can be sent by the holder directly, where msg.sender is the holder. ecrecover is a plain Solidity call with all gas. claim (shortcircuits.sol 94-103) mints to any address for 0.077 ETH while the token count is below 250; it is open at the block. The ETH held is mint income that only the owner withdraws (withdraw, 81-86); the owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback for signers with code: verify has none (NativeMetaTransaction.sol 89-105).
- Ruled out: a fixed gas amount on the recovery: the Solidity ecrecover forwards all gas.
- Ruled out: a locked asset: every relayed function stays open to the holder's own call (ContentMixin.sol 21-22).
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
