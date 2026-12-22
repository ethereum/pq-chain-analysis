---
id: lootchubby-7bc65f18-signed-shortcut-lost
format: 2
title: LootChubby holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A relayed call checks the holder's ECDSA signature; holders can still call every function directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bc65f181037584b661df83230cfc8b24993b308'
  name: LootChubby
  code: verified
  code_url: https://etherscan.io/address/0x7bc65f181037584b661df83230cfc8b24993b308#code
  copies: 1
  upgradeable: 'no'
  admin: '0x951d038ebe709fa89440b6569982c34add1c1211'
value:
  usd: 650
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call the contract directly once their accounts take real code; relayed calls need an ECDSA
  signature.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7bc65f181037584b661df83230cfc8b24993b308'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: ecrecover(
  says: the relayed call is accepted only when ECDSA recovers the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x7bc65f181037584b661df83230cfc8b24993b308'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract then calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x7bc65f181037584b661df83230cfc8b24993b308'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 6
  - 21
  has: sender = payable(msg.sender);
  says: a direct call uses the caller as the sender; a relayed call uses the appended user
  for:
  - action
  - justification
  - what
- id: mint
  source: '0x7bc65f181037584b661df83230cfc8b24993b308'
  file: contracts/LootChubby.sol
  lines:
  - 55
  - 57
  has: require(totalSupply() < MAX_SUPPLY, "minting period finished");
  says: the paid mint stays open while fewer than 10,000 tokens exist
  for:
  - what
- id: supply
  call: '0x7bc65f181037584b661df83230cfc8b24993b308'
  fn: totalSupply()(uint256)
  is: '20'
  says: 20 tokens exist at the block
  for:
  - what
- id: withdraw
  source: '0x7bc65f181037584b661df83230cfc8b24993b308'
  file: contracts/LootChubby.sol
  lines:
  - 78
  - 80
  has: function withdraw() public onlyOwner
  says: the ETH the contract holds is mint income that only the owner withdraws
  for:
  - whose
- id: owner
  call: '0x7bc65f181037584b661df83230cfc8b24993b308'
  fn: owner()(address)
  is: '0x951d038ebe709fa89440b6569982c34add1c1211'
  says: the owner at the block is the admin the tool read
  for:
  - whose
- id: owner-code
  code: '0x951d038ebe709fa89440b6569982c34add1c1211'
  is: empty
  says: the owner is an account without code
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bc65f18, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LootChubby (verified NFT): a relayed call runs only with an ECDSA signature recovering the named
    holder (no ERC-1271), and every function reads the caller through _msgSender, so holders can call each directly;
    a relayed call carries no ETH, so it covers claims, transfers and approvals. A holder whose account takes real
    code loses only the relayed path: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The
    paid mint is open (20 of 10,000). The 0.36 ETH is mint income only the owner (no code) withdraws. The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks ecrecover==userAddress (NativeMetaTransaction.sol:97-105) and relays via address(this).call; claim/transfer/approve stay open by direct msg.sender call"
  claims: "d4c95e287a42773099bb9b491e0b780ee65d4ac635db0448ddd8789749c6fca4"
related: []
---

## What happens

This NFT contract lets a relayer run any of its functions for a holder who signs the call with ECDSA. A holder whose account takes real code can no longer sign it, but still calls the same functions directly; an EIP-7702 delegation keeps working. The paid mint is open: 20 of 10,000 tokens exist.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7bc65f181037584b661df83230cfc8b24993b308#code) requires the recovered signer to equal the named user, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 34-68) hashes the user's nonce and calldata under EIP-712, and verify (90-106) requires ecrecover to return userAddress; there is no ERC-1271 path. It then calls address(this) with userAddress appended and no ETH; ContextMixin.msgSender (ContentMixin.sol 6-21) reads the appended address as the sender, which ERC721Tradable._msgSender uses. So the relay serves claim, transfers and approvals, but not the paid mint (its self-call carries no value). Each of these is open to the holder by a direct call, where msg.sender is the holder. The Solidity ecrecover forwards all gas. The 0.36 ETH held is mint income that only the owner (an account without code) withdraws.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback: verify has none (NativeMetaTransaction.sol 90-106).
- Ruled out: a fixed gas amount on the recovery: the Solidity ecrecover forwards all gas.
- Ruled out: a locked asset: the direct call path stays open to the holder (ContentMixin.sol 17-18).
- Ruled out: a signature relied on later (PQ-15): the signed call runs at once and is not checked again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
