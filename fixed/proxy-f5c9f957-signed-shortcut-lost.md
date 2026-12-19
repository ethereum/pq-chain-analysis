---
id: proxy-f5c9f957-signed-shortcut-lost
format: 2
title: 'Sorare StarkEx: signed withdrawals with a fee stop for real-code accounts'
status: confirmed
severity: INFORMATIONAL
justification: Only users who move their own accounts to real code lose the signed path; plain withdraw still pays
  them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5c9f957705bea56a7e806943f98f7777b995826'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xf5c9f957705bea56a7e806943f98f7777b995826#code
  copies: 1
value:
  usd: 3059148
  basis: held
activity: {}
impact: liveness
action: Tell users whose accounts take real code to withdraw with withdraw instead of the signed fee withdrawals.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb97394b55b4807a835619edbcc6af6b1d3c71e98'
  file: starkware/solidity/interactions/Withdrawals.sol
  line: 469
  has: address signer = ecrecover(ethSigned, v, r, s);
  says: _recoverEthSigner recovers an ECDSA signature
  for:
  - evidence-1
  - what
- id: fee
  source: '0xb97394b55b4807a835619edbcc6af6b1d3c71e98'
  file: starkware/solidity/interactions/Withdrawals.sol
  line: 271
  has: require(_recoverEthSigner(digest, signature) == recipient, "INVALID_SIGNATURE");
  says: withdrawWithFee requires the signature of the user's registered Ethereum key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: base
  source: '0xb97394b55b4807a835619edbcc6af6b1d3c71e98'
  file: starkware/solidity/interactions/Withdrawals.sol
  line: 378
  has: require(_recoverEthSigner(digest, signature) == ethKey, "INVALID_SIGNATURE");
  says: withdrawWithFeeToBaseBank requires the same user's signature
  for:
  - what
- id: withdraw
  source: '0xb97394b55b4807a835619edbcc6af6b1d3c71e98'
  file: starkware/solidity/interactions/Withdrawals.sol
  lines:
  - 146
  - 147
  has: function withdraw(uint256 ownerKey, uint256 assetType) external {
  says: withdraw sends pending funds to the registered key with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sub2
  storage: '0xf5c9f957705bea56a7e806943f98f7777b995826'
  slot: '0x8a1ea6ccfdf9f988bdc16303c81231f9b192785454b34880c28e5c30362354c5'
  is: '0x000000000000000000000000b97394b55b4807a835619edbcc6af6b1d3c71e98'
  says: the withdrawal code runs in subcontract 2
  for:
  - what
- id: frozen
  call: '0xf5c9f957705bea56a7e806943f98f7777b995826'
  fn: isFrozen()(bool)
  is: true
  says: the exchange is frozen at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f5c9f957, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Sorare StarkEx (proxy, 1,691 ETH held; frozen at the block): the two withdrawals that pay a fee
    check an ECDSA signature against the user''s registered key, with no ERC-1271; plain withdraw needs no signature
    and pays with full gas. A user whose account takes real code loses only the signed fee withdrawals. Moved to
    signed-shortcut-lost, INFORMATIONAL PQ-19, liveness. Refuter agreed; its one remark (whose could be users) is
    left as not established, as no check on the card backs it.'
related: []
---

## What happens

Withdrawals with a fee, or to Sorare's bank on Base, need an ECDSA signature from the user's registered Ethereum address. A user whose account takes real code loses them; plain withdraw needs no signature and still pays out. The exchange is frozen at the block; both paths work while frozen.

## Evidence

- [Withdrawals](https://etherscan.io/address/0xb97394b55b4807a835619edbcc6af6b1d3c71e98#code) checks the fee signature with ecrecover against the registered key; withdraw needs none.

## Reviewer notes

### Mechanism

The proxy delegates to a dispatcher whose subcontract 2 holds Withdrawals.sol. withdrawWithFee_10 and withdrawWithFeeToBaseBank recover an EIP-191 signature with ecrecover (line 469) and require it to equal strictGetEthKey(ownerKey) (lines 271, 378). withdraw (line 146), callable by anyone, sends the same pending balance to the registered key without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: registration: registerEthAddress checks a Stark-curve signature.
- Ruled out: ForcedActions subcontract: no ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
