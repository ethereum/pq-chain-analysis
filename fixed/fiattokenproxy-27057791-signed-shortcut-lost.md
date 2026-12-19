---
id: fiattokenproxy-27057791-signed-shortcut-lost
format: 2
title: AxCNH holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2705779115c7d5fa815049f88cc93263db993be2'
  name: FiatTokenProxy
  code: verified
  code_url: https://etherscan.io/address/0xd082f2e7d724d7c51f996907890f9f5cb9609d37#code
  proxy_of: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  copies: 17
  family: bbed47eb6e6863297b55076f32fc4107
  upgradeable: 'yes'
  admin: '0xe1c2b27082e89d889f3c5cf55ce91a7933001a54'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and signed authorizations stop once their account takes real code; direct approve
  and transfer keep working.
evidence_level: source
checks:
- id: impl
  storage: '0x2705779115c7d5fa815049f88cc93263db993be2'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x000000000000000000000000d082f2e7d724d7c51f996907890f9f5cb9609d37'
  says: the proxy's implementation slot holds 0xd082f2e7...9d37
  for:
  - proxy_of
  - what
- id: islot
  source: '0x2705779115c7d5fa815049f88cc93263db993be2'
  file: contracts/upgradeability/UpgradeabilityProxy.sol
  line: 46
  has: private constant IMPLEMENTATION_SLOT = 0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3;
  says: the proxy delegates to the address in this implementation slot
  for:
  - proxy_of
- id: adminslot
  storage: '0x2705779115c7d5fa815049f88cc93263db993be2'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000e1c2b27082e89d889f3c5cf55ce91a7933001a54'
  says: the proxy's admin slot holds 0xe1c2b270...1a54
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0x2705779115c7d5fa815049f88cc93263db993be2'
  file: contracts/upgradeability/AdminUpgradeabilityProxy.sol
  line: 107
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: admin-code
  code: '0xe1c2b27082e89d889f3c5cf55ce91a7933001a54'
  is: contract
  says: the proxy admin is a contract account
  for:
  - admin
  - upgradeable
