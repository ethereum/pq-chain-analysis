---
id: oileroptiondifficulty-039f74d0-signed-shortcut-lost
format: 2
title: Option token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  name: OilerOptionDifficulty
  code: verified
  code_url: https://etherscan.io/address/0xe6678318197eccb502c5872c8f4e1baaf5741ffa#code
  proxy_of: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  copies: 7
  family: 8ebd09ebfc6bf249c3218dfeee0bf805
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code-clone
  code: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 minimal clone
  for:
  - evidence-3
- id: clone-target
  bytecode: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  has: 73e6678318197eccb502c5872c8f4e1baaf5741ffa5af4
  says: the clone's code fixes the implementation 0xe6678318197eccb502c5872c8f4e1baaf5741ffa it delegates to
  for:
  - evidence-3
- id: permit-fn
  selector: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  line: 65
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  line: 66
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with the digest and signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 140
  - 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a plain account approves a spender on this clone by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c12cce68abea39c2926b324ddb696d56a8f12c4dcc41efa82de810265056754de5a54705457d4b69be0dc31377de7b83fe9471738b540bd33a87212faa928f739'
  is: 0x
  says: permit accepts a fresh ECDSA signature at the block, so the signed path is open
  for:
  - notes
- id: no-1271
  bytecode: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xe6678318197eccb502c5872c8f4e1baaf5741ffa'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: totalSupply()(uint256)
  is: 1110000000
  says: the token's supply at this address is 1,110,000,000 base units, 1,110 tokens
  for:
  - evidence-3
  - what
- id: decimals
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: decimals()(uint8)
  is: 6
  says: the token has 6 decimals
  for:
  - evidence-3
  - what
- id: expiry
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: expiryTS()(uint256)
  is: 1626944929
  says: the option's expiry timestamp is 1626944929, 22 July 2021
  for:
  - evidence-3
  - what
- id: exercised
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: exercised()(bool)
  is: false
  says: the option was never exercised
  for:
  - what
- id: has-expired
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: hasExpired()(bool)
  is: true
  says: the option has expired and was not exercised
  for:
  - evidence-3
  - what
- id: initialized
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: init(uint256,uint256,bool,address)
  args:
  - 1
  - 2000000000
  - false
  - '0x2efa10435433180d8f10ba6e2aa10a180328f605'
  reverts_with: 'Initializable: contract is already initialized'
  says: 'init reverts: the clone is already initialized'
  for:
  - notes
- id: collateral-instance
  call: '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  fn: collateralInstance()(address)
  is: '0x2efa10435433180d8f10ba6e2aa10a180328f605'
  says: the option's collateral token is at 0x2efa10435433180d8f10ba6e2aa10a180328f605
  for:
  - notes
- id: collateral
  call: '0x2efa10435433180d8f10ba6e2aa10a180328f605'
  fn: balanceOf(address)(uint256)
  args:
  - '0x039f74d067dd2f367c55519e3c31ee75e7021397'
  is: 1110000000
  says: the option holds 1,110,000,000 base units of its collateral token
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - justification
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
- who: r-039f74d0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Option token clone whose implementation OilerOptionDifficulty has an ECDSA-only permit (ECDSAUpgradeable.recover
    == owner, no ERC-1271 path) beside a direct approve; a holder whose account takes real code loses permit while
    approve stays open. Re-rated INFORMATIONAL (PQ-19, migration-notice) from the study''s LOW: nothing locks. At
    block 26,438,999 the clone is initialized with 1,110 tokens in supply, its option expired 2021-07-22 and was
    never exercised, and permit accepts a fresh signature. Fix: tell holders whose accounts take real code to call
    approve directly. Refuter agreed; no corrections.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the clone delegates to OilerOptionDifficulty with ECDSA-only permit and direct approve, no ERC-1271 path, and states the 2021 expiry; no duplicate."
  claims: "3803fbb5697747a16d3932a3cdce12feba1c4b22bf0f87ca6837274ae41c90f2"
related: []
---

## What happens

This option token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. The option expired in July 2021 and was never exercised; the supply is 1,110 tokens. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe6678318197eccb502c5872c8f4e1baaf5741ffa#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe6678318197eccb502c5872c8f4e1baaf5741ffa#code) sets the caller's own allowance without a signature.
- [This address](https://etherscan.io/address/0x039f74d067dd2f367c55519e3c31ee75e7021397) is a 45-byte clone of that code; its option expired in July 2021 and 1,110 tokens are in supply.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone that delegates every call to 0xe6678318197eccb502c5872c8f4e1baaf5741ffa, whose verified source is OilerOptionDifficulty with OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol line 48) checks the deadline, builds the EIP-712 Permit digest with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (line 65), which calls the ecrecover precompile (ECDSAUpgradeable.sol line 67) and rejects a zero result, and requires signer == owner (line 66) before setting the allowance (line 69). approve (ERC20Upgradeable.sol line 140) sets the allowance of _msgSender() with no signature. Neither ERC-1271 selector is in the implementation code, so a holder with real code is never asked. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. A fresh ECDSA signature is accepted by permit at the block. The option expired on 22 July 2021 (expiryTS 1626944929) and was never exercised; totalSupply is 1,110,000,000 base units at 6 decimals.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation code, and permit only calls ECDSAUpgradeable.recover.
- Ruled out: another signed function left out of this card: the verified source has no other function that recovers a signature; permit is the only caller of ECDSAUpgradeable.recover.
- Ruled out: a fixed gas amount on the recovery: permit calls Solidity's ecrecover builtin, which forwards all remaining gas.
- Ruled out: a closed signed path: permit accepts a fresh ECDSA signature at the block (check permit-live), and its only guards are the deadline and the owner's nonce.
- Ruled out: an unused or uninitialized address: the clone is initialized (name, symbol, expiry and supply set; init reverts as already initialized), totalSupply is 1,110,000,000 base units, it holds 1,110,000,000 base units of its collateral token at 0x2efa10435433180d8f10ba6e2aa10a180328f605 and 0 ETH; the option is expired, not unused.
- Ruled out: an upgrade: the clone's 45-byte runtime code embeds the implementation address it delegates to, so its target is fixed in its code.
- Ruled out: other copies: the code family has 7 addresses; this card is about this clone alone, whose header facts were read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
