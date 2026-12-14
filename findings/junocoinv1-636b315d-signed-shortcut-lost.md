---
id: junocoinv1-636b315d-signed-shortcut-lost
format: 2
title: Sarved holders lose permit and signed transfers once their account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the signed calls; approve and transfer
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  name: JunoCoinV1
  code: verified
  code_url: https://etherscan.io/address/0x782fda5216d477c54e7a107ad2c07a7930357a99#code
  proxy_of: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  copies: 4
  family: 28bfdd44b129685d295815c6c1ceda99
  upgradeable: 'yes'
  admin: '0x39a40c24c073455643b02fbacec531861b6a1e8a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and the signed transfers fail once their accounts take real code, and to call approve
  or transfer.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  says: the proxy's implementation slot holds 0x782fda..., the code every call runs
  for:
  - proxy_of
- id: impl-call
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: implementation()(address)
  is: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  says: the proxy answers implementation() with 0x782fda...
  for:
  - proxy_of
- id: admin-call
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: admin()(address)
  is: '0x39a40c24c073455643b02fbacec531861b6a1e8a'
  says: the proxy's admin, which can replace the implementation, is 0x39a4...
  for:
  - admin
- id: admin-slot
  storage: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x39a40c24c073455643b02fbacec531861b6a1e8a'
  says: the proxy's admin slot holds 0x39a4... at the block
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  file: contracts/upgradeability/AdminUpgradeabilityProxy.sol
  line: 113
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: only the proxy's admin can replace the implementation
  for:
  - upgradeable
