---
id: littledemons-8504c3cf-signed-shortcut-lost
format: 2
title: Little Demons holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A relayed call checks the holder's ECDSA signature; holders can still call every function directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  name: LittleDemons
  code: verified
  code_url: https://etherscan.io/address/0x8504c3cf69c865904ff17fcfb8f4f4b770331216#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3429cea6e2296b28e813872b0ca09d84f56c20e0'
value:
  usd: 721
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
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
  source: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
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
  source: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: a direct call uses the caller as the sender; a relayed call uses the appended user
  for:
  - justification
  - what
- id: context
  source: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  file: contracts/ERC721Tradable.sol
  line: 98
  has: return ContextMixin.msgSender();
  says: the token's sender is the one ContextMixin gives, for a direct or a relayed call
  for:
  - justification
  - what
- id: open
  source: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  file: contracts/LittleDemons.sol
  lines:
  - 16
  - 20
  has: Open
  says: the sale states are Closed (0), Whitelist (1) and Open (2)
  for:
  - what
- id: state
  call: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  fn: state()(uint8)
  is: '2'
  says: the sale is Open at the block
  for:
  - what
- id: supply
  call: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  fn: totalSupply()(uint256)
  is: '6'
  says: 6 tokens are minted at the block
  for:
  - what
- id: withdraw
  source: '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  file: contracts/LittleDemons.sol
  lines:
  - 73
  - 76
  has: function withdraw() external onlyOwner
  says: the ETH the contract holds is mint income that only the owner withdraws
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8504c3cf69c865904ff17fcfb8f4f4b770331216'
  is: '399600000000000000'
  says: the contract holds 0.3996 ETH, the price of the 6 tokens minted
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8504c3cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Little Demons (verified NFT): executeMetaTransaction runs any of its functions for a holder whose
    ECDSA signature it recovers (no ERC-1271), and every function reads the caller through _msgSender, so a holder
    can call each directly. A holder whose account takes real code loses only the relayed path: a migration notice
    (PQ-19), re-rated from the old LOW to INFORMATIONAL. Minting is open with 6 minted; the 0.40 ETH is mint income
    only the owner withdraws (operator). The action stays empty: holders need do nothing beyond calling directly.
    The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts only ecrecover == userAddress (NativeMetaTransaction.sol:97-104), no ERC-1271; direct calls use msg.sender via ContextMixin; state 2, supply 6, owner EOA nonce 21"
  claims: "1c326004f84b34c661fff33ec483f45faa09c80f832a26892c3aa753898f92c8"
related: []
---

## What happens

This NFT contract lets a relayer run any of its functions for a holder who signs the call with ECDSA. A holder whose account takes real code can no longer sign it, but still calls the same functions directly; an EIP-7702 delegation keeps working. Minting is open, with 6 tokens minted.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8504c3cf69c865904ff17fcfb8f4f4b770331216#code) requires the recovered signer to equal the named user, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds an EIP-712 hash over the user's nonce and calldata, and verify (89-105) requires ecrecover to return userAddress; there is no ERC-1271 path. It then calls address(this) with userAddress appended; ContextMixin.msgSender (ContentMixin.sol 6-25) reads that appended address as the sender, and ERC721Tradable._msgSender (line 98) uses it. A direct call takes msg.sender as the sender, so every function the relay reaches is open to the holder directly. ecrecover is a plain Solidity call with all gas. The 0.3996 ETH held is mint income (6 x 0.0666 ETH) that only the owner withdraws (LittleDemons.sol 73-76); the owner is an account without code that has sent 21 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback: verify has none (NativeMetaTransaction.sol 89-105).
- Ruled out: a fixed gas amount on the recovery: the Solidity ecrecover forwards all gas.
- Ruled out: a pause: Pausable is inherited but no function uses whenNotPaused, and paused() is false at the block.
- Ruled out: a locked asset: the direct call path stays open to the holder (ContentMixin.sol line 22); copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