- id: v21
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: FiatTokenV2_1.sol
  line: 35
  has: contract FiatTokenV2_1 is FiatTokenV2 {
  says: the implementation is the verified contract FiatTokenV2_1
  for:
  - what
- id: proxyname
  source: '0x2705779115c7d5fa815049f88cc93263db993be2'
  file: contracts/v1/FiatTokenProxy.sol
  line: 29
  has: contract FiatTokenProxy is AdminUpgradeabilityProxy {
  says: the address's verified source is the contract FiatTokenProxy
  for:
  - name
- id: permit-match
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: EIP2612.sol
  line: 81
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered signer to be the owner named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: EIP2612.sol
  line: 85
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
- id: twa-match
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: EIP3009.sol
  line: 112
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization requires the recovered signer to be the payer named
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twa-act
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: EIP3009.sol
  line: 117
  has: _transfer(from, to, value);
  says: a valid authorization moves the named payer's tokens
  for:
  - evidence-2
  - whose
- id: rwa-match
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: EIP3009.sol
  line: 158
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: receiveWithAuthorization requires the recovered signer to be the payer named
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: EIP712.sol
  line: 85
  has: return ECRecover.recover(digest, v, r, s);
  says: EIP712.recover hands the signature to ECRecover
  for:
  - evidence-1
- id: ecrecover
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: ECRecover.sol
  lines:
  - 70
  - 71
  has: address signer = ecrecover(digest, v, r, s);
  says: ECRecover uses plain ecrecover and reverts on a zero result
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: FiatTokenV1.sol
  lines:
  - 208
  - 218
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-direct
  source: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  file: FiatTokenV1.sol
  lines:
  - 272
  - 282
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: name
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  fn: name()(string)
  is: AxCNH
  says: the token's name on chain is AxCNH
  for:
  - what
- id: symbol
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  fn: symbol()(string)
  is: AxCNH
  says: the token's symbol is AxCNH
  for:
  - notes
- id: decimals
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - notes
- id: supply
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  fn: totalSupply()(uint256)
  is: '400000'
  says: 0.4 AxCNH (6 decimals) is outstanding, held by its holders
  for:
  - what
  - whose
- id: paused
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: permit-ok
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  data: '0xd505accf0000000000000000000000001d61ef2c36f48838d718d105aff0cfabe65ed896000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2ceb949222b92e50f0cc9bb889b0afeb31447b216fcd51fb5e38b4d564c8d23b37591becc3bd7e21d83ec9fa3aa46e12befb86e24d8701240249066191c5044b'
  is: 0x
  says: a permit signed with ECDSA by a throwaway key for its own address 0x1d61ef2c...d896 succeeds
  for:
  - what
- id: permit-wrong
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2ceb949222b92e50f0cc9bb889b0afeb31447b216fcd51fb5e38b4d564c8d23b37591becc3bd7e21d83ec9fa3aa46e12befb86e24d8701240249066191c5044b'
  reverts_with: 'EIP2612: invalid signature'
  says: 'the same permit naming another owner reverts: the recovered signer must be the owner named'
  for:
  - notes
- id: twa-ok
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  data: '0xe3ee160e0000000000000000000000001d61ef2c36f48838d718d105aff0cfabe65ed896000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c4f39be32fddab689834acf1c8eafecfee9bf0c4d31c0a8232afc4ff166f48e540daa80bed5486394656667eefc306d6c86d7a5a629e77a8dd5247e5c36915389'
  is: 0x
  says: a transferWithAuthorization signed with ECDSA by the payer succeeds
  for:
  - notes
- id: twa-wrong
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  data: '0xe3ee160e000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c4f39be32fddab689834acf1c8eafecfee9bf0c4d31c0a8232afc4ff166f48e540daa80bed5486394656667eefc306d6c86d7a5a629e77a8dd5247e5c36915389'
  reverts_with: 'FiatTokenV2: invalid signature'
  says: 'the same authorization naming another payer reverts: the recovered signer must be the payer named'
  for:
  - evidence-2
- id: rwa-ok
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xef55bec60000000000000000000000001d61ef2c36f48838d718d105aff0cfabe65ed896000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001bbf1db5d7ac25c13241354a5c8de665997bc75ed8c73ae0a8d6859f480ad73a3b73a944fccb415355dc439b16adb39fc523bb1bf2c66787e309bc6978c6dbcad3'
  is: 0x
  says: a receiveWithAuthorization signed with ECDSA by the payer succeeds when the payee calls
  for:
  - notes
- id: rwa-wrong
  call: '0x2705779115c7d5fa815049f88cc93263db993be2'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xef55bec6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001bbf1db5d7ac25c13241354a5c8de665997bc75ed8c73ae0a8d6859f480ad73a3b73a944fccb415355dc439b16adb39fc523bb1bf2c66787e309bc6978c6dbcad3'
  reverts_with: 'FiatTokenV2: invalid signature'
  says: the same authorization naming another payer reverts
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-bytes-permit
  selector: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  fn: permit(address,address,uint256,uint256,bytes)
  absent: true
  says: the implementation has no bytes-signature permit, unlike FiatToken v2.2
  for:
  - notes
- id: full-gas
  bytecode: '0xd082f2e7d724d7c51f996907890f9f5cb9609d37'
  has: 6020604051602081039080840390855afa15
  says: the precompile is called with all gas (GAS, STATICCALL), no fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27057791, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AxCNH, a FiatTokenProxy running the verified FiatTokenV2_1 implementation 0xd082…9d37: permit
    (EIP2612.sol line 81) and transfer/receive authorizations (EIP3009.sol lines 112, 158) require the ECDSA-recovered
    signer to equal the holder, no ERC-1271 path; direct approve and transfer stay: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. The refuter agreed with the bytecode draft; verify_card then rejected it
    because the implementation is verified and the name was unbacked; the card was rewritten from the verified source
    with a source check for the name (FiatTokenProxy.sol line 29) and resubmitted (accepted). Proxy facts (implementation,
    upgradeable, admin) are backed by slot reads.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified FiatTokenV2_1 requires EIP712.recover == owner/from (EIP2612.sol:81, EIP3009.sol:112,158), no 1271; approve/transfer act for msg.sender; header slots and FiatTokenProxy name re-read"
  claims: "a79e50fa4b4afa8990feac05c59ee4b8871b8084c7dbf8eb2930fd4c55a58f8a"
related: []
---

## What happens

The AxCNH token lets holders approve or pay by ECDSA signature (permit, transferWithAuthorization, receiveWithAuthorization) or by direct approve and transfer calls; 0.4 AxCNH is outstanding. A holder whose account takes real code loses the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd082f2e7d724d7c51f996907890f9f5cb9609d37#code) recovers the signer with ECDSA and requires it to equal the owner named; the code never asks the owner's account.
- [transferWithAuthorization and receiveWithAuthorization](https://etherscan.io/address/0xd082f2e7d724d7c51f996907890f9f5cb9609d37#code) require the recovered signer to equal the payer named, then move that payer's tokens.
- [approve and transfer](https://etherscan.io/address/0xd082f2e7d724d7c51f996907890f9f5cb9609d37#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is a FiatTokenProxy (verified) whose implementation slot 0x7050c9e0...f8c3 holds 0xd082f2e7d724d7c51f996907890f9f5cb9609d37, verified FiatTokenV2_1; the token answers name and symbol AxCNH, 6 decimals, total supply 400,000 units (0.4 AxCNH), not paused. permit (FiatTokenV2 190-200, EIP2612 61-86) requires EIP712.recover(...) == owner (line 81) and sets the owner's allowance (line 85). transferWithAuthorization and receiveWithAuthorization (EIP3009 89-118 and 134-164) require the recovered signer to equal from (lines 112, 158) and transfer from's tokens (lines 117, 163); receive also requires the caller to be the payee (line 145). EIP712.recover calls ECRecover.recover (EIP712 line 85), plain ecrecover that reverts on a zero result (ECRecover 70-71). approve (FiatTokenV1 208-218) and transfer (272-282) act for msg.sender with no signature. Signed calls at the block with a throwaway key agree: each signed function succeeds for the signer and reverts with 'invalid signature' when another holder is named. Under EIP-8151 the recovery returns nothing for an account with real code, so the signed functions revert for it; an EIP-7702 delegation still recovers. The proxy admin slot holds 0xe1c2b270...1a54, a contract, which can call upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 route for holders with code (as in FiatToken v2.2's SignatureChecker): the implementation is FiatTokenV2_1, with neither 0x1626ba7e nor 0x20c13b0b in its bytecode and no bytes-signature permit (0x9fd5a6cf).
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards all gas (GAS before STATICCALL).
- Ruled out: signature checked again later: each signed function acts in the same call; nobody relies on the signature afterwards.
- Ruled out: cancelAuthorization (EIP3009 lines 174-195, recovery at line 189) has no direct twin, but an authorization signed before the holder takes real code stops recovering anyway, so it needs no cancelling.
- Ruled out: a break with nobody migrating: the family lists no replays, and the code fixes no gas amount; nothing here fails under EIP-8151 alone.
- Ruled out: the tool's admin 0x509fd794...e731 is the token's owner(); the proxy's admin slot holds 0xe1c2b27082e89d889f3c5cf55ce91a7933001a54.
- Ruled out: the old filing rated this LOW; a holder that must move its own account to real code first is a migration notice, so it is INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