- id: impl-name
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v3/JunoCoinV1.sol
  line: 35
  has: contract JunoCoinV1 is FiatTokenV2_1 {
  says: the code behind the proxy is JunoCoinV1, built on the FiatTokenV2_1 token code
  for:
  - name
- id: impl-state
  call: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  fn: name()(string)
  is: ''
  says: the implementation's own storage is uninitialized, so the token's state is the proxy's
  for:
  - notes
- id: token-name
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: name()(string)
  is: Sarved
  says: the token is named Sarved at the block
  for:
  - what
- id: paused
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: paused()(bool)
  is: false
  says: the token is not paused, so the signed and direct calls are open at the block
  for:
  - notes
- id: owner
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: owner()(address)
  is: '0x537771971782b4ec9be40bafee038926255bcdc7'
  says: the token's owner and pauser is 0x5377...
  for:
  - notes
- id: domain
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the domain separator the signed calls verify against is zero at the block
  for:
  - evidence-3
  - what
- id: eip712-digest
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/util/EIP712.sol
  lines:
  - 78
  - 85
  has: bytes32 digest = keccak256( abi.encodePacked( "\x19\x01", domainSeparator, keccak256(typeHashAndData) ) );
    return ECRecover.recover(digest, v, r, s);
  says: the digest a signed call verifies is built from the domain separator
  for:
  - what
- id: permit-sig
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v2/EIP2612.sol
  line: 81
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit needs the signature to recover to the owner named in the call
  for:
  - action
  - evidence-1
  - what
- id: permit-act
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v2/EIP2612.sol
  line: 85
  has: _approve(owner, spender, value);
  says: a valid permit sets the spender's allowance
  for:
  - what
- id: twa-sig
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v2/EIP3009.sol
  line: 112
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization needs the signature to recover to the sender
  for:
  - action
  - evidence-1
  - what
- id: rwa-sig
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v2/EIP3009.sol
  line: 158
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: receiveWithAuthorization needs the signature to recover to the sender
  for:
  - evidence-1
- id: cancel-sig
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v2/EIP3009.sol
  line: 189
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == authorizer,
  says: cancelAuthorization needs the signature to recover to the authorizer
  for:
  - evidence-1
- id: twa-act
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v2/EIP3009.sol
  line: 117
  has: _transfer(from, to, value);
  says: a valid authorization moves the sender's tokens
  for:
  - notes
- id: recover
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/util/ECRecover.sol
  lines:
  - 70
  - 71
  has: 'address signer = ecrecover(digest, v, r, s); require(signer != address(0), "ECRecover: invalid signature");'
  says: the signer comes from the ecrecover precompile, and an empty answer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not implement the final ERC-1271 signature check
  for:
  - justification
  - what
- id: no1271b
  selector: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not implement the legacy ERC-1271 signature check
  for:
  - justification
  - what
- id: approve
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 0
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 0
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-standard
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 28
  - '0xafc6df3136668db5c1d7b269e6c9b25bbd3a75ae916c275ff924d9c8ec469045'
  - '0x443b5e8cd80c1f1d2b8a4aa5cb8b007e1b67b90745b1bfc1f2a3b26828b36c9f'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  reverts_with: 'EIP2612: invalid signature'
  says: a permit signature over the token's usual EIP-712 domain is rejected at the block
  for:
  - evidence-3
  - what
- id: permit-zero
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0xc8c8c60c93c32c7bda136ba0866292293268f4d5fbc2406001d35cadd0d9602a'
  - '0x2b0868d077d1e15f73c85414f17df1aa5f3cba173df129b3b0f6f12a03077f70'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: a permit signature over the zero domain separator is accepted at the block
  for:
  - what
- id: initialized
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: initialize(string,string,string,uint8,address,address,address,address)()
  args:
  - A
  - B
  - C
  - 6
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'FiatToken: contract is already initialized'
  says: the token was initialized once, so the initializer that sets the domain separator is still open
  for:
  - what
- id: init-v2
  call: '0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d'
  fn: initializeV2(string)()
  args:
  - X
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: anyone can call initializeV2 once, which sets the domain separator
  for:
  - what
- id: init-src
  source: '0x782fda5216d477c54e7a107ad2c07a7930357a99'
  file: contracts/v2/FiatTokenV2.sol
  lines:
  - 45
  - 51
  has: name = newName; DOMAIN_SEPARATOR = EIP712.makeDomainSeparator(newName, "2"); _initializedVersion = 1;
  says: initializeV2 sets the name and the domain separator once
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the recovered address only for empty code or an EIP-7702 delegation
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-636b315d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the signed calls are not dormant at the block: a permit signed over the zero domain separator
    executes (permit-zero-live, and the author''s own permit-zero check), so the card should say the domain separator
    is zero, that a signature for the usual domain is rejected while one over the zero separator works, and that
    the signed path runs today.; what-2: the reopening setter is not named: it is initializeV2(string), callable
    by anyone once (init-v2, init-src); ''anyone can set it once'' does n (the card was edited after this answer)'
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is a ZeppelinOS AdminUpgradeabilityProxy whose implementation slot holds JunoCoinV1 (FiatTokenV2_1),
    the Sarved token: permit and both EIP-3009 signed transfers recover the signer with ecrecover and compare it
    with the named holder, with no ERC-1271 path, while approve and transfer act for the caller. A holder whose
    account takes real code loses the signed calls and an EIP-7702 delegation keeps them: a migration notice, INFORMATIONAL
    under PQ-19. The fix is to tell holders to approve or transfer directly before moving. The refuter disagreed
    with two things and both are corrected: the card said the signed path was dormant, but a permit signed over
    the zero domain separator executes at the block, so it now says a zero-domain signature works and the usual
    one only after anyone calls initializeV2(string), naming that setter; and the admin claim no longer rests on
    the account''s nonce (1 for a created contract) but on admin() and the proxy''s admin slot. The other copies
    of the code are named as copies only. The card was checked again after the correction and the check accepted
    it.'
- who: "reader-89"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The corrected card holds at block 26,438,999: the proxy runs JunoCoinV1 (FiatTokenV2_1) whose permit and EIP-3009 transfers recover the signer with ecrecover and compare it with the named holder, with no ERC-1271 path; the zero domain separator means a zero-domain signature works today and the usual-domain one is refused until anyone calls initializeV2 once, which the card now says and backs."
  claims: "3b5f18fc507beff13f3a825f9520c1bc7f3a043560fbf86abfb385ac39d1736d"
related: []
---

## What happens

Sarved approves and transfers on a holder's ECDSA signature. Its domain separator is zero: a zero-domain signature works, the usual one only after anyone calls initializeV2. A holder whose account takes real code loses them; a delegation still works, and approve and transfer stay open.

## Evidence

- [permit and both signed transfers](https://etherscan.io/address/0x782fda5216d477c54e7a107ad2c07a7930357a99#code) check the signer with ecrecover and revert when it recovers no address.
- [approve and transfer](https://etherscan.io/address/0x782fda5216d477c54e7a107ad2c07a7930357a99#code) act for the caller and take no signature.
- [The token's domain separator](https://etherscan.io/address/0x636b315d38ae334dd3c0ec14fb89ef5e035fe68d#readContract) is zero, so a permit signature for its usual domain is rejected.

## Reviewer notes

### Mechanism

The proxy here is a FiatTokenProxy (ZeppelinOS AdminUpgradeabilityProxy): its implementation slot holds 0x782fda...a99, where every call runs. That code is JunoCoinV1, the FiatTokenV2_1 token code plus an empty function; its own storage is uninitialized, so the token's state is the proxy's. permit (FiatTokenV2.sol 190-200) calls _permit (EIP2612.sol 61-86), which requires EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner (81), then approves (85). transferWithAuthorization and receiveWithAuthorization (FiatTokenV2.sol 99-159) require the recovered address to equal from (EIP3009.sol 112, 158) and then transfer (117, 163); cancelAuthorization requires the authorizer (189). EIP712.recover (EIP712.sol 71-86) builds the digest from DOMAIN_SEPARATOR and calls ECRecover.recover, which calls the ecrecover builtin with all remaining gas (ECRecover.sol 70) and reverts on a zero result (71). No ERC-1271 path is in its 20 verified files. Guards: whenNotPaused (pauser and owner 0x5377...), notBlacklisted (blacklister 0xea28...), deadlines, nonces. At the block paused() is false and DOMAIN_SEPARATOR() is zero: a permit signature over the usual domain (name Sarved, version 2, chain 1, here) reverts, while one over the zero separator succeeds. initializeV2 (FiatTokenV2.sol 45-51) sets it and anyone can call it once; the admin 0x39a4... can also upgrade (AdminUpgradeabilityProxy.sol 113). approve (FiatTokenV1.sol 208-218) and transfer (272-282) act for msg.sender, no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: both isValidSignature selectors are absent from the implementation's runtime code (no1271a, no1271b).
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin, which forwards all remaining gas (ECRecover.sol 70).
- Ruled out: a signature another party holds: a payee holding a signed transfer can be undone by the holder without migrating, by moving its balance with transfer, so migrating adds nothing (a notice, not a rated recheck).
- Ruled out: cancelAuthorization has no direct-call twin, but a holder with real code could not make a usable authorization either, so nothing is lost by migrating.
- Ruled out: the address being unused implementation code: no, the slot and implementation() both answer 0x782fda..., and the token's state (name Sarved, supply 200,000,000,000 units) is read through it.
- Ruled out: a team name: the verified source is Circle's FiatToken code and the token is Sarved (contract JunoCoinV1); none names the issuing team, so project stays empty.
- Ruled out: copies: 4 addresses run this code; this card's facts and state reads are this address's own.
- Ruled out: a sender-gas-limits finding: the dossier holds no replay of a transaction calling this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
