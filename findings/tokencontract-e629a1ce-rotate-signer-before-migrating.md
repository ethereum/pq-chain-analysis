---
id: tokencontract-e629a1ce-rotate-signer-before-migrating
format: 2
title: CH Beck NFT mint signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if both signing keys move to real code; the owner can set a new admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6'
  name: TokenContract
  code: verified
  code_url: https://etherscan.io/address/0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new admin key with setAdmin, or point the token to a new config, before a signing key's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6'
  file: contracts/TokenContract.sol
  line: 23
  has: address recoveredAddress = ECDSA.recover(generatedHash, signature);
  says: mint recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6'
  file: contracts/TokenContract.sol
  line: 24
  has: validateRecoveredSignatureAddress(recoveredAddress)
  says: the recovered address must be accepted by the config contract
  for:
  - evidence-1
  - justification
  - what
- id: setconfig
  source: '0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6'
  file: contracts/TokenContract.sol
  lines:
  - 35
  - 37
  has: function setConfigContract(address configContract) external onlyOwner
  says: the token owner can replace the config contract
  for:
  - action
- id: cfgslot
  storage: '0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6'
  slot: '0x7'
  is: '0x0000000000000000000000006ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  says: the token's config contract is 0x6ea2fa1d
  for:
  - what
- id: cmp
  bytecode: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  has: 8273ffffffffffffffffffffffffffffffffffffffff16148061043b5750600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff
  says: the config's check compares the address with slot 0, else with slot 1
  for:
  - what
- id: val-owner
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: validateRecoveredSignatureAddress(address)(bool)
  args:
  - '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: true
  says: the config owner's signature is accepted
  for:
  - what
- id: val-admin
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: validateRecoveredSignatureAddress(address)(bool)
  args:
  - '0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  is: true
  says: the admin key's signature is accepted
  for:
  - what
- id: val-other
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: validateRecoveredSignatureAddress(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: false
  says: another address is refused
  for:
  - what
- id: cfgowner
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: owner()(address)
  is: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  says: the config's owner is 0xed9a2c62, also the token's owner
  for:
  - action
- id: setadmin
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000000001'
  from: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: 0x
  says: the config owner can set a new admin key (setAdmin does not revert from it)
  for:
  - action
  - justification
- id: setadmin-guard
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  data: '0x704b6c020000000000000000000000000000000000000000000000000000000000000001'
  from: '0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  reverts_with: 'Ownable: caller is not the owner'
  says: setAdmin is owner-only
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e629a1ce, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CH Beck NFT (TokenContract): mint takes an ECDSA signature that its config contract 0x6ea2fa1d
    accepts only from the config''s owner or its admin key, both live accounts without code; the owner can set a
    new admin with setAdmin or point the token at a new config. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL;
    the config''s check rests on bytecode and call checks (no verified source). The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (TokenContract.sol:23-24) recovers via ECDSA and the config accepts only its owner or admin EOA (slots 0, 1); owner-only setAdmin and setConfigContract allow rotation"
  claims: "0b01515afd88eb499c098e63d0ea0f356f63dbc974376c0dc46a3712b1cf45ce"
related: []
---

## What happens

This NFT mints a token to a caller who brings an ECDSA signature over the token id and caller. A config contract accepts the signature only if it recovers to the config's owner or its admin key. A signing key whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6#code) recovers the signer with ECDSA and asks the config contract to validate it.

## Reviewer notes

### Mechanism

mint (TokenContract.sol, lines 21-27) recovers the signer of keccak(this, tokenId, msg.sender) with OpenZeppelin ECDSA and requires IConfigContract(_configContract).validateRecoveredSignatureAddress(recovered). _configContract (slot 7) is 0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d, whose code (unverified) compares the address with storage slot 0 (owner, 0xed9a2c62..., an EOA) or slot 1 (admin, 0xae65da76..., an EOA): calls return true for both and false for 0x...01. The config owner can call setAdmin (an eth_call from it does not revert; from the admin it reverts 'Ownable: caller is not the owner'). The token owner (same EOA) can replace the config contract with setConfigContract (lines 35-37). adminMint (lines 29-33) lets senders the config approves mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signing keys with code: mint and the config's check compare the recovered address only.
- Ruled out: a gas amount fixed in the code: the recovery uses OpenZeppelin ECDSA through the precompile with all gas.
- Ruled out: the path being closed: getIsEnabled(this) is true and getAllTokenContractsDisabled is false at the block; recent use was not read (no study leads, totalSupply is not implemented).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
