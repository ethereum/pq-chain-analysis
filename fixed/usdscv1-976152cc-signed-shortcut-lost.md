---
id: usdscv1-976152cc-signed-shortcut-lost
format: 2
title: USDSCv1 holders whose accounts take real code lose signed EIP-3009 transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed transfer path stops, for a holder whose account takes real code; a direct transfer
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  name: USDSCv1
  code: verified
  code_url: https://etherscan.io/address/0x976152cc3b7ba29199f92c5262655d18286c7f35#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01fa7b5aef932759337cc4c715720a68fe2b5c77'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to make any transfer they need by a direct call before their account takes real code.
evidence_level: source
checks:
- id: contract-shape
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/USDSCv1.sol
  line: 8
  has: contract USDSCv1 is ERC1400, EIP3009ISIN {
  says: USDSCv1 inherits ERC1400 and the EIP-3009 extension
  for:
  - what
- id: name
  call: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: name()(string)
  is: USD-SC (v1)
  says: the token answers the name USD-SC (v1) at the block
  for:
  - what
- id: supply
  call: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: totalSupply()(uint256)
  is: '200000000000000000000000'
  says: the token has a supply of 200,000 tokens at the block
  for:
  - what
- id: self-balance
  call: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: balanceOf(address)(uint256)
  args:
  - '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  is: '0'
  says: the token holds none of its own supply
  for:
  - what
- id: zero-balance
  call: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address holds none of the supply
  for:
  - what
- id: not-migrated
  storage: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  slot: 8
  is: 65792
  says: the token is not migrated; slot 8 holds migrated false, controllable true, issuable true
  for:
  - what
- id: transfer-fn
  selector: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: transfer(address,uint256)
  says: the runtime code has a direct transfer function
  for:
  - evidence-3
  - what
- id: twa-fn
  selector: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the runtime code has transferWithAuthorization
  for:
  - what
- id: rwa-fn
  selector: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the runtime code has receiveWithAuthorization
  for:
  - what
- id: cancel-fn
  selector: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: cancelAuthorization(address,bytes32,uint8,bytes32,bytes32)
  says: the runtime code has cancelAuthorization
  for:
  - notes
- id: twa-recover
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/tools/EIP3009ISIN.sol
  lines:
  - 111
  - 114
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from
  says: transferWithAuthorization requires the recovered address to equal the named sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rwa-recover
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/tools/EIP3009ISIN.sol
  lines:
  - 157
  - 160
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from
  says: receiveWithAuthorization requires the recovered address to equal the named sender
  for:
  - evidence-1
  - justification
  - what
- id: rwa-caller
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/tools/EIP3009ISIN.sol
  line: 145
  has: 'require(to == msg.sender, "EIP3009ISIN: caller must be the payee");'
  says: receiveWithAuthorization requires the caller to be the payee
  for:
  - notes
- id: cancel-recover
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/tools/EIP3009ISIN.sol
  lines:
  - 188
  - 191
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == authorizer
  says: cancelAuthorization requires the recovered address to equal the authorizer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/util/ECRecover.sol
  line: 70
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-zero
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/util/ECRecover.sol
  lines:
  - 70
  - 71
  has: 'require(signer != address(0), "ECRecover: invalid signature");'
  says: the recovery reverts when ecrecover returns no address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: transfer-body
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/ERC1400.sol
  lines:
  - 232
  - 235
  has: _transferByDefaultPartitions(msg.sender, msg.sender, to, value, "");
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validator
  call: '0x1820a4b7618bde71dce8cdc73aab6c95905fad24'
  fn: getInterfaceImplementer(address,bytes32)(address)
  args:
  - '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  - '0x595db897d6dbdcb800524f62aac721a55f3203c7bf80bd14e6e90920e184a21d'
  is: '0x9FBE9b6d3F0D05697D1d6d85b7B78b560Ab36Cc2'
  says: the ERC1820 registry names 0x9FBE9b6d3F0D05697D1d6d85b7B78b560Ab36Cc2 as this token's ERC1400 transfer validator
  for:
  - what
- id: whitelist
  call: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: transfer(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'KycTokenValidator: from !whitelisted'
  says: a transfer from an address that is not whitelisted reverts in the KYC validator
  for:
  - what
- id: twa-call
  call: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0
  - 9999999999
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'EIP3009ISIN: invalid signature'
  says: a transferWithAuthorization call with a bad signature reaches the recovery and reverts invalid signature
  for:
  - notes
- id: owner-ext
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/ERC1400.sol
  lines:
  - 818
  - 820
  has: function setTokenExtension(
  says: only the owner can change the token's extensions
  for:
  - notes
- id: owner-migrate
  source: '0x976152cc3b7ba29199f92c5262655d18286c7f35'
  file: contracts/ISIN/ERC1400.sol
  lines:
  - 837
  - 839
  has: function migrate(address newContractAddress, bool definitive) external onlyOwner
  says: only the owner can migrate the token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-976152cc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDSCv1 is an in-use whitelisted ERC1400 token with a 200,000 supply at the block and no proxy.
    Its three signed entry points (transferWithAuthorization, receiveWithAuthorization, cancelAuthorization) recover
    the holder with ECDSA only and revert on a zero recovery, with no ERC-1271 branch; a holder whose account takes
    real code loses those signed transfers, while direct transfer does the same transfer with no signature (both
    paths share the ERC1820 validator''s whitelist gate). Migration notice, PQ-19, INFORMATIONAL (the study''s LOW
    is replaced). The fix is a notice: use transfer directly once the account takes real code. Corrections to the
    author''s draft: none; the refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the three EIP-3009 entry points recover the holder with ECDSA only and revert on a zero recovery with no ERC-1271 branch, direct transfer does the same act, and the token has 200,000 supply at the block."
  claims: "2727de1a8aa84eae64e2c307a3ab6ce4dec54afc0566bc29068b66ab5c0e9c62"
related: []
---

## What happens

USDSCv1 is a whitelisted ERC1400 token; holders transfer with an ECDSA-signed EIP-3009 authorization or a direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. It has supply at other accounts and is not migrated; the direct call stays open.

## Evidence

- [transferWithAuthorization](https://etherscan.io/address/0x976152cc3b7ba29199f92c5262655d18286c7f35#code) recovers the holder's ECDSA signature and requires it to equal the named sender; the code never asks the holder's account.
- [ECRecover](https://etherscan.io/address/0x976152cc3b7ba29199f92c5262655d18286c7f35#code) calls ecrecover and reverts when it returns no address, which happens once the holder's account holds real code.
- [transfer](https://etherscan.io/address/0x976152cc3b7ba29199f92c5262655d18286c7f35#code) moves the holder's own tokens with no signature, so the direct call stays open.

## Reviewer notes

### Mechanism

USDSCv1 inherits ERC1400 and EIP3009ISIN (USDSCv1.sol line 8); its EIP-3009 functions (lines 47-126) call EIP3009ISIN. _transferWithAuthorization (EIP3009ISIN.sol lines 89-118) checks the window and unused nonce and requires EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from (line 112); it marks the nonce used and calls _transferByDefaultPartitions(msg.sender, from, to, value, ""). _receiveWithAuthorization (lines 134-164) adds require(to == msg.sender) (line 145) and the same check (line 158); _cancelAuthorization (lines 174-195) compares with authorizer (line 189). EIP712.recover (EIP712.sol lines 71-86) hashes and calls ECRecover.recover (ECRecover.sol lines 43-74), which calls ecrecover (line 70) and requires signer != address(0) (line 71); no ERC-1271 branch exists. Under EIP-8151 ecrecover returns no address for an account with real code, so these calls revert for such a holder; an EIP-7702 delegation still works. ERC1400.transfer (lines 232-235) calls _transferByDefaultPartitions(msg.sender, msg.sender, to, value, "") with no signature, so the same act stays open. Both paths reach _transferByPartition (lines 883-919), which calls this token's ERC1820 ERC1400TokensValidator, a KycTokenValidator requiring from and to whitelisted for a non-controller operator. At the block the token is not migrated (slot 8), has a 200,000 supply and holds none of it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and the source has no such branch.
- Ruled out: another signed function: the only recovery is ECRecover.recover, called only from EIP3009ISIN's three functions; there is no permit or delegateBySig.
- Ruled out: a fixed gas amount on the recovery: ECRecover.recover calls the ecrecover builtin, which forwards all remaining gas; no replay at this address is on record.
- Ruled out: a signature rechecked later: each authorization is checked in the same call that uses it; no signature is stored for a later check.
- Ruled out: a stored or fixed signer: the recovered address is compared with the from or authorizer named in the call, not storage or a constant; the owner can only change extensions or migrate the token (ERC1400.sol lines 818-820, 837-839).
- Ruled out: an implementation or copy: this is the token itself, not a proxy (the EIP-1967 slot is empty), the row lists copies 1, and it has a supply and is not migrated.
- Ruled out: a closed path: the token is not migrated (slot 8), transfers are open, and the owner is set.
- Ruled out: a different root issue: the recovered address is the holder named in the call and a direct call does the same transfer.
- Ruled out: holdings: the tool read 0 ETH and 0 priced tokens, and the contract holds none of its own token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
