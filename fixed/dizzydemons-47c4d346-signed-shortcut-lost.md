---
id: dizzydemons-47c4d346-signed-shortcut-lost
format: 2
title: Dizzy Demons holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A relayed call checks the holder's ECDSA signature; holders can still call every function directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47c4d346fba5ca14dd31507e346458160630f45a'
  name: DizzyDemons
  label: 'Dizzy Demons: DEMON Token'
  code: verified
  code_url: https://etherscan.io/address/0x47c4d346fba5ca14dd31507e346458160630f45a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8cd4c0c860e432f5f8ce88ed96f7db1c7c94eed6'
value:
  usd: 3537
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0x47c4d346fba5ca14dd31507e346458160630f45a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the relayed call is accepted only when ECDSA recovers the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x47c4d346fba5ca14dd31507e346458160630f45a'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract then calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x47c4d346fba5ca14dd31507e346458160630f45a'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: a direct call uses the caller as the sender; a relayed call uses the appended user
  for:
  - justification
  - what
- id: sale
  call: '0x47c4d346fba5ca14dd31507e346458160630f45a'
  fn: saleIsActive()(bool)
  is: 'false'
  says: the public sale is off at the block
  for:
  - what
- id: withdraw
  source: '0x47c4d346fba5ca14dd31507e346458160630f45a'
  file: contracts/DizzyDemons.sol
  lines:
  - 112
  - 116
  has: function withdraw() external onlyOwner
  says: the ETH the contract holds is mint income that only the owner withdraws
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47c4d346, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DizzyDemons (verified): executeMetaTransaction relays a holder''s ECDSA-signed call (no ERC-1271);
    a holder whose account takes real code can still call every function directly. Re-rated from LOW to INFORMATIONAL
    PQ-19. Public sale closed; the 1.96 ETH is mint income only the owner withdraws (operator). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks show a relayed call accepted only when ecrecover returns the user, and a direct call path where the caller is the sender, so this fits PQ-19 as an INFORMATIONAL migration notice with liveness impact; the sale and withdraw checks back the remaining claims."
  claims: "60b4a433780bbf6c9f66279651dcf1cd796ef68d6ae1330c4c16c9ed583ead0a"
related: []
---

## What happens

This NFT contract lets a relayer run any of its functions for a holder who signs the call with ECDSA. A holder whose account takes real code can no longer sign it, but still calls the same functions directly; an EIP-7702 delegation keeps working. The public sale is closed.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x47c4d346fba5ca14dd31507e346458160630f45a#code) requires the recovered signer to equal the named user, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds an EIP-712 hash over the user's nonce and calldata, and verify (89-105) requires ecrecover to return userAddress; no ERC-1271 path. It then calls address(this) with userAddress appended; ContextMixin.msgSender (ContentMixin.sol 6-25) reads that appended address as the sender, which ERC721Tradable._msgSender uses. Any such call can be sent by the holder directly, where msg.sender is the holder. ecrecover is a plain Solidity call with all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback: verify has none (lines 89-105).
- Ruled out: a fixed gas amount on the recovery: the Solidity ecrecover forwards all gas.
- Ruled out: a locked asset: the direct call path stays open to the holder (ContentMixin.sol lines 21-22).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
