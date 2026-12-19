---
id: dummyerc20-0207fdc3-signed-shortcut-lost
format: 2
title: DummyERC20 holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the relayed path; its direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  name: DummyERC20
  code: verified
  code_url: https://etherscan.io/address/0x0207fdc3224339c6c23e946766113e3e722dd0ce#code
  copies: 7
  family: ddd3ee1e842aadd67b0af111c87f8eba
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to call transfer or approve directly instead of relaying signed calls once their accounts take
  real code.
evidence_level: source
checks:
- id: verify
  source: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  file: DummyERC20.sol
  lines:
  - 905
  - 913
  has: signer ==
  says: verify requires the recovered address to equal the named user and has no other branch
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: relay
  source: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  file: DummyERC20.sol
  lines:
  - 855
  - 872
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction checks the signature, then calls the contract with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  file: DummyERC20.sol
  lines:
  - 927
  - 938
  has: if (msg.sender == address(this)) {
  says: on a relayed call the acting user is the appended address; otherwise it is the caller
  for:
  - what
  - whose
- id: approve
  source: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  file: DummyERC20.sol
  lines:
  - 549
  - 552
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  file: DummyERC20.sol
  lines:
  - 530
  - 533
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: test
  source: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  file: DummyERC20.sol
  lines:
  - 946
  - 947
  has: It's strictly for testing purpose
  says: the source states the contract is for testing only
  for:
  - what
- id: supply
  call: '0x0207fdc3224339c6c23e946766113e3e722dd0ce'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0207fdc3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DummyERC20: executeMetaTransaction accepts only an ECDSA signature from the named user, with no ERC-1271
    path; every relayed act also works by direct call: PQ-19, INFORMATIONAL. A test token with zero supply at the
    block, but a relayed approve needs no balance, so the path is not closed. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (DummyERC20.sol:898-914) is ecrecover-only, executeMetaTransaction (842-876) relays via appended sender; transfer/approve (530-533, 549-552) stay direct; supply 0 read"
  claims: "edc37c0af2b39257c7cb50ce40dd35b3c0dafd4a4ca531f0f197acec18f6d8a7"
related: []
---

## What happens

DummyERC20, a test token, lets a holder act through a relayer with an ECDSA-signed call, or by calling transfer or approve itself. A holder whose account takes real code loses the relayed path and keeps the direct one; an EIP-7702 delegation keeps working. No tokens exist at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0207fdc3224339c6c23e946766113e3e722dd0ce#code) acts for the named user only if ecrecover returns that user.
- In the [contract](https://etherscan.io/address/0x0207fdc3224339c6c23e946766113e3e722dd0ce#code), transfer and approve act for the caller with no signature; total supply is 0.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 842-876) builds an EIP-712 hash of the user's nonce, address and call data, and requires verify (lines 898-914) to return true: verify compares the named user with ecrecover's result and has no ERC-1271 branch. It then calls the contract itself with the call data and the user's address appended (lines 870-872). msgSender (lines 921-942), used through the _msgSender override (lines 969-976), reads that appended address when the caller is the contract itself, so transfer, approve and the other ERC-20 functions act for the signer. The same functions called directly act for msg.sender with no signature (approve lines 549-552, transfer lines 530-533). Under EIP-8151 a user whose account has real code recovers nothing, verify fails and the relayed call reverts; an EIP-7702 delegation still recovers. The source states the contract is for testing only. At the block totalSupply is 0. The address is not a proxy and has no upgrade path (facts).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: verify has none (lines 898-914).
- Ruled out: a failure under EIP-8151 with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, and the dossier lists no replays.
- Ruled out: path closed for good: approve by a relayed call needs no balance, so the signed path stays open at a supply of 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
