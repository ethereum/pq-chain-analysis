---
id: stablecoinv2-8d0d000e-signed-shortcut-lost
format: 2
title: USD1 holders whose accounts take real code lose permit and authorizations
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and transfer directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  name: StablecoinV2
  project: world-liberty-financial
  code: verified
  code_url: https://etherscan.io/address/0x694aa534bdef8ed63244eb902e7914e527891f08#code
  proxy_of: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa032fe6c496732bdfc0d235066f55f171fa4aece'
value:
  usd: 27169
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call approve and transfer directly; permit and EIP-3009
  stop for them.
evidence_level: source
checks:
- id: name
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: name()(string)
  args: []
  is: World Liberty Financial USD
  says: the token is named World Liberty Financial USD
  for:
  - project
  - what
- id: symbol
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: symbol()(string)
  args: []
  is: USD1
  says: the token's symbol is USD1
  for:
  - notes
- id: supply
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: totalSupply()(uint256)
  args: []
  is: '865913758966815880028369966'
  says: 865,913,758.97 USD1 are outstanding (18 decimals)
  for:
  - what
  - whose
- id: top-holder
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a52e96bacdabb82fd05763e25335261b270efcb'
  is: '259843488794000000000000000'
  says: the largest holder has 259,843,488.794 USD1
  for:
  - whose
- id: paused
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: owner
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: owner()(address)
  args: []
  is: '0xee9b1a09aedaced9dcda74964ea447feb93861c2'
  says: the token's owner, who can pause and freeze
  for:
  - notes
- id: impl
  storage: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000694aa534bdef8ed63244eb902e7914e527891f08'
  says: the proxy runs StablecoinV2 at 0x694aa534...1f08
  for:
  - evidence-1
  - what
- id: permit-ecdsa
  source: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to be the owner named in the call
  for:
  - justification
  - what
- id: ecrecover
  source: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
- id: auth-cmp
  source: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  file: contracts/StablecoinV2.sol
  lines:
  - 439
  - 440
  has: recovered == _authorizer
  says: EIP-3009 signatures must recover, by ECDSA, the authorizer named in the call
  for:
  - evidence-1
  - justification
  - what
- id: auth-use
  source: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  file: contracts/StablecoinV2.sol
  lines:
  - 358
  - 368
  has: _transfer(_from, _to, _value);
  says: a valid authorization moves the from address's tokens to the payee
  for:
  - what
- id: approve
  source: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 118
  - 122
  has: address owner = _msgSender(); _transfer(owner, to, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender by a direct call
  for:
  - action
  - evidence-2
  - what
- id: transfer-call
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a plain address transfers by a direct call
  for:
  - action
  - evidence-2
  - what
- id: permit-revert
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature recovers another address reverts
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  has: 1626ba7e
  absent: true
  says: StablecoinV2's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x694aa534bdef8ed63244eb902e7914e527891f08'
  has: 20c13b0b
  absent: true
  says: StablecoinV2's code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d0d000e, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (USD1 proxy of the removed StablecoinV2 implementation). permit and EIP-3009
    authorisations recover by ECDSA only against the holder named; approve and transfer are direct calls; pause
    and freeze gate both alike. 865,913,758.97 USD1 outstanding, 42,915 holders (users). INFORMATIONAL PQ-19, liveness.
    Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team world-liberty-financial rests on `name`: World Liberty Financial USD"
  claims: "fca351df72e9830c1c97d17a339761cc834aa20ec5103d6f8e3281f25b52389c"
related: []
---

## What happens

World Liberty Financial USD (865,913,758.97 USD1 outstanding) lets a holder approve by permit or pay by EIP-3009 authorization, both by ECDSA only. A holder whose account takes real code loses both; approve and transfer stay open to it, and an EIP-7702 delegation keeps working. It is not paused.

## Evidence

- [StablecoinV2](https://etherscan.io/address/0x694aa534bdef8ed63244eb902e7914e527891f08#code), behind the proxy, recovers permit and authorization signers with ECDSA; it has no ERC-1271 branch.
- [The token](https://etherscan.io/address/0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d#code) takes approve and transfer from a plain address with no signature and rejects a permit not signed by the owner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of StablecoinV2 0x694aa534bdef8ed63244eb902e7914e527891f08 (admin slot 0xa032fe6c496732bdfc0d235066f55f171fa4aece). permit (OpenZeppelin 4.9 ERC20PermitUpgradeable, lines 56-76) recovers the EIP-712 digest with ECDSAUpgradeable.recover, which calls the precompile with no fixed gas amount (line 139), and requires the result to be the owner named in the call (line 72). transferWithAuthorization and receiveWithAuthorization (StablecoinV2.sol lines 119-171) run _transferWithAuthorization (lines 346-370), whose _isValidSignature (lines 431-441) uses ECDSAUpgradeable.tryRecover and requires the result to be the from address; cancelAuthorization (lines 174-185) does the same for the authorizer. approve and transfer (ERC20Upgradeable lines 118-122 and 141-145) act for the caller with no signature. Gates: _transfer and _approve (Stablecoin.sol lines 107-127) require the token not paused and the parties not frozen, for the signed and direct paths alike; the owner 0xee9b1a09aedaced9dcda74964ea447feb93861c2 can pause, freeze, and move a frozen account's tokens (drain, reallocate). At the block the token is not paused. Holders: Transfer logs from the proxy's creation (block 21,720,503) to block 26,438,999, read in 2,000-block ranges, sum to the totalSupply and leave 42,915 addresses with a balance; the largest, 0x5a52e96bacdabb82fd05763e25335261b270efcb (no code), holds 259,843,488.794 USD1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in StablecoinV2's code; permit uses ECDSA.recover and authorizations ECDSA.tryRecover only.
- Ruled out: A signature another party relied on: an EIP-3009 authorization is checked in the same call that pays it, and before migrating its signer can already move the balance away by transfer, so this is a notice.
- Ruled out: A stored-key or own-funds reading: the recovered address must be the owner or from address named in the call, and that holder can approve or transfer directly.
- Ruled out: A failure with nobody migrating: the recovery gets no fixed gas amount; the dossier lists no replay.
- Ruled out: An unused address: 865,913,758.97 USD1 are outstanding across 42,915 holders (Transfer logs to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
